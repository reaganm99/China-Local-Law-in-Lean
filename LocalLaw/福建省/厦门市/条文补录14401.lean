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

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第六十条（节选）　本条例自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d60bbb56fa37_60 := reached 20080501
theorem rule_d60bbb56fa37_60 (d : Nat) (h : check_d60bbb56fa37_60 d) (later : Nat) (le : d ≤ later) :
    check_d60bbb56fa37_60 later := reached_later h le
example : ¬ check_d60bbb56fa37_60 20080430 ∧ check_d60bbb56fa37_60 20080501 := by
  unfold check_d60bbb56fa37_60 reached
  decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第四十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea9fad361c4a_40 := reached 20090101
theorem rule_ea9fad361c4a_40 (d : Nat) (h : check_ea9fad361c4a_40 d) (later : Nat) (le : d ≤ later) :
    check_ea9fad361c4a_40 later := reached_later h le
example : ¬ check_ea9fad361c4a_40 20081231 ∧ check_ea9fad361c4a_40 20090101 := by
  unfold check_ea9fad361c4a_40 reached
  decide

end LocalLaw.Supplement
