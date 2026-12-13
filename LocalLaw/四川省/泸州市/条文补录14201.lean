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

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27c17fb32b75_86 (published day : Nat) := reached published day
theorem rule_27c17fb32b75_86 (published d later : Nat) (h : check_27c17fb32b75_86 published d) (le : d ≤ later) :
    check_27c17fb32b75_86 published later := reached_later h le
example : ¬ check_27c17fb32b75_86 20240229 20240228 := by
  unfold check_27c17fb32b75_86 reached
  decide
example : check_27c17fb32b75_86 20240229 20240229 ∧ check_27c17fb32b75_86 20240229 20240301 := by
  unfold check_27c17fb32b75_86 reached
  decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第四十八条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7271edafc76c_48 := reached 20201101
theorem rule_7271edafc76c_48 (d : Nat) (h : check_7271edafc76c_48 d) (later : Nat) (le : d ≤ later) :
    check_7271edafc76c_48 later := reached_later h le
example : ¬ check_7271edafc76c_48 20201031 ∧ check_7271edafc76c_48 20201101 := by
  unfold check_7271edafc76c_48 reached
  decide

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第三十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23566d75acb0_34 := reached 20221001
theorem rule_23566d75acb0_34 (d : Nat) (h : check_23566d75acb0_34 d) (later : Nat) (le : d ≤ later) :
    check_23566d75acb0_34 later := reached_later h le
example : ¬ check_23566d75acb0_34 20220930 ∧ check_23566d75acb0_34 20221001 := by
  unfold check_23566d75acb0_34 reached
  decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第四十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ddc0d9a03f8_42 := reached 20230101
theorem rule_9ddc0d9a03f8_42 (d : Nat) (h : check_9ddc0d9a03f8_42 d) (later : Nat) (le : d ≤ later) :
    check_9ddc0d9a03f8_42 later := reached_later h le
example : ¬ check_9ddc0d9a03f8_42 20221231 ∧ check_9ddc0d9a03f8_42 20230101 := by
  unfold check_9ddc0d9a03f8_42 reached
  decide

end LocalLaw.Supplement
