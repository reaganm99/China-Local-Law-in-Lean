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

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第七十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf0f55f0c6b3_70 (published day : Nat) := reached published day
theorem rule_bf0f55f0c6b3_70 (published d later : Nat) (h : check_bf0f55f0c6b3_70 published d) (le : d ≤ later) :
    check_bf0f55f0c6b3_70 published later := reached_later h le
example : ¬ check_bf0f55f0c6b3_70 20240229 20240228 := by
  unfold check_bf0f55f0c6b3_70 reached
  decide
example : check_bf0f55f0c6b3_70 20240229 20240229 ∧ check_bf0f55f0c6b3_70 20240229 20240301 := by
  unfold check_bf0f55f0c6b3_70 reached
  decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第二十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_423f8109b586_20 := reached 20220501
theorem rule_423f8109b586_20 (d : Nat) (h : check_423f8109b586_20 d) (later : Nat) (le : d ≤ later) :
    check_423f8109b586_20 later := reached_later h le
example : ¬ check_423f8109b586_20 20220430 ∧ check_423f8109b586_20 20220501 := by
  unfold check_423f8109b586_20 reached
  decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第四十四条（节选）　本条例自2020年8月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75944c281c74_44 := reached 20200810
theorem rule_75944c281c74_44 (d : Nat) (h : check_75944c281c74_44 d) (later : Nat) (le : d ≤ later) :
    check_75944c281c74_44 later := reached_later h le
example : ¬ check_75944c281c74_44 20200809 ∧ check_75944c281c74_44 20200810 := by
  unfold check_75944c281c74_44 reached
  decide

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十八条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ce8be850ce8_28 := reached 20200101
theorem rule_2ce8be850ce8_28 (d : Nat) (h : check_2ce8be850ce8_28 d) (later : Nat) (le : d ≤ later) :
    check_2ce8be850ce8_28 later := reached_later h le
example : ¬ check_2ce8be850ce8_28 20191231 ∧ check_2ce8be850ce8_28 20200101 := by
  unfold check_2ce8be850ce8_28 reached
  decide

end LocalLaw.Supplement
