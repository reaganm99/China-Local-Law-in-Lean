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

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第八十五条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15853e7aa7af_85 := reached 20160701
theorem rule_15853e7aa7af_85 (d : Nat) (h : check_15853e7aa7af_85 d) (later : Nat) (le : d ≤ later) :
    check_15853e7aa7af_85 later := reached_later h le
example : ¬ check_15853e7aa7af_85 20160630 ∧ check_15853e7aa7af_85 20160701 := by
  unfold check_15853e7aa7af_85 reached
  decide

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第五十九条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5727a6fbf98_59 := reached 20211001
theorem rule_a5727a6fbf98_59 (d : Nat) (h : check_a5727a6fbf98_59 d) (later : Nat) (le : d ≤ later) :
    check_a5727a6fbf98_59 later := reached_later h le
example : ¬ check_a5727a6fbf98_59 20210930 ∧ check_a5727a6fbf98_59 20211001 := by
  unfold check_a5727a6fbf98_59 reached
  decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第三十五条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ea226a6781a_35 := reached 20070701
theorem rule_2ea226a6781a_35 (d : Nat) (h : check_2ea226a6781a_35 d) (later : Nat) (le : d ≤ later) :
    check_2ea226a6781a_35 later := reached_later h le
example : ¬ check_2ea226a6781a_35 20070630 ∧ check_2ea226a6781a_35 20070701 := by
  unfold check_2ea226a6781a_35 reached
  decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第六十六条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a527fc6e3f4_66 := reached 20170301
theorem rule_9a527fc6e3f4_66 (d : Nat) (h : check_9a527fc6e3f4_66 d) (later : Nat) (le : d ≤ later) :
    check_9a527fc6e3f4_66 later := reached_later h le
example : ¬ check_9a527fc6e3f4_66 20170228 ∧ check_9a527fc6e3f4_66 20170301 := by
  unfold check_9a527fc6e3f4_66 reached
  decide

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第二十六条（节选）　本规定自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6857baa7519_26 := reached 20260101
theorem rule_d6857baa7519_26 (d : Nat) (h : check_d6857baa7519_26 d) (later : Nat) (le : d ≤ later) :
    check_d6857baa7519_26 later := reached_later h le
example : ¬ check_d6857baa7519_26 20251231 ∧ check_d6857baa7519_26 20260101 := by
  unfold check_d6857baa7519_26 reached
  decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2a7e3873933_33 (published day : Nat) := reached published day
theorem rule_e2a7e3873933_33 (published d later : Nat) (h : check_e2a7e3873933_33 published d) (le : d ≤ later) :
    check_e2a7e3873933_33 published later := reached_later h le
example : ¬ check_e2a7e3873933_33 20240229 20240228 := by
  unfold check_e2a7e3873933_33 reached
  decide
example : check_e2a7e3873933_33 20240229 20240229 ∧ check_e2a7e3873933_33 20240229 20240301 := by
  unfold check_e2a7e3873933_33 reached
  decide

end LocalLaw.Supplement
