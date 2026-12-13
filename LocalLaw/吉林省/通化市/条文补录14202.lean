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

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第四十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b4706e3e2e7_42 (published day : Nat) := reached published day
theorem rule_9b4706e3e2e7_42 (published d later : Nat) (h : check_9b4706e3e2e7_42 published d) (le : d ≤ later) :
    check_9b4706e3e2e7_42 published later := reached_later h le
example : ¬ check_9b4706e3e2e7_42 20240229 20240228 := by
  unfold check_9b4706e3e2e7_42 reached
  decide
example : check_9b4706e3e2e7_42 20240229 20240229 ∧ check_9b4706e3e2e7_42 20240229 20240301 := by
  unfold check_9b4706e3e2e7_42 reached
  decide

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第四十一条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f389d2a4726d_41 (published day : Nat) := reached published day
theorem rule_f389d2a4726d_41 (published d later : Nat) (h : check_f389d2a4726d_41 published d) (le : d ≤ later) :
    check_f389d2a4726d_41 published later := reached_later h le
example : ¬ check_f389d2a4726d_41 20240229 20240228 := by
  unfold check_f389d2a4726d_41 reached
  decide
example : check_f389d2a4726d_41 20240229 20240229 ∧ check_f389d2a4726d_41 20240229 20240301 := by
  unfold check_f389d2a4726d_41 reached
  decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第六十一条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cad2e06e1f75_61 (published day : Nat) := reached published day
theorem rule_cad2e06e1f75_61 (published d later : Nat) (h : check_cad2e06e1f75_61 published d) (le : d ≤ later) :
    check_cad2e06e1f75_61 published later := reached_later h le
example : ¬ check_cad2e06e1f75_61 20240229 20240228 := by
  unfold check_cad2e06e1f75_61 reached
  decide
example : check_cad2e06e1f75_61 20240229 20240229 ∧ check_cad2e06e1f75_61 20240229 20240301 := by
  unfold check_cad2e06e1f75_61 reached
  decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第四十条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1a1f976935f_40 := reached 20220601
theorem rule_d1a1f976935f_40 (d : Nat) (h : check_d1a1f976935f_40 d) (later : Nat) (le : d ≤ later) :
    check_d1a1f976935f_40 later := reached_later h le
example : ¬ check_d1a1f976935f_40 20220531 ∧ check_d1a1f976935f_40 20220601 := by
  unfold check_d1a1f976935f_40 reached
  decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第五十八条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b376b9c9558a_58 := reached 20210601
theorem rule_b376b9c9558a_58 (d : Nat) (h : check_b376b9c9558a_58 d) (later : Nat) (le : d ≤ later) :
    check_b376b9c9558a_58 later := reached_later h le
example : ¬ check_b376b9c9558a_58 20210531 ∧ check_b376b9c9558a_58 20210601 := by
  unfold check_b376b9c9558a_58 reached
  decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1eeca84e8c15_68 (published day : Nat) := reached published day
theorem rule_1eeca84e8c15_68 (published d later : Nat) (h : check_1eeca84e8c15_68 published d) (le : d ≤ later) :
    check_1eeca84e8c15_68 published later := reached_later h le
example : ¬ check_1eeca84e8c15_68 20240229 20240228 := by
  unfold check_1eeca84e8c15_68 reached
  decide
example : check_1eeca84e8c15_68 20240229 20240229 ∧ check_1eeca84e8c15_68 20240229 20240301 := by
  unfold check_1eeca84e8c15_68 reached
  decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第五十三条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6e1b55a61ba_53 := reached 20170301
theorem rule_b6e1b55a61ba_53 (d : Nat) (h : check_b6e1b55a61ba_53 d) (later : Nat) (le : d ≤ later) :
    check_b6e1b55a61ba_53 later := reached_later h le
example : ¬ check_b6e1b55a61ba_53 20170228 ∧ check_b6e1b55a61ba_53 20170301 := by
  unfold check_b6e1b55a61ba_53 reached
  decide

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0d975ff62b2_28 (published day : Nat) := reached published day
theorem rule_c0d975ff62b2_28 (published d later : Nat) (h : check_c0d975ff62b2_28 published d) (le : d ≤ later) :
    check_c0d975ff62b2_28 published later := reached_later h le
example : ¬ check_c0d975ff62b2_28 20240229 20240228 := by
  unfold check_c0d975ff62b2_28 reached
  decide
example : check_c0d975ff62b2_28 20240229 20240229 ∧ check_c0d975ff62b2_28 20240229 20240301 := by
  unfold check_c0d975ff62b2_28 reached
  decide

end LocalLaw.Supplement
