import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第七条　养犬人应当自养犬之日起三十日内向当地公安机关申请养犬登记，公安机关对审查符合规定应当登记的，即时核发养犬登记证、犬牌等，并可以委托诊疗机构为犬只植入电子标识。不予登记的应当说明理由。
禁止伪造、变造、转让、出借犬牌。
本条例生效前养犬的，应当自本条例生效之日起三十日内向公安机关申请养犬登记。
期限余量 · 「自养犬之日起三十日内」
-/
def left_ff808181842c261c01842c75f25b00af := remaining .day 30
theorem rule_ff808181842c261c01842c75f25b00af (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01842c75f25b00af .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181842c261c01842c75f25b00af .day 29, left_ff808181842c261c01842c75f25b00af .day 30, left_ff808181842c261c01842c75f25b00af .day 31, left_ff808181842c261c01842c75f25b00af .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十四条　违反本条例第二十二条第二款规定的，由市容和环境卫生行政主管部门责令清除，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff808181971b86bf0197c02c4248039d := inBand 5000 50000
theorem rule_ff808181971b86bf0197c02c4248039d (fen : Nat) :
    fine_ff808181971b86bf0197c02c4248039d fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff808181971b86bf0197c02c4248039d 4999, fine_ff808181971b86bf0197c02c4248039d 5000, fine_ff808181971b86bf0197c02c4248039d 50000, fine_ff808181971b86bf0197c02c4248039d 50001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第十六条　在本市城市规划区内从事建筑垃圾运输经营活动的，应当符合下列要求，并向建设工程所在地的市容环境卫生主管部门申请办理《建筑垃圾处置（运输）许可证》：
（一）具有道路运输经营资格的企业或者个人；
（二）运输车辆具备全密闭运输机械装置或者密闭苫盖装置，安装行驶记录、卫星定位等电子装置；
（三）法律、法规、规章规定的其他条件。
市容环境卫生主管部门应当自受理申请之日起七个工作日内作出决定。符合条件的，予以核发；不符合条件的，不予核发，并书面告知申请人原因。
市容环境卫生主管部门应当将核发情况向社会公布并提供免费查询服务。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_ff808181971b86bf0197c016e7d902db := remaining .workday 7
theorem rule_ff808181971b86bf0197c016e7d902db (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197c016e7d902db .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181971b86bf0197c016e7d902db .workday 6, left_ff808181971b86bf0197c016e7d902db .workday 7, left_ff808181971b86bf0197c016e7d902db .workday 8, left_ff808181971b86bf0197c016e7d902db .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文
第二十一条　违反本条例第十六条规定，不按要求安装使用监控、监测设备或者未设立卫生防护区的，由市生态环境主管部门责令限期改正，逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181971b86bf0197c0243c86036f := inBand 1000000 3000000
theorem rule_ff808181971b86bf0197c0243c86036f (fen : Nat) :
    fine_ff808181971b86bf0197c0243c86036f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181971b86bf0197c0243c86036f 999999, fine_ff808181971b86bf0197c0243c86036f 1000000, fine_ff808181971b86bf0197c0243c86036f 3000000, fine_ff808181971b86bf0197c0243c86036f 3000001) =
    (false, true, true, false) := by decide

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文
第三十八条　列入保护名录的民间传世铜鼓所有权人违反本条例第十八条规定，未办理变更手续的，由县（区）人民政府文化行政部门按每面铜鼓处三百元以上一千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def fine_ff8080816f8ed853016f8f44c385019b := inBand 30000 100000
theorem rule_ff8080816f8ed853016f8f44c385019b (fen : Nat) :
    fine_ff8080816f8ed853016f8f44c385019b fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (fine_ff8080816f8ed853016f8f44c385019b 29999, fine_ff8080816f8ed853016f8f44c385019b 30000, fine_ff8080816f8ed853016f8f44c385019b 100000, fine_ff8080816f8ed853016f8f44c385019b 100001) =
    (false, true, true, false) := by decide

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文
第二十条　违反本条例第十七条规定，由县（区）文化和旅游主管部门或者相关主管部门按照下列规定处理：
（一）有第一项损毁红色文化遗址、第二项、第三项、第四项行为的，由相关主管部门责令改正，造成严重后果的，处五万元以上二十万元以下罚款；
（二）有第五项、第六项行为的，由相关主管部门责令改正，可以并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任；
（三）有第七项在红色文化遗址本体及其附属设施上张贴广告、第八项拆除保护标志及其他保护设施行为的，由相关主管部门责令改正、赔偿损失，处二百元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181862ee02d01863a725a3a3cec := inBand 1000000 5000000
theorem rule_ff808181862ee02d01863a725a3a3cec (fen : Nat) :
    fine_ff808181862ee02d01863a725a3a3cec fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181862ee02d01863a725a3a3cec 999999, fine_ff808181862ee02d01863a725a3a3cec 1000000, fine_ff808181862ee02d01863a725a3a3cec 5000000, fine_ff808181862ee02d01863a725a3a3cec 5000001) =
    (false, true, true, false) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第三十三条　违反本条例第十六条规定，建筑施工单位或者个人承接违法建设项目施工的，由违法建设处置部门给予警告，没收违法所得；情节严重的，可以责令停业整顿、降低资质等级，并处十万元以上三十万元以下罚款，对直接责任人员给予警告，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181971b83ab0197c01dfc5d2f14 := inBand 500000 5000000
theorem rule_ff808181971b83ab0197c01dfc5d2f14 (fen : Nat) :
    fine_ff808181971b83ab0197c01dfc5d2f14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181971b83ab0197c01dfc5d2f14 499999, fine_ff808181971b83ab0197c01dfc5d2f14 500000, fine_ff808181971b83ab0197c01dfc5d2f14 5000000, fine_ff808181971b83ab0197c01dfc5d2f14 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
