import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文
第七十条　制定、修改、废止或者解释地方性法规的，应当自通过之日起三十日内，报辽宁省人民代表大会常务委员会批准。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff80818192289516019269dd99a44c16 := remaining .day 30
theorem rule_ff80818192289516019269dd99a44c16 (used : Nat) :
    (∃ r : Int, left_ff80818192289516019269dd99a44c16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818192289516019269dd99a44c16 .day 29, left_ff80818192289516019269dd99a44c16 .day 30, left_ff80818192289516019269dd99a44c16 .day 31, left_ff80818192289516019269dd99a44c16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文
第六十六条　市、县（市、区）民政部门应当建立养老服务举报投诉机制，公布举报电话、信箱、电子邮箱等，受理有关养老服务的举报和投诉。
民政部门应当在接到举报、投诉之日起十个工作日内，核实处理并将结果告知举报人、投诉人。
期限余量 · 「十个工作日内」
-/
def left_ff808181968021090196b49348cf322c := remaining .workday 10
theorem rule_ff808181968021090196b49348cf322c (used : Nat) :
    (∃ r : Int, left_ff808181968021090196b49348cf322c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181968021090196b49348cf322c .workday 9, left_ff808181968021090196b49348cf322c .workday 10, left_ff808181968021090196b49348cf322c .workday 11, left_ff808181968021090196b49348cf322c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文
第二十七条　农村垃圾收集、运输责任主体违反本条例第十六条规定的，由县（市）区城乡建设行政主管部门责令限期改正；逾期未改正的，处三千元以上二万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def fine_ff80808171b9f1300171c90f054c08f8 := inBand 300000 2000000
theorem rule_ff80808171b9f1300171c90f054c08f8 (fen : Nat) :
    fine_ff80808171b9f1300171c90f054c08f8 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_ff80808171b9f1300171c90f054c08f8 299999, fine_ff80808171b9f1300171c90f054c08f8 300000, fine_ff80808171b9f1300171c90f054c08f8 2000000, fine_ff80808171b9f1300171c90f054c08f8 2000001) =
    (false, true, true, false) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文
第二十八条　建设工程施工完成后，建设单位或者个人应当向市、县（市）城乡规划主管部门申请办理建设工程规划核实。
城乡规划主管部门应当自受理申请之日起五日内，派员到现场进行核实，并自受理申请之日起二十个工作日内，对符合建设工程规划许可证及其附件、附图所确定的内容的，核发建设工程规划核实合格证；对不符合的，出具整改通知书。建设单位或者个人按照整改通知书的要求整改完毕后，重新申请规划核实。
建设项目分期核发建设工程规划许可证的，建设单位可以申请分期规划核实。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff80818182257d32018261f775a92e79 := remaining .workday 20
theorem rule_ff80818182257d32018261f775a92e79 (used : Nat) :
    (∃ r : Int, left_ff80818182257d32018261f775a92e79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818182257d32018261f775a92e79 .workday 19, left_ff80818182257d32018261f775a92e79 .workday 20, left_ff80818182257d32018261f775a92e79 .workday 21, left_ff80818182257d32018261f775a92e79 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第二十条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向供热行政主管部门提出申请。供热行政主管部门应当自收到申请之日起二十日内作出是否批准的决定。准予停业或者歇业的，应当收回供热许可证，并对供热范围内的用户用热作出妥善安排；不准予停业或者歇业的，应当书面说明理由。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_2c90e5b9681cdbbd016882e5b7e1181e := remaining .day 20
theorem rule_2c90e5b9681cdbbd016882e5b7e1181e (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd016882e5b7e1181e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b9681cdbbd016882e5b7e1181e .day 19, left_2c90e5b9681cdbbd016882e5b7e1181e .day 20, left_2c90e5b9681cdbbd016882e5b7e1181e .day 21, left_2c90e5b9681cdbbd016882e5b7e1181e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第四十二条　违反本条例第二十六条第七项规定的，由有关主管部门责令改正，并处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff80818179b2b3250179c536146d0814 := inBand 2000 20000
theorem rule_ff80818179b2b3250179c536146d0814 (fen : Nat) :
    fine_ff80818179b2b3250179c536146d0814 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff80818179b2b3250179c536146d0814 1999, fine_ff80818179b2b3250179c536146d0814 2000, fine_ff80818179b2b3250179c536146d0814 20000, fine_ff80818179b2b3250179c536146d0814 20001) =
    (false, true, true, false) := by decide

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文
第二十三条　雷电防护装置检测机构在本市行政区域内从事雷电防护装置检测活动，应当在检测项目完成后十五个工作日内，按照要求向检测项目所在地气象主管机构报送检测信息，接受当地气象主管机构的监督管理。
气象主管机构应当建立信用管理制度，将雷电防护装置检测机构的检测活动、检测质量监督检查结果纳入信用档案，将雷电防护装置检测机构的违法失信信息，通过信用信息公示系统依法公示。
期限余量 · 「十五个工作日内」
-/
def left_ff8081818f958fb8018fa5969b836d2c := remaining .workday 15
theorem rule_ff8081818f958fb8018fa5969b836d2c (used : Nat) :
    (∃ r : Int, left_ff8081818f958fb8018fa5969b836d2c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818f958fb8018fa5969b836d2c .workday 14, left_ff8081818f958fb8018fa5969b836d2c .workday 15, left_ff8081818f958fb8018fa5969b836d2c .workday 16, left_ff8081818f958fb8018fa5969b836d2c .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第四十二条　违反本条例第十五条第二款规定，擅自移动、损毁界桩或者标识牌的，由水行政主管部门责令改正，恢复原状，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818179c0e42e0179c53cf27b03c6 := inBand 20000 200000
theorem rule_ff80818179c0e42e0179c53cf27b03c6 (fen : Nat) :
    fine_ff80818179c0e42e0179c53cf27b03c6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818179c0e42e0179c53cf27b03c6 19999, fine_ff80818179c0e42e0179c53cf27b03c6 20000, fine_ff80818179c0e42e0179c53cf27b03c6 200000, fine_ff80818179c0e42e0179c53cf27b03c6 200001) =
    (false, true, true, false) := by decide

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文
第二十二条　违反本条例，有下列（一）、（二）、（三）项行为之一的单位和个人，由相关行政主管部门依法给予行政处罚；有下列（四）、（五）项行为之一的单位和个人，由自然保护区管理机构依法给予行政处罚；构成犯罪的，依法追究刑事责任：
（一）违反本条例第八条、第十五条第一、二、三款，第十七条第一款第（二）（三）（五）项规定的，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，按照破坏面积处以每平方米二十元以上五十元以下罚款。对受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚；
（二）违反本条例第十五条第三款规定，造成损害的，应当责令停产整治，同时采取补救措施；情节严重的，报有批准权的人民政府予以处理；
（三）违反本条例第十七条第一款第(一)项规定的，责令限期恢复原状，并处以三千元以上一万元以下的罚款。违反第十七条第一款第（四）项规定的，处二万元以上二十万元以下罚款；
（四）违反本条例第十八条规定的，责令停止违法行为，限期恢复原状，并处以一百元以上一千元以下的罚款；情节严重的可以处一千元以上五千元以下罚款；
（五）违反本条例第十九条、第二十条、第二十一条规定的，责令停止违法行为，并处以一百元以上一千元以下的罚款；情节严重的可以处一千元以上五千元以下罚款。
前款规定的恢复原状，当事人逾期未履行的，由相关行政主管部门组织代为恢复，所需费用由当事人承担。
自然保护区内涉及林业、水务、国土资源、海洋与渔业、农业等方面违法行为的处罚，由各相关部门按照有关法律、法规的规定给予处罚。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_2c90e5b96214c501016482015f106a8e := inBand 300000 1000000
theorem rule_2c90e5b96214c501016482015f106a8e (fen : Nat) :
    fine_2c90e5b96214c501016482015f106a8e fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_2c90e5b96214c501016482015f106a8e 299999, fine_2c90e5b96214c501016482015f106a8e 300000, fine_2c90e5b96214c501016482015f106a8e 1000000, fine_2c90e5b96214c501016482015f106a8e 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
