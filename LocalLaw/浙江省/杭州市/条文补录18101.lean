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

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第四十三条（节选）　本办法自2001年7月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de0b118bafec_43 := reached 20010701
theorem rule_de0b118bafec_43 (d : Nat) (h : check_de0b118bafec_43 d) (later : Nat) (le : d ≤ later) :
    check_de0b118bafec_43 later := reached_later h le
example : ¬ check_de0b118bafec_43 20010630 ∧ check_de0b118bafec_43 20010701 := by
  unfold check_de0b118bafec_43 reached
  decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第五十八条（节选）　本条例自1999年11月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d59ff57251f_58 := reached 19991101
theorem rule_0d59ff57251f_58 (d : Nat) (h : check_0d59ff57251f_58 d) (later : Nat) (le : d ≤ later) :
    check_0d59ff57251f_58 later := reached_later h le
example : ¬ check_0d59ff57251f_58 19991031 ∧ check_0d59ff57251f_58 19991101 := by
  unfold check_0d59ff57251f_58 reached
  decide

end LocalLaw.Supplement
