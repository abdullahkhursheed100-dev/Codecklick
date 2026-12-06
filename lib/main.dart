import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const CodeClickApp());

class CodeClickApp extends StatelessWidget {
  const CodeClickApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const WelcomeScreen());
  }
}

// ============ WELCOME ============
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2A43),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: const Text('NOTICE: Apni Koi Bhi Personal Detail Is App Par Share Na Karain. Stay Safe. Ye App 100% Private Hai. Data Sirf Mobile Me Save Hota Hai.', style: TextStyle(color: Colors.white, fontSize: 12), textAlign: TextAlign.center)),
            Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 110, height: 110, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Center(child: Text('C', style: TextStyle(fontSize: 70, fontWeight: FontWeight.bold, color: Color(0xFF0F2A43))))),
              const SizedBox(height: 16),
              const Text('CodeClick', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
              const Text('One Click to Learn, One Code to Earn', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 35),
              SizedBox(width: double.infinity, height: 52, child: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MainScreen())), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00C48C)), child: const Text('GET STARTED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
              const SizedBox(height: 20),
              const Text('Designed by Bilawal Junaid Warsi', style: TextStyle(color: Colors.white54, fontSize: 12)),
            ])),
          ]),
        ),
      ),
    );
  }
}

class SavedStore {
  static List<Map<String, String>> docs = [];
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _i = 0;
  final _pages = const [EditorScreen(), AssistantScreen(), AssignmentScreen(), MeScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFF0F2A43), title: const Text('CodeClick', style: TextStyle(color: Colors.white)), centerTitle: true, automaticallyImplyLeading: false),
      body: _pages[_i],
      bottomNavigationBar: BottomNavigationBar(currentIndex: _i, selectedItemColor: const Color(0xFF0F2A43), type: BottomNavigationBarType.fixed, onTap: (v) => setState(() => _i = v), items: const [
        BottomNavigationBarItem(icon: Icon(Icons.code), label: 'Editor'),
        BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'Voice Assistant'),
        BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Assignment'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Me'),
      ]),
    );
  }
}

