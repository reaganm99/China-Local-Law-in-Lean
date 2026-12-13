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

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七十八条（节选）　本条例自2017年4月7日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90be3d8a3bbb_78 := reached 20170407
theorem rule_90be3d8a3bbb_78 (d : Nat) (h : check_90be3d8a3bbb_78 d) (later : Nat) (le : d ≤ later) :
    check_90be3d8a3bbb_78 later := reached_later h le
example : ¬ check_90be3d8a3bbb_78 20170406 ∧ check_90be3d8a3bbb_78 20170407 := by
  unfold check_90be3d8a3bbb_78 reached
  decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第三十九条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef3f9f89286a_39 := reached 20220801
theorem rule_ef3f9f89286a_39 (d : Nat) (h : check_ef3f9f89286a_39 d) (later : Nat) (le : d ≤ later) :
    check_ef3f9f89286a_39 later := reached_later h le
example : ¬ check_ef3f9f89286a_39 20220731 ∧ check_ef3f9f89286a_39 20220801 := by
  unfold check_ef3f9f89286a_39 reached
  decide

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f0e6b209e7f_19 := reached 20210101
theorem rule_7f0e6b209e7f_19 (d : Nat) (h : check_7f0e6b209e7f_19 d) (later : Nat) (le : d ≤ later) :
    check_7f0e6b209e7f_19 later := reached_later h le
example : ¬ check_7f0e6b209e7f_19 20201231 ∧ check_7f0e6b209e7f_19 20210101 := by
  unfold check_7f0e6b209e7f_19 reached
  decide

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第三十五条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13543cb89a2a_35 := reached 20211001
theorem rule_13543cb89a2a_35 (d : Nat) (h : check_13543cb89a2a_35 d) (later : Nat) (le : d ≤ later) :
    check_13543cb89a2a_35 later := reached_later h le
example : ¬ check_13543cb89a2a_35 20210930 ∧ check_13543cb89a2a_35 20211001 := by
  unfold check_13543cb89a2a_35 reached
  decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第七十二条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e496df3e292_72 := reached 20200501
theorem rule_1e496df3e292_72 (d : Nat) (h : check_1e496df3e292_72 d) (later : Nat) (le : d ≤ later) :
    check_1e496df3e292_72 later := reached_later h le
example : ¬ check_1e496df3e292_72 20200430 ∧ check_1e496df3e292_72 20200501 := by
  unfold check_1e496df3e292_72 reached
  decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第三十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9bdb0fbea7b_35 := reached 20190101
theorem rule_f9bdb0fbea7b_35 (d : Nat) (h : check_f9bdb0fbea7b_35 d) (later : Nat) (le : d ≤ later) :
    check_f9bdb0fbea7b_35 later := reached_later h le
example : ¬ check_f9bdb0fbea7b_35 20181231 ∧ check_f9bdb0fbea7b_35 20190101 := by
  unfold check_f9bdb0fbea7b_35 reached
  decide

end LocalLaw.Supplement
