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

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
归档原文节选
第五十七条　本条
归档止于“本条”。按对应通过和批准记录及对照文本第五十七条补核日期。
对照材料 https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=59050
-/
def check_2ed894ca30c5_57 := reached 20150701
theorem rule_2ed894ca30c5_57 (d : Nat) (h : check_2ed894ca30c5_57 d) (later : Nat) (le : d ≤ later) :
    check_2ed894ca30c5_57 later := reached_later h le
example : ¬ check_2ed894ca30c5_57 20150630 ∧ check_2ed894ca30c5_57 20150701 := by
  unfold check_2ed894ca30c5_57 reached
  decide

end LocalLaw.Supplement