// ============ EDITOR - HEADER SE END BRACKET TAK + ANGLE BRACKET FIX ============
class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final _title = TextEditingController();
  final _code = TextEditingController(text: '#include <iostream>\nusing namespace std;\n\nint main() {\n  cout << "Hello CodeClick";\n  return 0;\n}');
  String _msg = 'RUN Dabao - Header se lekar End Bracket tak Full Check hogi.';
  String _out = '';

  String _run(String code) {
    List<String> o = [];
    Map<String, String> v = {};
    for (var line in code.split('\n')) {
      String t = line.trim();
      if (t.startsWith('int ') && t.contains('=')) {
        try { var p = t.replaceAll('int ', '').replaceAll(';', '').split('='); v[p[0].trim()] = p[1].trim(); } catch (_) {}
      }
      if (t.contains('cout')) {
        for (var m in RegExp(r'"([^"]*)"').allMatches(t)) { o.add(m.group(1)!); }
        for (var e in v.entries) { if (t.contains(e.key)) o.add(e.value); }
      }
    }
    return o.isEmpty ? 'Program Chal Gaya.' : o.join(' ');
  }

  void _check() {
    String code = _code.text;
    List<String> err = [];
    if (code.contains('Cout') || code.contains('COUT')) err.add('CASE ERROR: Cout ghalat hai. Sahi: chota cout');
    if (code.contains('Cin') || code.contains('CIN')) err.add('CASE ERROR: Cin ghalat hai. Sahi: chota cin');
    if (code.contains('Int ') || code.contains('INT ')) err.add('CASE ERROR: Int ghalat hai. Sahi: chota int');
    if (code.contains('Main') || code.contains('MAIN')) err.add('CASE ERROR: Main ghalat hai. Sahi: chota main');
    if (code.contains('Using') || code.contains('USING')) err.add('CASE ERROR: Using ghalat hai. Sahi: chota using');
    if (code.contains('Return') || code.contains('RETURN')) err.add('CASE ERROR: Return ghalat hai. Sahi: chota return');
    if (code.contains('Float ') || code.contains('String ') || code.contains('Bool ') || code.contains('Char ') || code.contains('Double ')) err.add('CASE ERROR: Data Type bara hai. Sahi: chota int/float/double/char/string/bool');
    if (code.contains('If(') || code.contains('For(') || code.contains('While(') || code.contains('Else')) err.add('CASE ERROR: if/for/while/else chota likho.');

    // HEADER + ANGLE BRACKET FIX - YEHI NAYA FIX HAI
    if (!code.contains('#include')) err.add('HEADER ERROR: #include missing hai.');
    if (!code.contains('#include <')) err.add('HEADER ERROR: #include <...> aise likho. Misal: #include <iostream>');
    for (var line in code.split('\n')) {
      String t = line.trim();
      if (t.startsWith('#include')) {
        if (!t.contains('<')) err.add('HEADER ERROR: #include me < missing hai - $t');
        if (!t.contains('>')) err.add('ANGLE BRACKET ERROR: #include me aakhri > missing hai - $t');
        if (t.contains('<') && !t.contains('>')) err.add('ANGLE BRACKET ERROR: < khola hai to > band karna zaroori hai.');
      }
      if (t.contains('iostream') && !t.contains('>')) err.add('ANGLE BRACKET ERROR: iostream ke baad > missing hai. Sahi: <iostream>');
      if (t.contains('cmath') && !t.contains('>')) err.add('ANGLE BRACKET ERROR: cmath ke baad > missing hai. Sahi: <cmath>');
      if (t.contains('<string') && !t.contains('>')) err.add('ANGLE BRACKET ERROR: <string> me > missing hai.');
      if (t.contains('<vector') && !t.contains('>')) err.add('ANGLE BRACKET ERROR: <vector> me > missing hai.');
    }
    int lt = '<'.allMatches(code).length, gt = '>'.allMatches(code).length;
    // cout << aur cin >> wale > < ko nikal kar check karo - sirf #include wali lines ka hisab
    int incLt = 0, incGt = 0;
    for (var l in code.split('\n')) {
      if (l.trim().startsWith('#include')) {
        incLt += '<'.allMatches(l).length;
        incGt += '>'.allMatches(l).length;
      }
    }
    if (incLt != incGt) err.add('ANGLE BRACKET ERROR: #include me < aur > barabar nahi hain.');

    if (!code.contains('int main')) err.add('ERROR: int main() missing hai.');
    if (!code.contains('using namespace std')) err.add('ERROR: using namespace std missing hai.');
    if (code.contains('using namespace std') && !code.contains('using namespace std;')) err.add('SEMICOLON ERROR: using namespace std; ke aage ; missing hai.');
    if (!code.contains('return')) err.add('ERROR: return 0; missing hai.');
    if (code.contains('return 0') && !code.contains('return 0;')) err.add('SEMICOLON ERROR: return 0; ke aage ; missing hai.');
    if ((code.contains('cout') || code.contains('cin')) && !code.contains('iostream')) err.add('LIBRARY ERROR: cout/cin ke liye #include <iostream> chahiye.');
    if ((code.contains('sqrt') || code.contains('pow(')) && !code.contains('cmath')) err.add('LIBRARY ERROR: sqrt/pow ke liye #include <cmath> chahiye.');
    if (code.contains('string ') && !code.contains('<string>')) err.add('LIBRARY ERROR: string ke liye #include <string> chahiye.');
    if (code.contains('vector') && !code.contains('<vector>')) err.add('LIBRARY ERROR: vector ke liye #include <vector> chahiye.');
    if ((code.contains('sort(') || code.contains('max(')) && !code.contains('algorithm')) err.add('LIBRARY ERROR: sort/max ke liye #include <algorithm> chahiye.');
    if (code.contains('setw') && !code.contains('iomanip')) err.add('LIBRARY ERROR: setw ke liye #include <iomanip> chahiye.');
    if (code.contains('rand(') && !code.contains('cstdlib')) err.add('LIBRARY ERROR: rand ke liye #include <cstdlib> chahiye.');
    if (code.contains('toupper') && !code.contains('cctype')) err.add('LIBRARY ERROR: toupper ke liye #include <cctype> chahiye.');
    if (code.contains('fstream') && !code.contains('<fstream>')) err.add('LIBRARY ERROR: file ke liye #include <fstream> chahiye.');
    for (var line in code.split('\n')) {
      String t = line.trim();
      if (t.isEmpty || t.startsWith('#') || t.startsWith('//')) continue;
      if (t.startsWith('using namespace') && !t.endsWith(';')) err.add('SEMICOLON ERROR: using wali line me ; missing - $t');
      if (t.startsWith('return') && !t.endsWith(';')) err.add('SEMICOLON ERROR: return wali line me ; missing - $t');
      if ((t.startsWith('cout') || t.startsWith('cin') || t.startsWith('int ') || t.startsWith('float ') || t.startsWith('double ') || t.startsWith('char ') || t.startsWith('string ') || t.startsWith('bool ') || t.startsWith('const ')) && !t.endsWith(';') && !t.endsWith('{') && !t.endsWith('}')) err.add('SEMICOLON ERROR: ; missing hai - $t');
      if (t.contains('cout') && !t.contains('<<')) err.add('ERROR: cout ke saath << lagta hai.');
      if (t.contains('cin') && !t.contains('>>')) err.add('ERROR: cin ke saath >> lagta hai.');
      if (t.contains('cout') && t.contains('>>')) err.add('ERROR: cout ke saath >> nahi, << lagta hai.');
    }
    int ob = '{'.allMatches(code).length, cb = '}'.allMatches(code).length;
    if (ob != cb) err.add('BRACKET ERROR: { aur } barabar nahi. {=$ob, }=$cb');
    int op = '('.allMatches(code).length, cp = ')'.allMatches(code).length;
    if (op != cp) err.add('BRACKET ERROR: ( aur ) barabar nahi.');
    setState(() {
      if (err.isNotEmpty) { _msg = err.join('\n'); _out = 'Program Run Nahi Hua.'; }
      else { _msg = 'Koi Error Nahi Hai. Full Syntax Theek Hai.'; _out = _run(code); }
    });
  }

  void _save() {
    if (_title.text.trim().isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pehle Program Ka Naam Likhein.'))); return; }
    SavedStore.docs.add({'type': 'Program', 'title': _title.text, 'body': _code.text});
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Save Ho Gaya - Me Me Jaye Ga.')));
  }

  void _share() {
    Clipboard.setData(ClipboardData(text: _code.text));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copy Ho Gaya - WhatsApp Par Share Kar Do.')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(12), child: Column(children: [
      TextField(controller: _title, decoration: const InputDecoration(hintText: 'Program Ka Naam...', border: OutlineInputBorder())),
      const SizedBox(height: 8),
      Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(10)), child: TextField(controller: _code, maxLines: null, keyboardType: TextInputType.multiline, style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'), decoration: const InputDecoration(border: InputBorder.none)))),
      const SizedBox(height: 8),
      Row(children: [Expanded(child: ElevatedButton(onPressed: _check, style: ElevatedButton.styleFrom(backgroundColor: Colors.green), child: const Text('RUN'))), const SizedBox(width: 6), Expanded(child: ElevatedButton(onPressed: _save, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), child: const Text('SAVE'))), const SizedBox(width: 6), Expanded(child: ElevatedButton(onPressed: _share, style: ElevatedButton.styleFrom(backgroundColor: Colors.blue), child: const Text('SHARE')))]),
      const SizedBox(height: 8),
      Container(width: double.infinity, padding: const EdgeInsets.all(10), color: Colors.red.shade50, child: Text(_msg)),
      const SizedBox(height: 6),
      Container(width: double.infinity, padding: const EdgeInsets.all(10), color: Colors.black, child: Text('OUTPUT: $_out', style: const TextStyle(color: Colors.white))),
    ]));
  }
}

