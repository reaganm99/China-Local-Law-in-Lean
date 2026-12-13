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

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第六十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d01e7fd8e81_62 (published day : Nat) := reached published day
theorem rule_0d01e7fd8e81_62 (published d later : Nat) (h : check_0d01e7fd8e81_62 published d) (le : d ≤ later) :
    check_0d01e7fd8e81_62 published later := reached_later h le
example : ¬ check_0d01e7fd8e81_62 20240229 20240228 := by
  unfold check_0d01e7fd8e81_62 reached
  decide
example : check_0d01e7fd8e81_62 20240229 20240229 ∧ check_0d01e7fd8e81_62 20240229 20240301 := by
  unfold check_0d01e7fd8e81_62 reached
  decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第五十一条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff61b9dc1ac9_51 := reached 20180501
theorem rule_ff61b9dc1ac9_51 (d : Nat) (h : check_ff61b9dc1ac9_51 d) (later : Nat) (le : d ≤ later) :
    check_ff61b9dc1ac9_51 later := reached_later h le
example : ¬ check_ff61b9dc1ac9_51 20180430 ∧ check_ff61b9dc1ac9_51 20180501 := by
  unfold check_ff61b9dc1ac9_51 reached
  decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4142b0dcd456_68 := reached 20170101
theorem rule_4142b0dcd456_68 (d : Nat) (h : check_4142b0dcd456_68 d) (later : Nat) (le : d ≤ later) :
    check_4142b0dcd456_68 later := reached_later h le
example : ¬ check_4142b0dcd456_68 20161231 ∧ check_4142b0dcd456_68 20170101 := by
  unfold check_4142b0dcd456_68 reached
  decide

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第三十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66b0fbec1776_30 := reached 20170101
theorem rule_66b0fbec1776_30 (d : Nat) (h : check_66b0fbec1776_30 d) (later : Nat) (le : d ≤ later) :
    check_66b0fbec1776_30 later := reached_later h le
example : ¬ check_66b0fbec1776_30 20161231 ∧ check_66b0fbec1776_30 20170101 := by
  unfold check_66b0fbec1776_30 reached
  decide

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文节选
第十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f02bc510ed2c_10 (published day : Nat) := reached published day
theorem rule_f02bc510ed2c_10 (published d later : Nat) (h : check_f02bc510ed2c_10 published d) (le : d ≤ later) :
    check_f02bc510ed2c_10 published later := reached_later h le
example : ¬ check_f02bc510ed2c_10 20240229 20240228 := by
  unfold check_f02bc510ed2c_10 reached
  decide
example : check_f02bc510ed2c_10 20240229 20240229 ∧ check_f02bc510ed2c_10 20240229 20240301 := by
  unfold check_f02bc510ed2c_10 reached
  decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第七十一条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_037a28b8c8f0_71 := reached 20210301
theorem rule_037a28b8c8f0_71 (d : Nat) (h : check_037a28b8c8f0_71 d) (later : Nat) (le : d ≤ later) :
    check_037a28b8c8f0_71 later := reached_later h le
example : ¬ check_037a28b8c8f0_71 20210228 ∧ check_037a28b8c8f0_71 20210301 := by
  unfold check_037a28b8c8f0_71 reached
  decide

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第四十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4bb4907277a_41 := reached 20170101
theorem rule_e4bb4907277a_41 (d : Nat) (h : check_e4bb4907277a_41 d) (later : Nat) (le : d ≤ later) :
    check_e4bb4907277a_41 later := reached_later h le
example : ¬ check_e4bb4907277a_41 20161231 ∧ check_e4bb4907277a_41 20170101 := by
  unfold check_e4bb4907277a_41 reached
  decide

end LocalLaw.Supplement
