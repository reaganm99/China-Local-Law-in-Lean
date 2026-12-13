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

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第三十四条（节选）　本办法经山西省人民代表大会常务委员会批准后，自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da2ff37411b1_34 := reached 19960101
theorem rule_da2ff37411b1_34 (d : Nat) (h : check_da2ff37411b1_34 d) (later : Nat) (le : d ≤ later) :
    check_da2ff37411b1_34 later := reached_later h le
example : ¬ check_da2ff37411b1_34 19951231 ∧ check_da2ff37411b1_34 19960101 := by
  unfold check_da2ff37411b1_34 reached
  decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第四十六条（节选）　本条例自2018年5月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_034014c7c57e_46 := reached 20180501
theorem rule_034014c7c57e_46 (d : Nat) (h : check_034014c7c57e_46 d) (later : Nat) (le : d ≤ later) :
    check_034014c7c57e_46 later := reached_later h le
example : ¬ check_034014c7c57e_46 20180430 ∧ check_034014c7c57e_46 20180501 := by
  unfold check_034014c7c57e_46 reached
  decide

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第十二条（节选）　本规定经山西省人民代表大会常务委员会批准后自1994年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0edf19583ac1_12 := reached 19940901
theorem rule_0edf19583ac1_12 (d : Nat) (h : check_0edf19583ac1_12 d) (later : Nat) (le : d ≤ later) :
    check_0edf19583ac1_12 later := reached_later h le
example : ¬ check_0edf19583ac1_12 19940831 ∧ check_0edf19583ac1_12 19940901 := by
  unfold check_0edf19583ac1_12 reached
  decide

end LocalLaw.Supplement
