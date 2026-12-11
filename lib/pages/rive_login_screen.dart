import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class RiveLoginScreen extends StatefulWidget {
  const RiveLoginScreen({super.key});

  @override
  State<RiveLoginScreen> createState() => _RiveLoginScreenState();
}

class _RiveLoginScreenState extends State<RiveLoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // 1. 使用 FileLoader 載入資源 (Factory.rive 為預設且效能最佳的 Rive Renderer)
  late final FileLoader _fileLoader = FileLoader.fromAsset(
    "images/animated_login_character.riv",
    riveFactory: Factory.rive,
  );

  // 2. 0.14+ 新的 Input 型別
  BooleanInput? isChecking;
  BooleanInput? isHandsUp;
  BooleanInput? trigSuccess;
  BooleanInput? trigFail;
  NumberInput? numLook;
  // 若 trigSuccess / trigFail 在 Rive 檔內是 Trigger 類型，請改用：
  // TriggerInput? trigSuccess;
  // TriggerInput? trigFail;

  bool _isInitialized = false;

  void isCheckField() {
    isHandsUp?.value = false;
    isChecking?.value = true;
    numLook?.value = 0;
  }

  void moveEyeBall(String val) {
    numLook?.value = val.length.toDouble();
  }

  void hidePassword() {
    isHandsUp?.value = true;
  }

  void _initInputs(StateMachine stateMachine) {
    if (_isInitialized) return;
    _isInitialized = true;

    isChecking = stateMachine.boolean("isChecking");
    isHandsUp = stateMachine.boolean("isHandsUp");
    trigSuccess = stateMachine.boolean("trigSuccess");
    trigFail = stateMachine.boolean("trigFail");
    numLook = stateMachine.number("numLook");

    // 若是 Trigger 類型則改用：
    // trigSuccess = stateMachine.trigger("trigSuccess");
    // trigFail = stateMachine.trigger("trigFail");
  }

  @override
  void dispose() {
    // 3. 務必釋放 FileLoader 與 TextEditingController 資源
    _fileLoader.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rive Login Demo"),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 300,
                // 4. 改用 RiveWidgetBuilder 搭配 stateMachineSelector
                child: RiveWidgetBuilder(
                  fileLoader: _fileLoader,
                  stateMachineSelector:
                  StateMachineSelector.byName("Login Machine"),
                  builder: (context, state) => switch (state) {
                    RiveLoading() =>
                    const Center(child: CircularProgressIndicator()),
                    RiveFailed() => Center(
                      child: Text("Rive 載入失敗: ${state.error}"),
                    ),
                    RiveLoaded() => Builder(
                      builder: (context) {
                        _initInputs(state.controller.stateMachine);
                        return RiveWidget(
                          controller: state.controller,
                          fit: Fit.contain,
                        );
                      },
                    ),
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  alignment: Alignment.center,
                  width: 400,
                  decoration: BoxDecoration(
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        spreadRadius: 10,
                        blurRadius: 10,
                      ),
                    ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 20,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            onChanged: moveEyeBall,
                            onTap: isCheckField,
                            controller: usernameController,
                            style: const TextStyle(fontSize: 15),
                            cursorColor:
                            const Color.fromARGB(255, 176, 72, 99),
                            decoration: InputDecoration(
                              hintText: "Username",
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusColor:
                              const Color.fromARGB(255, 176, 72, 99),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 176, 72, 99),
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter a valid username";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          TextFormField(
                            onTap: hidePassword,
                            controller: passwordController,
                            obscureText: true,
                            style: const TextStyle(fontSize: 15),
                            cursorColor:
                            const Color.fromARGB(255, 176, 72, 99),
                            decoration: InputDecoration(
                              hintText: "Password",
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusColor:
                              const Color.fromARGB(255, 176, 72, 99),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 176, 72, 99),
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter a valid password";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 25),
                          Container(
                            height: 50,
                            width: 300,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.blue[200],
                            ),
                            child: InkWell(
                              onTap: () {
                                isChecking?.value = false;
                                isHandsUp?.value = false;

                                if (_formKey.currentState!.validate()) {
                                  trigFail?.value = false;
                                  trigSuccess?.value = true;
                                  // 若為 TriggerInput 請改用：
                                  // trigSuccess?.fire();
                                } else {
                                  trigFail?.value = true;
                                  trigSuccess?.value = false;
                                  // 若為 TriggerInput 請改用：
                                  // trigFail?.fire();
                                }
                              },
                              child: const Center(
                                child: Text(
                                  "Login",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}