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

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第六十三条（节选）　本条例自2007年4月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef06595ad1cd_63 := reached 20070401
theorem rule_ef06595ad1cd_63 (d : Nat) (h : check_ef06595ad1cd_63 d) (later : Nat) (le : d ≤ later) :
    check_ef06595ad1cd_63 later := reached_later h le
example : ¬ check_ef06595ad1cd_63 20070331 ∧ check_ef06595ad1cd_63 20070401 := by
  unfold check_ef06595ad1cd_63 reached
  decide

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第十六条（节选）　本条例自二OO二年七月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb00f18dead6_16 := reached 20020701
theorem rule_fb00f18dead6_16 (d : Nat) (h : check_fb00f18dead6_16 d) (later : Nat) (le : d ≤ later) :
    check_fb00f18dead6_16 later := reached_later h le
example : ¬ check_fb00f18dead6_16 20020630 ∧ check_fb00f18dead6_16 20020701 := by
  unfold check_fb00f18dead6_16 reached
  decide

end LocalLaw.Supplement
