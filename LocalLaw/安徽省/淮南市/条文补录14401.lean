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

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第三十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c355f97f29f_34 := reached 20210501
theorem rule_6c355f97f29f_34 (d : Nat) (h : check_6c355f97f29f_34 d) (later : Nat) (le : d ≤ later) :
    check_6c355f97f29f_34 later := reached_later h le
example : ¬ check_6c355f97f29f_34 20210430 ∧ check_6c355f97f29f_34 20210501 := by
  unfold check_6c355f97f29f_34 reached
  decide

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第三十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7d4b1485ddf_30 := reached 20210301
theorem rule_f7d4b1485ddf_30 (d : Nat) (h : check_f7d4b1485ddf_30 d) (later : Nat) (le : d ≤ later) :
    check_f7d4b1485ddf_30 later := reached_later h le
example : ¬ check_f7d4b1485ddf_30 20210228 ∧ check_f7d4b1485ddf_30 20210301 := by
  unfold check_f7d4b1485ddf_30 reached
  decide

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十七条（节选）　本规定自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27fbc8545fb0_27 := reached 20220301
theorem rule_27fbc8545fb0_27 (d : Nat) (h : check_27fbc8545fb0_27 d) (later : Nat) (le : d ≤ later) :
    check_27fbc8545fb0_27 later := reached_later h le
example : ¬ check_27fbc8545fb0_27 20220228 ∧ check_27fbc8545fb0_27 20220301 := by
  unfold check_27fbc8545fb0_27 reached
  decide

end LocalLaw.Supplement
