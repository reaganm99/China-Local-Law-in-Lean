import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文
第二十八条　经营单位违反本条例规定，销售禁止、限制目录内不可降解一次性塑料制品的，由自治州、县人民政府市场监督管理部门责令限期改正，没收违法销售的不可降解一次性塑料制品；逾期不改正的，处一万元以上十万元以下罚款。
零售摊贩违反本条例规定，销售禁止、限制目录内不可降解一次性塑料制品的，由自治州、县人民政府市场监督管理部门责令限期改正，没收违法销售的不可降解一次性塑料制品；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818ba41cb4018bae57d75f3c0c := inBand 1000000 10000000
theorem rule_ff8081818ba41cb4018bae57d75f3c0c (fen : Nat) :
    fine_ff8081818ba41cb4018bae57d75f3c0c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818ba41cb4018bae57d75f3c0c 999999, fine_ff8081818ba41cb4018bae57d75f3c0c 1000000, fine_ff8081818ba41cb4018bae57d75f3c0c 10000000, fine_ff8081818ba41cb4018bae57d75f3c0c 10000001) =
    (false, true, true, false) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文
第五十六条　州人民代表大会及其常务委员会通过的自治条例、单行条例、地方性法规，应当在通过之日起三十日内，将自治条例、单行条例、地方性法规文本及说明报省人大常委会。
期限余量 · 「三十日内」
-/
def left_ff808181907350630190e9b849ce1fe9 := remaining .day 30
theorem rule_ff808181907350630190e9b849ce1fe9 (used : Nat) :
    (∃ r : Int, left_ff808181907350630190e9b849ce1fe9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181907350630190e9b849ce1fe9 .day 29, left_ff808181907350630190e9b849ce1fe9 .day 30, left_ff808181907350630190e9b849ce1fe9 .day 31, left_ff808181907350630190e9b849ce1fe9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第十条　供热工程应当符合供热专项规划，并依法办理审批手续。
供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并严格执行国家和省有关技术标准和技术规范。
新建、改建、扩建建设工程配套建设的供热设施，应当与主体工程同时设计、同时施工、同时验收。
建设单位对供热工程组织竣工验收时，应当通知供热单位参加，并自供热工程竣工验收合格之日起十五日内，向县人民政府住房城乡建设主管部门备案。供热工程未经验收或者验收不合格的，不得交付使用。
建设单位应当按规定收集、整理供热工程项目资料，建立供热工程项目档案，在竣工验收后报送城建档案管理机构，并及时向供热单位移交。
期限余量 · 「自供热工程竣工验收合格之日起十五日内」
-/
def left_ff8081819ff54a6401a047834ce4379c := remaining .day 15
theorem rule_ff8081819ff54a6401a047834ce4379c (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a047834ce4379c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54a6401a047834ce4379c .day 14, left_ff8081819ff54a6401a047834ce4379c .day 15, left_ff8081819ff54a6401a047834ce4379c .day 16, left_ff8081819ff54a6401a047834ce4379c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
