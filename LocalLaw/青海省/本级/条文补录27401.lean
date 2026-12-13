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

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第十八条（节选）　本守则自2003年７月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d11d357d96b4_18 := reached 20030701
theorem rule_d11d357d96b4_18 (d : Nat) (h : check_d11d357d96b4_18 d) (later : Nat) (le : d ≤ later) :
    check_d11d357d96b4_18 later := reached_later h le
example : ¬ check_d11d357d96b4_18 20030630 ∧ check_d11d357d96b4_18 20030701 := by
  unfold check_d11d357d96b4_18 reached
  decide

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第七十条（节选）　本条例自2022年5月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d11045ed66cf_70 := reached 20220501
theorem rule_d11045ed66cf_70 (d : Nat) (h : check_d11045ed66cf_70 d) (later : Nat) (le : d ≤ later) :
    check_d11045ed66cf_70 later := reached_later h le
example : ¬ check_d11045ed66cf_70 20220430 ∧ check_d11045ed66cf_70 20220501 := by
  unfold check_d11045ed66cf_70 reached
  decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第三十八条（节选）　本条例自2021年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c10d2f0eeb1_38 := reached 20210101
theorem rule_0c10d2f0eeb1_38 (d : Nat) (h : check_0c10d2f0eeb1_38 d) (later : Nat) (le : d ≤ later) :
    check_0c10d2f0eeb1_38 later := reached_later h le
example : ¬ check_0c10d2f0eeb1_38 20201231 ∧ check_0c10d2f0eeb1_38 20210101 := by
  unfold check_0c10d2f0eeb1_38 reached
  decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第六十三条（节选）　本条例自２０００年１月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06a1ef19c08b_63 := reached 20000101
theorem rule_06a1ef19c08b_63 (d : Nat) (h : check_06a1ef19c08b_63 d) (later : Nat) (le : d ≤ later) :
    check_06a1ef19c08b_63 later := reached_later h le
example : ¬ check_06a1ef19c08b_63 19991231 ∧ check_06a1ef19c08b_63 20000101 := by
  unfold check_06a1ef19c08b_63 reached
  decide

end LocalLaw.Supplement
