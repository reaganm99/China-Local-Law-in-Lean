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

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十七条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42f4603e0bfc_57 := reached 20010701
theorem rule_42f4603e0bfc_57 (d : Nat) (h : check_42f4603e0bfc_57 d) (later : Nat) (le : d ≤ later) :
    check_42f4603e0bfc_57 later := reached_later h le
example : ¬ check_42f4603e0bfc_57 20010630 ∧ check_42f4603e0bfc_57 20010701 := by
  unfold check_42f4603e0bfc_57 reached
  decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第三十三条（节选）　本办法自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7f397a13336_33 := reached 20200801
theorem rule_e7f397a13336_33 (d : Nat) (h : check_e7f397a13336_33 d) (later : Nat) (le : d ≤ later) :
    check_e7f397a13336_33 later := reached_later h le
example : ¬ check_e7f397a13336_33 20200731 ∧ check_e7f397a13336_33 20200801 := by
  unfold check_e7f397a13336_33 reached
  decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第三十条（节选）　本条例自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a76c6a7c110_30 := reached 20120801
theorem rule_3a76c6a7c110_30 (d : Nat) (h : check_3a76c6a7c110_30 d) (later : Nat) (le : d ≤ later) :
    check_3a76c6a7c110_30 later := reached_later h le
example : ¬ check_3a76c6a7c110_30 20120731 ∧ check_3a76c6a7c110_30 20120801 := by
  unfold check_3a76c6a7c110_30 reached
  decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第五十二条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ac0902661c9_52 := reached 20130101
theorem rule_6ac0902661c9_52 (d : Nat) (h : check_6ac0902661c9_52 d) (later : Nat) (le : d ≤ later) :
    check_6ac0902661c9_52 later := reached_later h le
example : ¬ check_6ac0902661c9_52 20121231 ∧ check_6ac0902661c9_52 20130101 := by
  unfold check_6ac0902661c9_52 reached
  decide

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第三十一条（节选）　本规定自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e65e8c1b75f_31 := reached 20080301
theorem rule_8e65e8c1b75f_31 (d : Nat) (h : check_8e65e8c1b75f_31 d) (later : Nat) (le : d ≤ later) :
    check_8e65e8c1b75f_31 later := reached_later h le
example : ¬ check_8e65e8c1b75f_31 20080229 ∧ check_8e65e8c1b75f_31 20080301 := by
  unfold check_8e65e8c1b75f_31 reached
  decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86af813c2d78_17 (published day : Nat) := reached published day
theorem rule_86af813c2d78_17 (published d later : Nat) (h : check_86af813c2d78_17 published d) (le : d ≤ later) :
    check_86af813c2d78_17 published later := reached_later h le
example : ¬ check_86af813c2d78_17 20240229 20240228 := by
  unfold check_86af813c2d78_17 reached
  decide
example : check_86af813c2d78_17 20240229 20240229 ∧ check_86af813c2d78_17 20240229 20240301 := by
  unfold check_86af813c2d78_17 reached
  decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87004d71769d_49 (published day : Nat) := reached published day
theorem rule_87004d71769d_49 (published d later : Nat) (h : check_87004d71769d_49 published d) (le : d ≤ later) :
    check_87004d71769d_49 published later := reached_later h le
example : ¬ check_87004d71769d_49 20240229 20240228 := by
  unfold check_87004d71769d_49 reached
  decide
example : check_87004d71769d_49 20240229 20240229 ∧ check_87004d71769d_49 20240229 20240301 := by
  unfold check_87004d71769d_49 reached
  decide

end LocalLaw.Supplement
