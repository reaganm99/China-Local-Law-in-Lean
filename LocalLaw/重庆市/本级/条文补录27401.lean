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

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第四十条（节选）　本条例自2018年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4dde4c1cf394_40 := reached 20180101
theorem rule_4dde4c1cf394_40 (d : Nat) (h : check_4dde4c1cf394_40 d) (later : Nat) (le : d ≤ later) :
    check_4dde4c1cf394_40 later := reached_later h le
example : ¬ check_4dde4c1cf394_40 20171231 ∧ check_4dde4c1cf394_40 20180101 := by
  unfold check_4dde4c1cf394_40 reached
  decide

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第三十三条（节选）　本条例自2022年8月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60e5784da9e6_33 := reached 20220801
theorem rule_60e5784da9e6_33 (d : Nat) (h : check_60e5784da9e6_33 d) (later : Nat) (le : d ≤ later) :
    check_60e5784da9e6_33 later := reached_later h le
example : ¬ check_60e5784da9e6_33 20220731 ∧ check_60e5784da9e6_33 20220801 := by
  unfold check_60e5784da9e6_33 reached
  decide

end LocalLaw.Supplement
