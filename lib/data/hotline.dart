import 'hotline_model.dart';

class HotlineData {
  static List<HotlineModel> getAll() {
    return [
      // --- หมวด: ฉุกเฉิน (Emergency) ---
      HotlineModel(
        name: 'ตำรวจ (เหตุด่วนเหตุร้าย)',
        number: '191',
        description: 'แจ้งเหตุฉุกเฉิน อาชญากรรม',
        category: 'ฉุกเฉิน',
        image: 'assets/images/g3.png',
      ),
      HotlineModel(
        name: 'เจ็บป่วยฉุกเฉิน (สพฉ.)',
        number: '1669',
        description: 'สถาบันการแพทย์ฉุกเฉินแห่งชาติ',
        category: 'ฉุกเฉิน',
        image: 'assets/images/g9.png',
      ),
      HotlineModel(
        name: 'ตำรวจน้ำ',
        number: '1196',
        description: 'แจ้งเหตุทางน้ำ หรือขอความช่วยเหลือทางทะเล',
        category: 'ฉุกเฉิน',
        image:
            'assets/images/g4.png', // เปลี่ยนเป็นชื่อไฟล์รูปโลโก้ตำรวจน้ำที่คุณมี
      ),
      HotlineModel(
        name: 'ตำรวจท่องเที่ยว',
        number: '1155',
        description: 'สายด่วนตำรวจท่องเที่ยว',
        category: 'ฉุกเฉิน',
        image: 'assets/images/h2.png',
      ),

      // --- หมวด: ธนาคาร (Banks) ---
      HotlineModel(
        name: 'ธนาคารกรุงเทพ',
        number: '1333',
        description: 'Bualuang Phone',
        category: 'ธนาคาร',
        image: 'assets/images/b1.png',
      ),
      HotlineModel(
        name: 'ธนาคารออมสิน',
        number: '1115',
        description: 'GSB Contact Center',
        category: 'ธนาคาร',
        image: 'assets/images/b2.png',
      ),
      HotlineModel(
        name: 'ธนาคารกสิกรไทย',
        number: '02-888-8888',
        description: 'K-Contact Center',
        category: 'ธนาคาร',
        image: 'assets/images/b3.png',
      ),
      HotlineModel(
        name: 'ธนาคารไทยพาณิชย์',
        number: '02-777-7777',
        description: 'SCB Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b4.png',
      ),
      HotlineModel(
        name: 'ธนาคารกรุงไทย',
        number: '02-111-1111',
        description: 'KTB Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b5.png',
      ),
      HotlineModel(
        name: 'ธนาคารกรุงศรีอยุธยา',
        number: '1572',
        description: 'Krungsri Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b6.png',
      ),
      HotlineModel(
        name: 'ธนาคารทหารไทยธนชาต (ttb)',
        number: '1428',
        description: 'ttb contact center',
        category: 'ธนาคาร',
        image: 'assets/images/b7.png',
      ),
      HotlineModel(
        name: 'ธนาคารยูโอบี (UOB)',
        number: '02-285-1555',
        description: 'UOB Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b8.png',
      ),
      HotlineModel(
        name: 'ธนาคารอาคารสงเคราะห์',
        number: '02-645-9000',
        description: 'GH Bank Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b13.png',
      ),
      HotlineModel(
        name: 'ธนาคารเพื่อการเกษตร (ธ.ก.ส.)',
        number: '02-555-0555',
        description: 'BAAC Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b14.png',
      ),
      HotlineModel(
        name: 'ธนาคารอิสลามแห่งประเทศไทย',
        number: '1302',
        description: 'iBank Call Center',
        category: 'ธนาคาร',
        image: 'assets/images/b15.png',
      ),
      HotlineModel(
        name: 'ธนาคารแห่งประเทศไทย',
        number: '1213',
        description: 'ศูนย์คุ้มครองผู้ใช้บริการทางการเงิน',
        category: 'ธนาคาร',
        image: 'assets/images/b16.png',
      ),

      // --- หมวด: เดินทาง (Travel) ---
      HotlineModel(
        name: 'สายด่วนกรมทางหลวง',
        number: '1586',
        description: 'สอบถามเส้นทาง/แจ้งเหตุ',
        category: 'เดินทาง',
        image: 'assets/images/h8.png',
      ),
      HotlineModel(
        name: 'การทางพิเศษแห่งประเทศไทย',
        number: '1543',
        description: 'สอบถามเส้นทาง/แจ้งเหตุ',
        category: 'เดินทาง',
        image: 'assets/images/h7.png',
      ),
      HotlineModel(
        name: 'การรถไฟแห่งประเทศไทย',
        number: '1690',
        description: 'สอบถามข้อมูลรถไฟ',
        category: 'เดินทาง',
        image: 'assets/images/h9.png',
      ),
      HotlineModel(
        name: 'ขสมก.',
        number: '1348',
        description: 'องค์การขนส่งมวลชนกรุงเทพ',
        category: 'เดินทาง',
        image: 'assets/images/h5.png',
      ),

      // --- หมวด: สาธารณูปโภค (Utilities) ---
      HotlineModel(
        name: 'การไฟฟ้านครหลวง',
        number: '1130',
        description: 'MEA Call Center',
        category: 'สาธารณูปโภค',
        image: 'assets/images/w1.png',
      ),
      HotlineModel(
        name: 'การไฟฟ้าภูมิภาค',
        number: '1129',
        description: 'MEA Call Center',
        category: 'สาธารณูปโภค',
        image: 'assets/images/w2.png',
      ),
      HotlineModel(
        name: 'การไฟฟ้าฝ่ายผลิตแห่งประเทศไทย',
        number: '1416',
        description: 'MEA Call Center',
        category: 'สาธารณูปโภค',
        image: 'assets/images/w3.png',
      ),
      HotlineModel(
        name: 'การประปานครหลวง',
        number: '1125',
        description: 'MWA Call Center',
        category: 'สาธารณูปโภค',
        image: 'assets/images/w4.png',
      ),
      HotlineModel(
        name: 'การประปาส่วนภูมิภาค',
        number: '1662',
        description: 'PWA Call Center',
        category: 'สาธารณูปโภค',
        image: 'assets/images/w5.png',
      ),
      // --- หมวด: การสื่อสาร (Communication) ---
      HotlineModel(
        name: 'AIS Call Center',
        number: '1175',
        description: 'สอบถามโปรโมชั่นและแจ้งปัญหาการใช้งาน',
        category: 'การสื่อสาร',
        image: 'assets/images/w5.png',
      ),
      HotlineModel(
        name: 'True Call Center',
        number: '1242',
        description: 'บริการลูกค้าทรูมูฟ เอช, ออนไลน์, วิชั่นส์',
        category: 'การสื่อสาร',
        image: 'assets/images/w6.png',
      ),
      HotlineModel(
        name: 'dtac Call Center',
        number: '1678',
        description: 'สอบถามข้อมูลบริการและปัญหาดีแทค',
        category: 'การสื่อสาร',
        image: 'assets/images/w7.png',
      ),
      HotlineModel(
        name: 'NT (TOT/CAT)',
        number: '1100',
        description: 'สอบถามอินเทอร์เน็ตบ้านและโทรศัพท์พื้นฐาน',
        category: 'การสื่อสาร',
        image: 'assets/images/w8.png',
      ),
      HotlineModel(
        name: 'กสทช. (NBTC)',
        number: '1200',
        description: 'ร้องเรียนปัญหาโทรศัพท์และสัญญาณ',
        category: 'การสื่อสาร',
        image: 'assets/images/w9.png',
      ),
    ];
  }

  static List<HotlineModel> getByCategory(String category) {
    return getAll().where((item) => item.category == category).toList();
  }
}
