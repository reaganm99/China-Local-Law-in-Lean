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

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe6b5380da82_39 := reached 20170101
theorem rule_fe6b5380da82_39 (d : Nat) (h : check_fe6b5380da82_39 d) (later : Nat) (le : d ≤ later) :
    check_fe6b5380da82_39 later := reached_later h le
example : ¬ check_fe6b5380da82_39 20161231 ∧ check_fe6b5380da82_39 20170101 := by
  unfold check_fe6b5380da82_39 reached
  decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十八条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0397479e945d_38 := reached 20131001
theorem rule_0397479e945d_38 (d : Nat) (h : check_0397479e945d_38 d) (later : Nat) (le : d ≤ later) :
    check_0397479e945d_38 later := reached_later h le
example : ¬ check_0397479e945d_38 20130930 ∧ check_0397479e945d_38 20131001 := by
  unfold check_0397479e945d_38 reached
  decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第五十一条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19da1a6ddcf5_51 := reached 20171101
theorem rule_19da1a6ddcf5_51 (d : Nat) (h : check_19da1a6ddcf5_51 d) (later : Nat) (le : d ≤ later) :
    check_19da1a6ddcf5_51 later := reached_later h le
example : ¬ check_19da1a6ddcf5_51 20171031 ∧ check_19da1a6ddcf5_51 20171101 := by
  unfold check_19da1a6ddcf5_51 reached
  decide

end LocalLaw.Supplement