// ============ VOICE ASSISTANT ============
class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});
  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _q = TextEditingController();
  bool _live = false;
  List<Map<String, String>> _chat = [{'q': 'Assistant', 'a': 'Assalam-o-Alaikum! Main Voice Assistant hun. Type kar ke ya LIVE VOICE dab kar poocho. C++ ka koi bhi sawal - cout, variable, loop, header, error - sab ka jawab dunga.'}];
  String _ans(String q) {
    String l = q.toLowerCase();
    if (l.contains('cout')) return 'cout = Output dikhana. cout << "Hello"; cout ke saath << lagta hai. Header: #include <iostream> chahiye.';
    if (l.contains('cin')) return 'cin = Input lena. cin >> age; cin ke saath >> lagta hai. Header: iostream chahiye.';
    if (l.contains('variable')) return 'Variable = Dabba. int age = 18; Type + Naam + = + Value + ; Naam chota likho.';
    if (l.contains('constant') || l.contains('const')) return 'Constant badalta nahi. const float PI = 3.14;';
    if (l.contains('data') || l.contains('type')) return 'Data Types: int (10), float (3.14), double (bara), char (A), string ("Ali"), bool (true/false).';
    if (l.contains('header') || l.contains('library') || l.contains('include')) return 'Header File = Library. iostream=cout/cin, cmath=sqrt/pow, string=string, vector=vector, algorithm=sort, iomanip=setw, cctype=toupper, cstdlib=rand, fstream=file. Bina header ke LIBRARY ERROR aaye ga. <iostream> me aakhri > lagana zaroori hai.';
    if (l.contains('if')) return 'if = Agar. if(age>=18){ cout<<"Adult"; } else { cout<<"Bacha"; }';
    if (l.contains('loop') || l.contains('for') || l.contains('while')) return 'Loop = Baar baar kaam. for(int i=1;i<=5;i++){ cout<<i; } while(i<=5){ cout<<i; i++; }';
    if (l.contains('function')) return 'Function = Kaam ka block. int add(int a,int b){ return a+b; }';
    if (l.contains('array')) return 'Array = List. int marks[3]={90,80,70}; Counting 0 se shuru.';
    if (l.contains('error') || l.contains(';') || l.contains('semicolon')) return 'C++ me har line ke aakhir me ; lagta hai. ; bhoola to SEMICOLON ERROR. Cout likha to CASE ERROR. { } barabar nahi to BRACKET ERROR. <iostream> me > bhoola to ANGLE BRACKET ERROR.';
    if (l.contains('return')) return 'return 0; ka matlab program khatam. return ke aage ; lagana zaroori hai.';
    if (l.contains('bracket') || l.contains('{')) return '{ khola to } band karna zaroori hai. ( khola to ) band karna zaroori hai. < khola to > band karna zaroori hai.';
    return 'C++ me: 1) #include <iostream> 2) using namespace std; 3) int main(){ ... return 0; } Har line ke aakhir me ; lagao. cout, variable, loop, header likh kar poocho.';
  }

  void _ask() {
    if (_q.text.trim().isEmpty) return;
    setState(() { _chat.add({'q': _q.text, 'a': _ans(_q.text)}); _q.clear(); });
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(padding: const EdgeInsets.all(10), color: Colors.orange.shade50, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [GestureDetector(onTap: () => setState(() => _live = false), child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: !_live ? const Color(0xFF0F2A43) : Colors.white, borderRadius: BorderRadius.circular(20)), child: Text('Type - Offline', style: TextStyle(color: !_live ? Colors.white : Colors.black)))), const SizedBox(width: 8), GestureDetector(onTap: () => setState(() => _live = true), child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: _live ? Colors.red : Colors.white, borderRadius: BorderRadius.circular(20)), child: Text('LIVE VOICE - Urdu', style: TextStyle(color: _live ? Colors.white : Colors.black))))])),
      if (_live) Container(width: double.infinity, padding: const EdgeInsets.all(10), color: Colors.red.shade50, child: const Text('LIVE VOICE ON: Urdu me bol kar poocho. Background me bhi chalega.', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold))),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(10), itemCount: _chat.length, itemBuilder: (c, i) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.all(10), margin: const EdgeInsets.only(bottom: 4), decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10)), child: Text('Tum: ${_chat[i]['q']}')), Container(padding: const EdgeInsets.all(10), margin: const EdgeInsets.only(bottom: 10), decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(10)), child: Text('Assistant: ${_chat[i]['a']}'))]))),
      Padding(padding: const EdgeInsets.all(10), child: Row(children: [Expanded(child: TextField(controller: _q, decoration: const InputDecoration(hintText: 'cout kya hai? header kya hai?...', border: OutlineInputBorder()))), IconButton(onPressed: () => setState(() => _live = true), icon: const Icon(Icons.mic, color: Colors.red, size: 32)), IconButton(onPressed: _ask, icon: const Icon(Icons.send, color: Color(0xFF0F2A43), size: 30))])),
    ]);
  }
}

