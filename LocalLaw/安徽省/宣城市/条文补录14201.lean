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

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第三十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9ff96859dd0_38 := reached 20210501
theorem rule_e9ff96859dd0_38 (d : Nat) (h : check_e9ff96859dd0_38 d) (later : Nat) (le : d ≤ later) :
    check_e9ff96859dd0_38 later := reached_later h le
example : ¬ check_e9ff96859dd0_38 20210430 ∧ check_e9ff96859dd0_38 20210501 := by
  unfold check_e9ff96859dd0_38 reached
  decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第三十九条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44669932dc69_39 := reached 20161001
theorem rule_44669932dc69_39 (d : Nat) (h : check_44669932dc69_39 d) (later : Nat) (le : d ≤ later) :
    check_44669932dc69_39 later := reached_later h le
example : ¬ check_44669932dc69_39 20160930 ∧ check_44669932dc69_39 20161001 := by
  unfold check_44669932dc69_39 reached
  decide

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第四十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee2f43aacf4d_46 := reached 20190101
theorem rule_ee2f43aacf4d_46 (d : Nat) (h : check_ee2f43aacf4d_46 d) (later : Nat) (le : d ≤ later) :
    check_ee2f43aacf4d_46 later := reached_later h le
example : ¬ check_ee2f43aacf4d_46 20181231 ∧ check_ee2f43aacf4d_46 20190101 := by
  unfold check_ee2f43aacf4d_46 reached
  decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第四十五条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_408092141103_45 := reached 20181001
theorem rule_408092141103_45 (d : Nat) (h : check_408092141103_45 d) (later : Nat) (le : d ≤ later) :
    check_408092141103_45 later := reached_later h le
example : ¬ check_408092141103_45 20180930 ∧ check_408092141103_45 20181001 := by
  unfold check_408092141103_45 reached
  decide

end LocalLaw.Supplement
