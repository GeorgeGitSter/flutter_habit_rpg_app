import 'package:flutter/material.dart';
import 'dart:math';

class SignUpUi extends StatefulWidget {
  const SignUpUi({super.key});

  @override
  State<SignUpUi> createState() => _SignUpUiState();
}

class _SignUpUiState extends State<SignUpUi>
    with SingleTickerProviderStateMixin {
  late AnimationController _bgController;
  bool _obscurePassword1 = true;
  bool _obscurePassword2 = true;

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
              "สร้างบัญชีใหม่ กับ Habit RPG",
              style: TextStyle(
                color: Color(0xFF7A889D),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "ชื่อผู้ใช้",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 5),
            TextField(
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration(
                hintText: "กรอกชื่อผู้ใช้",
                icon: Icons.email_outlined,
              ),
            ),
            const SizedBox(height: 10),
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
            const SizedBox(height: 5),
            TextField(
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration(
                hintText: "กรอกอีเมลของคุณ",
                icon: Icons.lock_outline,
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
            const SizedBox(height: 5),
            TextField(
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration(
                hintText: "กรอกรหัสผ่าน",
                icon: Icons.lock_outline,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword1
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    color: const Color(0xFF7A889D),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword1 =
                          !_obscurePassword1; // toggle ค่าทุกครั้งที่กด
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "ยืนยันรหัสผ่าน",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 5),
            TextField(
              style: const TextStyle(color: Colors.white),
              obscureText: true,
              decoration: _inputDecoration(
                hintText: "กรอกรหัสผ่านอีกครั้ง",
                icon: Icons.lock_outline,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword2
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    color: const Color(0xFF7A889D),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword2 =
                          !_obscurePassword2; // toggle ค่าทุกครั้งที่กด
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF306ACC),
                  padding: const EdgeInsets.symmetric(vertical: 20),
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
                  onTap: () {},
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
  InputDecoration _inputDecoration({
    required String hintText,
    required IconData icon,
    Widget? suffixIcon, // 👈 เพิ่มตรงนี้
  }) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFF1E293B),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 15, right: 10),
        child: Icon(icon, color: const Color(0xFF7A889D)),
      ),
      suffixIcon: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: suffixIcon,
      ), // 👈 เพิ่มตรงนี้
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
