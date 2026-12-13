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

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第七十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eda75d09a9c1_79 (published day : Nat) := reached published day
theorem rule_eda75d09a9c1_79 (published d later : Nat) (h : check_eda75d09a9c1_79 published d) (le : d ≤ later) :
    check_eda75d09a9c1_79 published later := reached_later h le
example : ¬ check_eda75d09a9c1_79 20240229 20240228 := by
  unfold check_eda75d09a9c1_79 reached
  decide
example : check_eda75d09a9c1_79 20240229 20240229 ∧ check_eda75d09a9c1_79 20240229 20240301 := by
  unfold check_eda75d09a9c1_79 reached
  decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第七十九条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acb4bdf41d93_79 := reached 20171001
theorem rule_acb4bdf41d93_79 (d : Nat) (h : check_acb4bdf41d93_79 d) (later : Nat) (le : d ≤ later) :
    check_acb4bdf41d93_79 later := reached_later h le
example : ¬ check_acb4bdf41d93_79 20170930 ∧ check_acb4bdf41d93_79 20171001 := by
  unfold check_acb4bdf41d93_79 reached
  decide

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第五十三条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9baf11b4df71_53 := reached 20210801
theorem rule_9baf11b4df71_53 (d : Nat) (h : check_9baf11b4df71_53 d) (later : Nat) (le : d ≤ later) :
    check_9baf11b4df71_53 later := reached_later h le
example : ¬ check_9baf11b4df71_53 20210731 ∧ check_9baf11b4df71_53 20210801 := by
  unfold check_9baf11b4df71_53 reached
  decide

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第四十二条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58458c5574c3_42 := reached 20201101
theorem rule_58458c5574c3_42 (d : Nat) (h : check_58458c5574c3_42 d) (later : Nat) (le : d ≤ later) :
    check_58458c5574c3_42 later := reached_later h le
example : ¬ check_58458c5574c3_42 20201031 ∧ check_58458c5574c3_42 20201101 := by
  unfold check_58458c5574c3_42 reached
  decide

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四十八条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba56def81081_48 := reached 20230601
theorem rule_ba56def81081_48 (d : Nat) (h : check_ba56def81081_48 d) (later : Nat) (le : d ≤ later) :
    check_ba56def81081_48 later := reached_later h le
example : ¬ check_ba56def81081_48 20230531 ∧ check_ba56def81081_48 20230601 := by
  unfold check_ba56def81081_48 reached
  decide

end LocalLaw.Supplement
