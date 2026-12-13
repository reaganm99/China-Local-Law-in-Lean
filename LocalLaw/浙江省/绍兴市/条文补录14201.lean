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

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第二十五条（节选）　本规定自2019年3月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2245953167f_25 := reached 20190301
theorem rule_f2245953167f_25 (d : Nat) (h : check_f2245953167f_25 d) (later : Nat) (le : d ≤ later) :
    check_f2245953167f_25 later := reached_later h le
example : ¬ check_f2245953167f_25 20190228 ∧ check_f2245953167f_25 20190301 := by
  unfold check_f2245953167f_25 reached
  decide

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第四十八条（节选）　本条例自2019年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d94837381a7b_48 := reached 20190101
theorem rule_d94837381a7b_48 (d : Nat) (h : check_d94837381a7b_48 d) (later : Nat) (le : d ≤ later) :
    check_d94837381a7b_48 later := reached_later h le
example : ¬ check_d94837381a7b_48 20181231 ∧ check_d94837381a7b_48 20190101 := by
  unfold check_d94837381a7b_48 reached
  decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d643f0b43b8_57 (published day : Nat) := reached published day
theorem rule_1d643f0b43b8_57 (published d later : Nat) (h : check_1d643f0b43b8_57 published d) (le : d ≤ later) :
    check_1d643f0b43b8_57 published later := reached_later h le
example : ¬ check_1d643f0b43b8_57 20240229 20240228 := by
  unfold check_1d643f0b43b8_57 reached
  decide
example : check_1d643f0b43b8_57 20240229 20240229 ∧ check_1d643f0b43b8_57 20240229 20240301 := by
  unfold check_1d643f0b43b8_57 reached
  decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第三十九条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94a8a79196ed_39 := reached 20161101
theorem rule_94a8a79196ed_39 (d : Nat) (h : check_94a8a79196ed_39 d) (later : Nat) (le : d ≤ later) :
    check_94a8a79196ed_39 later := reached_later h le
example : ¬ check_94a8a79196ed_39 20161031 ∧ check_94a8a79196ed_39 20161101 := by
  unfold check_94a8a79196ed_39 reached
  decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第三十条（节选）　本条例自2020年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_635aa00eeb3c_30 := reached 20200101
theorem rule_635aa00eeb3c_30 (d : Nat) (h : check_635aa00eeb3c_30 d) (later : Nat) (le : d ≤ later) :
    check_635aa00eeb3c_30 later := reached_later h le
example : ¬ check_635aa00eeb3c_30 20191231 ∧ check_635aa00eeb3c_30 20200101 := by
  unfold check_635aa00eeb3c_30 reached
  decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第二十九条（节选）　本规定自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1d6f6b3aecc_29 := reached 20171201
theorem rule_a1d6f6b3aecc_29 (d : Nat) (h : check_a1d6f6b3aecc_29 d) (later : Nat) (le : d ≤ later) :
    check_a1d6f6b3aecc_29 later := reached_later h le
example : ¬ check_a1d6f6b3aecc_29 20171130 ∧ check_a1d6f6b3aecc_29 20171201 := by
  unfold check_a1d6f6b3aecc_29 reached
  decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第四十条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28af1bb4ab61_40 := reached 20161101
theorem rule_28af1bb4ab61_40 (d : Nat) (h : check_28af1bb4ab61_40 d) (later : Nat) (le : d ≤ later) :
    check_28af1bb4ab61_40 later := reached_later h le
example : ¬ check_28af1bb4ab61_40 20161031 ∧ check_28af1bb4ab61_40 20161101 := by
  unfold check_28af1bb4ab61_40 reached
  decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第五十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c234ef54cf3c_58 := reached 20210101
theorem rule_c234ef54cf3c_58 (d : Nat) (h : check_c234ef54cf3c_58 d) (later : Nat) (le : d ≤ later) :
    check_c234ef54cf3c_58 later := reached_later h le
example : ¬ check_c234ef54cf3c_58 20201231 ∧ check_c234ef54cf3c_58 20210101 := by
  unfold check_c234ef54cf3c_58 reached
  decide

end LocalLaw.Supplement
