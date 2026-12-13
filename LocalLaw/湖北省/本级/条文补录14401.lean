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

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42a3bf1a96dd_69 := reached 20190101
theorem rule_42a3bf1a96dd_69 (d : Nat) (h : check_42a3bf1a96dd_69 d) (later : Nat) (le : d ≤ later) :
    check_42a3bf1a96dd_69 later := reached_later h le
example : ¬ check_42a3bf1a96dd_69 20181231 ∧ check_42a3bf1a96dd_69 20190101 := by
  unfold check_42a3bf1a96dd_69 reached
  decide

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第六十条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4d0975baf0a_60 := reached 20191101
theorem rule_b4d0975baf0a_60 (d : Nat) (h : check_b4d0975baf0a_60 d) (later : Nat) (le : d ≤ later) :
    check_b4d0975baf0a_60 later := reached_later h le
example : ¬ check_b4d0975baf0a_60 20191031 ∧ check_b4d0975baf0a_60 20191101 := by
  unfold check_b4d0975baf0a_60 reached
  decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第四十三条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a402c77fa88_43 := reached 20190601
theorem rule_6a402c77fa88_43 (d : Nat) (h : check_6a402c77fa88_43 d) (later : Nat) (le : d ≤ later) :
    check_6a402c77fa88_43 later := reached_later h le
example : ¬ check_6a402c77fa88_43 20190531 ∧ check_6a402c77fa88_43 20190601 := by
  unfold check_6a402c77fa88_43 reached
  decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5354f9d80627_33 (published day : Nat) := reached published day
theorem rule_5354f9d80627_33 (published d later : Nat) (h : check_5354f9d80627_33 published d) (le : d ≤ later) :
    check_5354f9d80627_33 published later := reached_later h le
example : ¬ check_5354f9d80627_33 20240229 20240228 := by
  unfold check_5354f9d80627_33 reached
  decide
example : check_5354f9d80627_33 20240229 20240229 ∧ check_5354f9d80627_33 20240229 20240301 := by
  unfold check_5354f9d80627_33 reached
  decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第六十九条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0292a1a33743_69 := reached 20110601
theorem rule_0292a1a33743_69 (d : Nat) (h : check_0292a1a33743_69 d) (later : Nat) (le : d ≤ later) :
    check_0292a1a33743_69 later := reached_later h le
example : ¬ check_0292a1a33743_69 20110531 ∧ check_0292a1a33743_69 20110601 := by
  unfold check_0292a1a33743_69 reached
  decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第五十六条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85d358200c7f_56 := reached 20091201
theorem rule_85d358200c7f_56 (d : Nat) (h : check_85d358200c7f_56 d) (later : Nat) (le : d ≤ later) :
    check_85d358200c7f_56 later := reached_later h le
example : ¬ check_85d358200c7f_56 20091130 ∧ check_85d358200c7f_56 20091201 := by
  unfold check_85d358200c7f_56 reached
  decide

end LocalLaw.Supplement
