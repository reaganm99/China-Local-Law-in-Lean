import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcaf3647d60e_68 (published day : Nat) := reached published day
theorem rule_fcaf3647d60e_68 (published d later : Nat) (h : check_fcaf3647d60e_68 published d) (le : d ≤ later) :
    check_fcaf3647d60e_68 published later := reached_later h le
example : ¬ check_fcaf3647d60e_68 20240229 20240228 := by
  unfold check_fcaf3647d60e_68 reached
  decide
example : check_fcaf3647d60e_68 20240229 20240229 ∧ check_fcaf3647d60e_68 20240229 20240301 := by
  unfold check_fcaf3647d60e_68 reached
  decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第二十八条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d02ce5c07da_28 := reached 20181101
theorem rule_7d02ce5c07da_28 (d : Nat) (h : check_7d02ce5c07da_28 d) (later : Nat) (le : d ≤ later) :
    check_7d02ce5c07da_28 later := reached_later h le
example : ¬ check_7d02ce5c07da_28 20181031 ∧ check_7d02ce5c07da_28 20181101 := by
  unfold check_7d02ce5c07da_28 reached
  decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第六十九条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba0116bd5c90_69 := reached 20250101
theorem rule_ba0116bd5c90_69 (d : Nat) (h : check_ba0116bd5c90_69 d) (later : Nat) (le : d ≤ later) :
    check_ba0116bd5c90_69 later := reached_later h le
example : ¬ check_ba0116bd5c90_69 20241231 ∧ check_ba0116bd5c90_69 20250101 := by
  unfold check_ba0116bd5c90_69 reached
  decide

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第四十六条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_855748727ad2_46 := reached 20240301
theorem rule_855748727ad2_46 (d : Nat) (h : check_855748727ad2_46 d) (later : Nat) (le : d ≤ later) :
    check_855748727ad2_46 later := reached_later h le
example : ¬ check_855748727ad2_46 20240229 ∧ check_855748727ad2_46 20240301 := by
  unfold check_855748727ad2_46 reached
  decide

end LocalLaw.Supplement
