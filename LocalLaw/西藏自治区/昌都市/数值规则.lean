import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文
第四十九条　经自治区人民代表大会常务委员会批准的地方性法规，由市人民代表大会常务委员会发布公告予以公布。公告应当载明该地方性法规的制定机关和通过日期，批准机关和批准时间、施行日期。
常务委员会公告和地方性法规文本以及草案的说明、审议结果报告等，应当自批准之日起三十日内，在《昌都市人民代表大会常务委员会公报》、昌都人大微信公众号和《昌都报》上刊登。
在《昌都市人民代表大会常务委员会公报》刊登的地方性法规文本为标准文本。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff808181971b86bf01977d01baa852e1 := remaining .day 30
theorem rule_ff808181971b86bf01977d01baa852e1 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf01977d01baa852e1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b86bf01977d01baa852e1 .day 29, left_ff808181971b86bf01977d01baa852e1 .day 30, left_ff808181971b86bf01977d01baa852e1 .day 31, left_ff808181971b86bf01977d01baa852e1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文
第三十条　违反本条例第二十二条规定，由城市绿化主管部门予以警告、责令停止侵害、限期整改，可以按照下列规定处以罚款：
（一）违反第一项至第五项的，处五十元以上二百元以下的罚款；
（二）违反第六项的，处五百元以上二千元以下的罚款；
违反本条规定造成损失的，依法承担赔偿责任；违反治安管理的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff80808174bf92f101751fd7ce533787 := inBand 5000 20000
theorem rule_ff80808174bf92f101751fd7ce533787 (fen : Nat) :
    fine_ff80808174bf92f101751fd7ce533787 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808174bf92f101751fd7ce533787 4999, fine_ff80808174bf92f101751fd7ce533787 5000, fine_ff80808174bf92f101751fd7ce533787 20000, fine_ff80808174bf92f101751fd7ce533787 20001) =
    (false, true, true, false) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文
第六十一条　违反本条例第二十条规定，未公布施工期限、未及时清理泥土、污物的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80808177e75f8801790750478b5f0b := inBand 20000 200000
theorem rule_ff80808177e75f8801790750478b5f0b (fen : Nat) :
    fine_ff80808177e75f8801790750478b5f0b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80808177e75f8801790750478b5f0b 19999, fine_ff80808177e75f8801790750478b5f0b 20000, fine_ff80808177e75f8801790750478b5f0b 200000, fine_ff80808177e75f8801790750478b5f0b 200001) =
    (false, true, true, false) := by decide

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文
第二十六条　违反本条例规定有下列行为之一的，由有关部门按照管理权限给予行政处罚：
（一）未按照规定参加消灭病媒生物活动的单位，处以200元以上1000元以下罚款，个人处以50元以上200元以下罚款；
（二）未按照规定做好消灭病媒生物工作，使病媒生物密度未控制在国家规定标准内的单位和个体经营者，处以200元以上l000元以下罚款；
（三）未按照规定生产、经营杀灭病媒生物药剂和器械的，按照《危险化学品安全管理条例》进行处罚；构成犯罪的，依法追究刑事责任。
（四）违反本条例第十三条第二款、第十九条规定的，给予警告，并可处10元以上50元以下罚款。
罚款区间 · 「10元以上50元以下罚款」
-/
def fine_ff80808175265dd401766fedd2f7761b := inBand 1000 5000
theorem rule_ff80808175265dd401766fedd2f7761b (fen : Nat) :
    fine_ff80808175265dd401766fedd2f7761b fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (fine_ff80808175265dd401766fedd2f7761b 999, fine_ff80808175265dd401766fedd2f7761b 1000, fine_ff80808175265dd401766fedd2f7761b 5000, fine_ff80808175265dd401766fedd2f7761b 5001) =
    (false, true, true, false) := by decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第三十条　违反本条例规定，在分散式饮用水水源保护范围内新建、改建、扩建排放污染物的建设项目或者建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181989c86500198a7bcc51c027f := inBand 10000000 50000000
theorem rule_ff808181989c86500198a7bcc51c027f (fen : Nat) :
    fine_ff808181989c86500198a7bcc51c027f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181989c86500198a7bcc51c027f 9999999, fine_ff808181989c86500198a7bcc51c027f 10000000, fine_ff808181989c86500198a7bcc51c027f 50000000, fine_ff808181989c86500198a7bcc51c027f 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
