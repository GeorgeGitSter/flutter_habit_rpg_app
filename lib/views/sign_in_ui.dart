import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_habit_rpg_app/views/sign_up_ui.dart';

class SignInUi extends StatefulWidget {
  const SignInUi({super.key});

  @override
  State<SignInUi> createState() => _SignInUiState();
}

class _SignInUiState extends State<SignInUi>
    with SingleTickerProviderStateMixin {
  late AnimationController _bgController;
  String _rememberMe = "A";

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgController,
        builder: (context, child) {
          // คำนวณตำแหน่ง center ให้หมุนเป็นวงกลม
          final angle = _bgController.value * 2 * pi;
          final dx = 0.6 + 0.3 * cos(angle); // 0.2–0.8
          final dy = 0.6 + 0.3 * sin(angle);

          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(dx * 2 - 1, dy * 2 - 1), // ปรับตำแหน่ง
                radius: 1.5, // ขยายให้เต็มจอ
                colors: const [
                  Color(0xFF272757),
                  Color(0xFF1e3a8a),
                  Color(0xFF312e81),
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
            child: child, // ใช้ child เพื่อหลีกเลี่ยง rebuild layout ทุก frame
          );
        },
        child:
            _buildForm(), // 👉 เอาเนื้อหาทั้งหมดแยกไปไว้ใน _buildForm() เพื่อ performance
      ),
    );
  }

  // แยก UI form ทั้งหมดไว้ใน method เพื่อความสะอาด
  Widget _buildForm() {
    return Center(
      child: Container(
        width: 500,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: const Color(0xFF10172E),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              './../../assets/images/Logo.png',
              width: 55,
              height: 55,
            ),
            const SizedBox(height: 20),
            const Text(
              "ยินดีต้อนรับสู่ Habit RPG",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "เข้าสู่ระบบบัญชีของคุณเพื่อดำเนินการต่อ",
              style: TextStyle(
                color: Color(0xFF7A889D),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "อีเมล",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: _inputDecoration(
                hintText: "กรอกอีเมลของคุณ",
                icon: Icons.email_outlined,
              ),
            ),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "รหัสผ่าน",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              obscureText: true,
              decoration: _inputDecoration(
                hintText: "กรอกรหัสผ่านของคุณ",
                icon: Icons.lock_outline,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Radio(
                  activeColor: Colors.white,
                  value: "A",
                  groupValue: _rememberMe,
                  onChanged: (value) {
                    setState(() {
                      _rememberMe = value!;
                    });
                  },
                ),
                const Text(
                  "จดจำรหัสการเข้าสู่ระบบ",
                  style: TextStyle(
                    color: Color(0xFF7A889D),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () {},
                  child: const Text(
                    "ลืมรหัสผ่าน?",
                    style: TextStyle(
                      color: Color(0xFF306ACC),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF306ACC),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "เข้าสู่ระบบ",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: DividerWithText(text: "หรือดำเนินการต่อด้วย"),
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFC7CDD6),
                side: const BorderSide(
                  color: Color(0xFF283448),
                  width: 1.5,
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    './../../assets/images/GoogleLogo.png',
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "ดำเนินการด้วย Google",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "ยังไม่มีบัญชี? ",
                  style: TextStyle(
                    color: Color(0xFF7A889D),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpUi(),
                      ),
                    );
                  },
                  child: const Text(
                    "สมัครสมาชิก",
                    style: TextStyle(
                      color: Color(0xFF306ACC),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // ปรับปรุงให้ reuse ได้ง่าย
  InputDecoration _inputDecoration(
      {required String hintText, required IconData icon}) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFF1E293B),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 20, right: 15),
        child: Icon(icon, color: const Color(0xFF7A889D)),
      ),
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xFF7A889D),
        fontSize: 14,
      ),
    );
  }
}

// Divider ตรงกลางพร้อมข้อความ
class DividerWithText extends StatelessWidget {
  final String text;
  const DividerWithText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
            child: Divider(
                color: Color(0xFF7A889D), thickness: 0.5, endIndent: 10)),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF7A889D),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Expanded(
            child:
                Divider(color: Color(0xFF7A889D), thickness: 0.5, indent: 10)),
      ],
    );
  }
}
