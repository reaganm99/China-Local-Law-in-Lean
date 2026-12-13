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

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
归档原文节选
第四十五条　本办法自20l0年1月1日起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。
对照材料 https://www.hunan.gov.cn/hnszf/xxgk/yjgl/flfg_1/201301/t20130108_4866588.html
对照材料 https://hunan.gov.cn/hnszf/xxgk/yjgl/flfg_1/201301/t20130108_4866550.html
-/
def check_29affa43c86a_45 := reached 20100101
theorem rule_29affa43c86a_45 (d : Nat) (h : check_29affa43c86a_45 d) (later : Nat) (le : d ≤ later) :
    check_29affa43c86a_45 later := reached_later h le
example : ¬ check_29affa43c86a_45 20091231 ∧ check_29affa43c86a_45 20100101 := by
  unfold check_29affa43c86a_45 reached
  decide

end LocalLaw.Supplement
