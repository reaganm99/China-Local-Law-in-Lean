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

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第八十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ecba978946f_82 (published day : Nat) := reached published day
theorem rule_3ecba978946f_82 (published d later : Nat) (h : check_3ecba978946f_82 published d) (le : d ≤ later) :
    check_3ecba978946f_82 published later := reached_later h le
example : ¬ check_3ecba978946f_82 20240229 20240228 := by
  unfold check_3ecba978946f_82 reached
  decide
example : check_3ecba978946f_82 20240229 20240229 ∧ check_3ecba978946f_82 20240229 20240301 := by
  unfold check_3ecba978946f_82 reached
  decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第四十七条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9aef9bf942a0_47 := reached 20260501
theorem rule_9aef9bf942a0_47 (d : Nat) (h : check_9aef9bf942a0_47 d) (later : Nat) (le : d ≤ later) :
    check_9aef9bf942a0_47 later := reached_later h le
example : ¬ check_9aef9bf942a0_47 20260430 ∧ check_9aef9bf942a0_47 20260501 := by
  unfold check_9aef9bf942a0_47 reached
  decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第五十五条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd8b0bce80e4_55 := reached 20230301
theorem rule_cd8b0bce80e4_55 (d : Nat) (h : check_cd8b0bce80e4_55 d) (later : Nat) (le : d ≤ later) :
    check_cd8b0bce80e4_55 later := reached_later h le
example : ¬ check_cd8b0bce80e4_55 20230228 ∧ check_cd8b0bce80e4_55 20230301 := by
  unfold check_cd8b0bce80e4_55 reached
  decide

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第五十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d7e0c0b3893_56 (published day : Nat) := reached published day
theorem rule_5d7e0c0b3893_56 (published d later : Nat) (h : check_5d7e0c0b3893_56 published d) (le : d ≤ later) :
    check_5d7e0c0b3893_56 published later := reached_later h le
example : ¬ check_5d7e0c0b3893_56 20240229 20240228 := by
  unfold check_5d7e0c0b3893_56 reached
  decide
example : check_5d7e0c0b3893_56 20240229 20240229 ∧ check_5d7e0c0b3893_56 20240229 20240301 := by
  unfold check_5d7e0c0b3893_56 reached
  decide

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第三十条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb192b0190a6_30 := reached 20200501
theorem rule_cb192b0190a6_30 (d : Nat) (h : check_cb192b0190a6_30 d) (later : Nat) (le : d ≤ later) :
    check_cb192b0190a6_30 later := reached_later h le
example : ¬ check_cb192b0190a6_30 20200430 ∧ check_cb192b0190a6_30 20200501 := by
  unfold check_cb192b0190a6_30 reached
  decide

end LocalLaw.Supplement
