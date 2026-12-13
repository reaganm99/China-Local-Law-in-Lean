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

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c545c05869d9_10 (published day : Nat) := reached published day
theorem rule_c545c05869d9_10 (published d later : Nat) (h : check_c545c05869d9_10 published d) (le : d ≤ later) :
    check_c545c05869d9_10 published later := reached_later h le
example : ¬ check_c545c05869d9_10 20240229 20240228 := by
  unfold check_c545c05869d9_10 reached
  decide
example : check_c545c05869d9_10 20240229 20240229 ∧ check_c545c05869d9_10 20240229 20240301 := by
  unfold check_c545c05869d9_10 reached
  decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第六十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_644c50a64345_63 (published day : Nat) := reached published day
theorem rule_644c50a64345_63 (published d later : Nat) (h : check_644c50a64345_63 published d) (le : d ≤ later) :
    check_644c50a64345_63 published later := reached_later h le
example : ¬ check_644c50a64345_63 20240229 20240228 := by
  unfold check_644c50a64345_63 reached
  decide
example : check_644c50a64345_63 20240229 20240229 ∧ check_644c50a64345_63 20240229 20240301 := by
  unfold check_644c50a64345_63 reached
  decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第二十八条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_141d49870ee7_28 := reached 20180501
theorem rule_141d49870ee7_28 (d : Nat) (h : check_141d49870ee7_28 d) (later : Nat) (le : d ≤ later) :
    check_141d49870ee7_28 later := reached_later h le
example : ¬ check_141d49870ee7_28 20180430 ∧ check_141d49870ee7_28 20180501 := by
  unfold check_141d49870ee7_28 reached
  decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第四十二条（节选）　本条例自2022年10月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13f2540452ed_42 := reached 20221015
theorem rule_13f2540452ed_42 (d : Nat) (h : check_13f2540452ed_42 d) (later : Nat) (le : d ≤ later) :
    check_13f2540452ed_42 later := reached_later h le
example : ¬ check_13f2540452ed_42 20221014 ∧ check_13f2540452ed_42 20221015 := by
  unfold check_13f2540452ed_42 reached
  decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第四十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ff8c5397f83_40 := reached 20170101
theorem rule_5ff8c5397f83_40 (d : Nat) (h : check_5ff8c5397f83_40 d) (later : Nat) (le : d ≤ later) :
    check_5ff8c5397f83_40 later := reached_later h le
example : ¬ check_5ff8c5397f83_40 20161231 ∧ check_5ff8c5397f83_40 20170101 := by
  unfold check_5ff8c5397f83_40 reached
  decide

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十九条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52b38420a9d9_39 := reached 20200501
theorem rule_52b38420a9d9_39 (d : Nat) (h : check_52b38420a9d9_39 d) (later : Nat) (le : d ≤ later) :
    check_52b38420a9d9_39 later := reached_later h le
example : ¬ check_52b38420a9d9_39 20200430 ∧ check_52b38420a9d9_39 20200501 := by
  unfold check_52b38420a9d9_39 reached
  decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第三十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffb29b320ede_33 := reached 20220501
theorem rule_ffb29b320ede_33 (d : Nat) (h : check_ffb29b320ede_33 d) (later : Nat) (le : d ≤ later) :
    check_ffb29b320ede_33 later := reached_later h le
example : ¬ check_ffb29b320ede_33 20220430 ∧ check_ffb29b320ede_33 20220501 := by
  unfold check_ffb29b320ede_33 reached
  decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第五十三条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc4a37c559f5_53 := reached 20170101
theorem rule_fc4a37c559f5_53 (d : Nat) (h : check_fc4a37c559f5_53 d) (later : Nat) (le : d ≤ later) :
    check_fc4a37c559f5_53 later := reached_later h le
example : ¬ check_fc4a37c559f5_53 20161231 ∧ check_fc4a37c559f5_53 20170101 := by
  unfold check_fc4a37c559f5_53 reached
  decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三十九条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0aed0c475d80_39 := reached 20210701
theorem rule_0aed0c475d80_39 (d : Nat) (h : check_0aed0c475d80_39 d) (later : Nat) (le : d ≤ later) :
    check_0aed0c475d80_39 later := reached_later h le
example : ¬ check_0aed0c475d80_39 20210630 ∧ check_0aed0c475d80_39 20210701 := by
  unfold check_0aed0c475d80_39 reached
  decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第四十一条（节选）　本条例自2019年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4d17d614b45_41 := reached 20190101
theorem rule_b4d17d614b45_41 (d : Nat) (h : check_b4d17d614b45_41 d) (later : Nat) (le : d ≤ later) :
    check_b4d17d614b45_41 later := reached_later h le
example : ¬ check_b4d17d614b45_41 20181231 ∧ check_b4d17d614b45_41 20190101 := by
  unfold check_b4d17d614b45_41 reached
  decide

end LocalLaw.Supplement
