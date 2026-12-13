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

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第三十三条（节选）　本规则自2025年7月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ae63ddb6c9a_33 := reached 20250701
theorem rule_2ae63ddb6c9a_33 (d : Nat) (h : check_2ae63ddb6c9a_33 d) (later : Nat) (le : d ≤ later) :
    check_2ae63ddb6c9a_33 later := reached_later h le
example : ¬ check_2ae63ddb6c9a_33 20250630 ∧ check_2ae63ddb6c9a_33 20250701 := by
  unfold check_2ae63ddb6c9a_33 reached
  decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第六十一条（节选）　本条例自2018年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9818ce7a0287_61 := reached 20180101
theorem rule_9818ce7a0287_61 (d : Nat) (h : check_9818ce7a0287_61 d) (later : Nat) (le : d ≤ later) :
    check_9818ce7a0287_61 later := reached_later h le
example : ¬ check_9818ce7a0287_61 20171231 ∧ check_9818ce7a0287_61 20180101 := by
  unfold check_9818ce7a0287_61 reached
  decide

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十九条（节选）　本条例自2000年8月15日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a0d08999792_19 := reached 20000815
theorem rule_6a0d08999792_19 (d : Nat) (h : check_6a0d08999792_19 d) (later : Nat) (le : d ≤ later) :
    check_6a0d08999792_19 later := reached_later h le
example : ¬ check_6a0d08999792_19 20000814 ∧ check_6a0d08999792_19 20000815 := by
  unfold check_6a0d08999792_19 reached
  decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第四十七条（节选）　本条例自2014年10月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68013b865e6c_47 := reached 20141001
theorem rule_68013b865e6c_47 (d : Nat) (h : check_68013b865e6c_47 d) (later : Nat) (le : d ≤ later) :
    check_68013b865e6c_47 later := reached_later h le
example : ¬ check_68013b865e6c_47 20140930 ∧ check_68013b865e6c_47 20141001 := by
  unfold check_68013b865e6c_47 reached
  decide

end LocalLaw.Supplement
