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

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第五十四条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47cf90c40795_54 := reached 20240501
theorem rule_47cf90c40795_54 (d : Nat) (h : check_47cf90c40795_54 d) (later : Nat) (le : d ≤ later) :
    check_47cf90c40795_54 later := reached_later h le
example : ¬ check_47cf90c40795_54 20240430 ∧ check_47cf90c40795_54 20240501 := by
  unfold check_47cf90c40795_54 reached
  decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第五十六条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c84fe52b9f0_56 := reached 20220901
theorem rule_9c84fe52b9f0_56 (d : Nat) (h : check_9c84fe52b9f0_56 d) (later : Nat) (le : d ≤ later) :
    check_9c84fe52b9f0_56 later := reached_later h le
example : ¬ check_9c84fe52b9f0_56 20220831 ∧ check_9c84fe52b9f0_56 20220901 := by
  unfold check_9c84fe52b9f0_56 reached
  decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fc54c951ed8_43 := reached 20190101
theorem rule_8fc54c951ed8_43 (d : Nat) (h : check_8fc54c951ed8_43 d) (later : Nat) (le : d ≤ later) :
    check_8fc54c951ed8_43 later := reached_later h le
example : ¬ check_8fc54c951ed8_43 20181231 ∧ check_8fc54c951ed8_43 20190101 := by
  unfold check_8fc54c951ed8_43 reached
  decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第五十八条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69e1f0ff1adc_58 := reached 20190701
theorem rule_69e1f0ff1adc_58 (d : Nat) (h : check_69e1f0ff1adc_58 d) (later : Nat) (le : d ≤ later) :
    check_69e1f0ff1adc_58 later := reached_later h le
example : ¬ check_69e1f0ff1adc_58 20190630 ∧ check_69e1f0ff1adc_58 20190701 := by
  unfold check_69e1f0ff1adc_58 reached
  decide

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第三十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72fe52c6eb0c_32 := reached 20210101
theorem rule_72fe52c6eb0c_32 (d : Nat) (h : check_72fe52c6eb0c_32 d) (later : Nat) (le : d ≤ later) :
    check_72fe52c6eb0c_32 later := reached_later h le
example : ¬ check_72fe52c6eb0c_32 20201231 ∧ check_72fe52c6eb0c_32 20210101 := by
  unfold check_72fe52c6eb0c_32 reached
  decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第三十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7491f1d1ecf_30 := reached 20170101
theorem rule_b7491f1d1ecf_30 (d : Nat) (h : check_b7491f1d1ecf_30 d) (later : Nat) (le : d ≤ later) :
    check_b7491f1d1ecf_30 later := reached_later h le
example : ¬ check_b7491f1d1ecf_30 20161231 ∧ check_b7491f1d1ecf_30 20170101 := by
  unfold check_b7491f1d1ecf_30 reached
  decide

end LocalLaw.Supplement
