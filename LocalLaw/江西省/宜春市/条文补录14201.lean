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

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第六十二条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7d2d527fada_62 := reached 20211001
theorem rule_a7d2d527fada_62 (d : Nat) (h : check_a7d2d527fada_62 d) (later : Nat) (le : d ≤ later) :
    check_a7d2d527fada_62 later := reached_later h le
example : ¬ check_a7d2d527fada_62 20210930 ∧ check_a7d2d527fada_62 20211001 := by
  unfold check_a7d2d527fada_62 reached
  decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第四十八条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55eb2ab81a46_48 := reached 20200101
theorem rule_55eb2ab81a46_48 (d : Nat) (h : check_55eb2ab81a46_48 d) (later : Nat) (le : d ≤ later) :
    check_55eb2ab81a46_48 later := reached_later h le
example : ¬ check_55eb2ab81a46_48 20191231 ∧ check_55eb2ab81a46_48 20200101 := by
  unfold check_55eb2ab81a46_48 reached
  decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第三十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_380079c54302_38 := reached 20210101
theorem rule_380079c54302_38 (d : Nat) (h : check_380079c54302_38 d) (later : Nat) (le : d ≤ later) :
    check_380079c54302_38 later := reached_later h le
example : ¬ check_380079c54302_38 20201231 ∧ check_380079c54302_38 20210101 := by
  unfold check_380079c54302_38 reached
  decide

end LocalLaw.Supplement
