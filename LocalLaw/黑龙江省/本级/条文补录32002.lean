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

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二十五条（节选）　本条例自1991年11月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a34983e078d_25 := reached 19911120
theorem rule_6a34983e078d_25 (d : Nat) (h : check_6a34983e078d_25 d) (later : Nat) (le : d ≤ later) :
    check_6a34983e078d_25 later := reached_later h le
example : ¬ check_6a34983e078d_25 19911119 ∧ check_6a34983e078d_25 19911120 := by
  unfold check_6a34983e078d_25 reached
  decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第四十七条（节选）　本条例自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2e42380659c_47 := reached 20000901
theorem rule_d2e42380659c_47 (d : Nat) (h : check_d2e42380659c_47 d) (later : Nat) (le : d ≤ later) :
    check_d2e42380659c_47 later := reached_later h le
example : ¬ check_d2e42380659c_47 20000831 ∧ check_d2e42380659c_47 20000901 := by
  unfold check_d2e42380659c_47 reached
  decide

end LocalLaw.Supplement
