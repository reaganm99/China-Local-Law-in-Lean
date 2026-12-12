import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文
第三十四条　违反本条例规定，在风景名胜区内有下列行为之一的，由五台山管委会责令改正，并处罚款；造成损失的，应当依法予以赔偿：
（一）个人挖沙、取土，破坏景观、植被、地形地貌的，处一千元以上一万元以下罚款；
（二）施工单位随意倾倒建筑垃圾和工程渣土的，对周围景物、水体、林草植被和地形地貌造成破坏的，处二万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款。
（三）擅自从境外引进种质资源、野生动植物物种的，由有关野生动植物保护主管部门没收引进的种质资源、野生动植物物种，并处五万元以上二十五万元以下的罚款；擅自实施将境外引进的野生动物放归野外环境的，由有关野生动物保护主管部门责令限期捕回，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181842c261c01852d4c84b63061 := inBand 1000000 5000000
theorem rule_ff808181842c261c01852d4c84b63061 (fen : Nat) :
    fine_ff808181842c261c01852d4c84b63061 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181842c261c01852d4c84b63061 999999, fine_ff808181842c261c01852d4c84b63061 1000000, fine_ff808181842c261c01852d4c84b63061 5000000, fine_ff808181842c261c01852d4c84b63061 5000001) =
    (false, true, true, false) := by decide

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文
第二十五条　对违反本条例第十四条第四款规定，擅自设置、移动、涂改或者损毁保护标志牌的，由代县人民政府城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处三千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808177e757ac01781f2c488b3913 := inBand 1000000 5000000
theorem rule_ff80808177e757ac01781f2c488b3913 (fen : Nat) :
    fine_ff80808177e757ac01781f2c488b3913 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e757ac01781f2c488b3913 999999, fine_ff80808177e757ac01781f2c488b3913 1000000, fine_ff80808177e757ac01781f2c488b3913 5000000, fine_ff80808177e757ac01781f2c488b3913 5000001) =
    (false, true, true, false) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文
第六十条　市人民代表大会及其常务委员会审议通过的法规，常务委员会应当将报请批准的书面报告、法规文本及说明在法规通过之日起十五日内报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_ff80818191d60d4101920454bec423c9 := remaining .day 15
theorem rule_ff80818191d60d4101920454bec423c9 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d4101920454bec423c9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191d60d4101920454bec423c9 .day 14, left_ff80818191d60d4101920454bec423c9 .day 15, left_ff80818191d60d4101920454bec423c9 .day 16, left_ff80818191d60d4101920454bec423c9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第二十七条　家政服务机构指派或者介绍未持有有效身份证明的家政服务人员从事家政服务的，或者为未持有有效身份证明的家政服务消费者指派或者介绍家政服务人员的，由政府商务主管部门责令改正，拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081818c24df58018cce56e75f646c := inBand 20000 100000
theorem rule_ff8081818c24df58018cce56e75f646c (fen : Nat) :
    fine_ff8081818c24df58018cce56e75f646c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081818c24df58018cce56e75f646c 19999, fine_ff8081818c24df58018cce56e75f646c 20000, fine_ff8081818c24df58018cce56e75f646c 100000, fine_ff8081818c24df58018cce56e75f646c 100001) =
    (false, true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第十八条　行政审批主管部门应当自受理申请之日起七个工作日内对申请材料进行审查，对符合设置要求的，核发大型户外广告设施设置许可证；对不符合设置要求的，不予许可，并书面说明理由。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_ff8081818a1cb546018a839716b12783 := remaining .workday 7
theorem rule_ff8081818a1cb546018a839716b12783 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a839716b12783 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818a1cb546018a839716b12783 .workday 6, left_ff8081818a1cb546018a839716b12783 .workday 7, left_ff8081818a1cb546018a839716b12783 .workday 8, left_ff8081818a1cb546018a839716b12783 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第十五条　公安机关交通管理部门应当自受理之日起两个工作日内办结注册登记业务。对不符合登记条件的，应当向申请人书面说明不予登记的理由。
期限余量 · 「自受理之日起两个工作日内」
-/
def left_ff808181927f12760196c397871105e9 := remaining .workday 2
theorem rule_ff808181927f12760196c397871105e9 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196c397871105e9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff808181927f12760196c397871105e9 .workday 1, left_ff808181927f12760196c397871105e9 .workday 2, left_ff808181927f12760196c397871105e9 .workday 3, left_ff808181927f12760196c397871105e9 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文
第二十七条　违反本条例第十六条第三款规定，擅自停止使用节水设施的，由水行政主管部门责令限期改正;逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818187c29b5001882cf0ef2d3f20 := inBand 1000000 5000000
theorem rule_ff80818187c29b5001882cf0ef2d3f20 (fen : Nat) :
    fine_ff80818187c29b5001882cf0ef2d3f20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818187c29b5001882cf0ef2d3f20 999999, fine_ff80818187c29b5001882cf0ef2d3f20 1000000, fine_ff80818187c29b5001882cf0ef2d3f20 5000000, fine_ff80818187c29b5001882cf0ef2d3f20 5000001) =
    (false, true, true, false) := by decide

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文
第三十一条　擅自移动、拆除、损毁长城保护标志、警示标志的，由长城所在地县（市、区）人民政府文物主管部门责令改正，给予警告；造成严重后果的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80808177e75f8801781f371d463848 := inBand 1000000 3000000
theorem rule_ff80808177e75f8801781f371d463848 (fen : Nat) :
    fine_ff80808177e75f8801781f371d463848 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808177e75f8801781f371d463848 999999, fine_ff80808177e75f8801781f371d463848 1000000, fine_ff80808177e75f8801781f371d463848 3000000, fine_ff80808177e75f8801781f371d463848 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
