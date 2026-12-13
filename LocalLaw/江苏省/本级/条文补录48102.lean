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

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
归档原文节选
第三十五条　本条例自2007年2月1起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。
对照材料 https://faolex.fao.org/docs/pdf/chn140583.pdf#page=1
对照材料 https://www.jsrd.gov.cn/qwfb/sjfg/200812/t20081231_1221043.shtml
-/
def check_d0f5e6a79d4f_35 := reached 20070201
theorem rule_d0f5e6a79d4f_35 (d : Nat) (h : check_d0f5e6a79d4f_35 d) (later : Nat) (le : d ≤ later) :
    check_d0f5e6a79d4f_35 later := reached_later h le
example : ¬ check_d0f5e6a79d4f_35 20070131 ∧ check_d0f5e6a79d4f_35 20070201 := by
  unfold check_d0f5e6a79d4f_35 reached
  decide

end LocalLaw.Supplement
