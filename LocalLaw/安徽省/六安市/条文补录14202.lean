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

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第三十一条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48e94eece620_31 := reached 20231001
theorem rule_48e94eece620_31 (d : Nat) (h : check_48e94eece620_31 d) (later : Nat) (le : d ≤ later) :
    check_48e94eece620_31 later := reached_later h le
example : ¬ check_48e94eece620_31 20230930 ∧ check_48e94eece620_31 20231001 := by
  unfold check_48e94eece620_31 reached
  decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第三十六条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eca105f5abf1_36 := reached 20220301
theorem rule_eca105f5abf1_36 (d : Nat) (h : check_eca105f5abf1_36 d) (later : Nat) (le : d ≤ later) :
    check_eca105f5abf1_36 later := reached_later h le
example : ¬ check_eca105f5abf1_36 20220228 ∧ check_eca105f5abf1_36 20220301 := by
  unfold check_eca105f5abf1_36 reached
  decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第三十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd412df72c76_37 := reached 20210101
theorem rule_dd412df72c76_37 (d : Nat) (h : check_dd412df72c76_37 d) (later : Nat) (le : d ≤ later) :
    check_dd412df72c76_37 later := reached_later h le
example : ¬ check_dd412df72c76_37 20201231 ∧ check_dd412df72c76_37 20210101 := by
  unfold check_dd412df72c76_37 reached
  decide

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第三十条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5a665315370_30 := reached 20250301
theorem rule_f5a665315370_30 (d : Nat) (h : check_f5a665315370_30 d) (later : Nat) (le : d ≤ later) :
    check_f5a665315370_30 later := reached_later h le
example : ¬ check_f5a665315370_30 20250228 ∧ check_f5a665315370_30 20250301 := by
  unfold check_f5a665315370_30 reached
  decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第五十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f884e4c798b8_54 := reached 20200101
theorem rule_f884e4c798b8_54 (d : Nat) (h : check_f884e4c798b8_54 d) (later : Nat) (le : d ≤ later) :
    check_f884e4c798b8_54 later := reached_later h le
example : ¬ check_f884e4c798b8_54 20191231 ∧ check_f884e4c798b8_54 20200101 := by
  unfold check_f884e4c798b8_54 reached
  decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第三十四条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11cf1ac2f1c6_34 := reached 20230101
theorem rule_11cf1ac2f1c6_34 (d : Nat) (h : check_11cf1ac2f1c6_34 d) (later : Nat) (le : d ≤ later) :
    check_11cf1ac2f1c6_34 later := reached_later h le
example : ¬ check_11cf1ac2f1c6_34 20221231 ∧ check_11cf1ac2f1c6_34 20230101 := by
  unfold check_11cf1ac2f1c6_34 reached
  decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第三十一条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6db625576631_31 := reached 20180101
theorem rule_6db625576631_31 (d : Nat) (h : check_6db625576631_31 d) (later : Nat) (le : d ≤ later) :
    check_6db625576631_31 later := reached_later h le
example : ¬ check_6db625576631_31 20171231 ∧ check_6db625576631_31 20180101 := by
  unfold check_6db625576631_31 reached
  decide

end LocalLaw.Supplement
