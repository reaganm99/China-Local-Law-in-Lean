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

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第五十四条（节选）　本条例自2010年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4ae13643224_54 := reached 20100101
theorem rule_c4ae13643224_54 (d : Nat) (h : check_c4ae13643224_54 d) (later : Nat) (le : d ≤ later) :
    check_c4ae13643224_54 later := reached_later h le
example : ¬ check_c4ae13643224_54 20091231 ∧ check_c4ae13643224_54 20100101 := by
  unfold check_c4ae13643224_54 reached
  decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第四十九条（节选）　本条例自2013年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5843ebd5bd0_49 := reached 20130801
theorem rule_b5843ebd5bd0_49 (d : Nat) (h : check_b5843ebd5bd0_49 d) (later : Nat) (le : d ≤ later) :
    check_b5843ebd5bd0_49 later := reached_later h le
example : ¬ check_b5843ebd5bd0_49 20130731 ∧ check_b5843ebd5bd0_49 20130801 := by
  unfold check_b5843ebd5bd0_49 reached
  decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第五十条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4a055744cc3_50 := reached 20210901
theorem rule_b4a055744cc3_50 (d : Nat) (h : check_b4a055744cc3_50 d) (later : Nat) (le : d ≤ later) :
    check_b4a055744cc3_50 later := reached_later h le
example : ¬ check_b4a055744cc3_50 20210831 ∧ check_b4a055744cc3_50 20210901 := by
  unfold check_b4a055744cc3_50 reached
  decide

end LocalLaw.Supplement