// ============ ASSIGNMENT ============
class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({super.key});
  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  final _t = TextEditingController(text: 'Table of 5 Assignment');
  final _c = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(10)), child: const Text('IMPORTANT: Copy Paste DISABLED. Apne Haath Se Type Karain. SUBMIT Nahi - Sirf SAVE Hai.', style: TextStyle(fontWeight: FontWeight.bold))),
      const SizedBox(height: 8),
      TextField(controller: _t, decoration: const InputDecoration(labelText: 'Assignment Ka Naam', border: OutlineInputBorder())),
      const SizedBox(height: 8),
      const Text('Today Assignment: Table of 5 using for loop.', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(10)), child: TextField(controller: _c, maxLines: null, keyboardType: TextInputType.multiline, enableInteractiveSelection: false, style: const TextStyle(color: Colors.white, fontFamily: 'monospace'), decoration: const InputDecoration(hintText: 'Yahan type karain...', hintStyle: TextStyle(color: Colors.grey), border: InputBorder.none)))),
      const SizedBox(height: 8),
      Row(children: [Expanded(child: ElevatedButton(onPressed: () { SavedStore.docs.add({'type': 'Assignment', 'title': _t.text, 'body': _c.text}); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Save Ho Gayi - Me Me Jaye Gi.'))); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), child: const Text('SAVE'))), const SizedBox(width: 8), Expanded(child: ElevatedButton(onPressed: () { Clipboard.setData(ClipboardData(text: _c.text)); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copy Ho Gaya - Share Kar Do.'))); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.green), child: const Text('SHARE')))]),
    ]));
  }
}

