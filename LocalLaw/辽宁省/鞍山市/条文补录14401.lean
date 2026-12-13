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

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十九条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64ea01b7d744_29 := reached 20120101
theorem rule_64ea01b7d744_29 (d : Nat) (h : check_64ea01b7d744_29 d) (later : Nat) (le : d ≤ later) :
    check_64ea01b7d744_29 later := reached_later h le
example : ¬ check_64ea01b7d744_29 20111231 ∧ check_64ea01b7d744_29 20120101 := by
  unfold check_64ea01b7d744_29 reached
  decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第四十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6151985deb4_47 := reached 20190101
theorem rule_b6151985deb4_47 (d : Nat) (h : check_b6151985deb4_47 d) (later : Nat) (le : d ≤ later) :
    check_b6151985deb4_47 later := reached_later h le
example : ¬ check_b6151985deb4_47 20181231 ∧ check_b6151985deb4_47 20190101 := by
  unfold check_b6151985deb4_47 reached
  decide

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三十八条（节选）　本条例自2015年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_984b0df7da74_38 := reached 20150305
theorem rule_984b0df7da74_38 (d : Nat) (h : check_984b0df7da74_38 d) (later : Nat) (le : d ≤ later) :
    check_984b0df7da74_38 later := reached_later h le
example : ¬ check_984b0df7da74_38 20150304 ∧ check_984b0df7da74_38 20150305 := by
  unfold check_984b0df7da74_38 reached
  decide

end LocalLaw.Supplement