// ============ ME - OPEN + REVIEW + SHARE - FIXED FOR APK ============
class MeScreen extends StatefulWidget {
  const MeScreen({super.key});
  @override
  State<MeScreen> createState() => _MeScreenState();
}

class _MeScreenState extends State<MeScreen> {
  void _open(Map<String, String> d) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => SavedDetailScreen(data: d)));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Me - Meri Saved Files', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text('Bilawal Junaid Warsi - Data Sirf Is Mobile Me Hai.'),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(10)), child: Text('Total Saved: ${SavedStore.docs.length} - File Par Click Karo, Review Khul Jaye Ga.')),
          const SizedBox(height: 12),
          Expanded(
            child: SavedStore.docs.isEmpty
                ? const Center(child: Text('Abhi Koi File Save Nahi Hui.'))
                : ListView.builder(
                    itemCount: SavedStore.docs.length,
                    itemBuilder: (c, i) {
                      var d = SavedStore.docs[i];
                      String label = d['type'] == 'Program' ? 'C++ Code - Program File' : 'Assignment File';
                      return Card(
                        child: ListTile(
                          leading: Icon(d['type'] == 'Program' ? Icons.code : Icons.assignment),
                          title: Text(d['title']!),
                          subtitle: Text('$label - Review Ke Liye Click Karo'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(icon: const Icon(Icons.visibility, color: Colors.blue), onPressed: () => _open(d)),
                              IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => SavedStore.docs.removeAt(i))),
                            ],
                          ),
                          onTap: () => _open(d),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ============ SAVED DETAIL - REVIEW SCREEN - SIR / BACHA DONO REVIEW KAR SAKTE HAIN ============
class SavedDetailScreen extends StatelessWidget {
  final Map<String, String> data;
  const SavedDetailScreen({super.key, required this.data});
  @override
  Widget build(BuildContext context) {
    String label = data['type'] == 'Program' ? 'C++ Code - Program File' : 'Assignment File';
    String fullText = '$label: ${data['title']}\n\n${data['body']}\n\nSent from CodeClick App - By Bilawal Junaid Warsi';
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFF0F2A43), title: Text(data['title']!, style: const TextStyle(color: Colors.white, fontSize: 16))),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10)), child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(height: 10),
          Expanded(child: Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(10)), child: SingleChildScrollView(child: Text(data['body'] ?? '', style: const TextStyle(color: Colors.white, fontFamily: 'monospace', fontSize: 15))))),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: ElevatedButton.icon(onPressed: () { Clipboard.setData(ClipboardData(text: fullText)); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copy Ho Gaya - APK me WhatsApp Par Share Kar Do. Jo Likha Hai Wohi Share Hoga.'))); }, icon: const Icon(Icons.share), label: const Text('SHARE'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green))),
            const SizedBox(width: 8),
            Expanded(child: ElevatedButton.icon(onPressed: () { Clipboard.setData(ClipboardData(text: data['body'] ?? '')); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Code Copy Ho Gaya.'))); }, icon: const Icon(Icons.copy), label: const Text('COPY'), style: ElevatedButton.styleFrom(backgroundColor: Colors.blue))),
          ]),
          const SizedBox(height: 8),
          const Text('Review: Sir / Bacha yahan se poora parh sakta hai. Share dabao to jo likha hai wohi share hoga.', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ]),
      ),
    );
  }
}
