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

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第二十六条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae0edef0af31_26 := reached 20170301
theorem rule_ae0edef0af31_26 (d : Nat) (h : check_ae0edef0af31_26 d) (later : Nat) (le : d ≤ later) :
    check_ae0edef0af31_26 later := reached_later h le
example : ¬ check_ae0edef0af31_26 20170228 ∧ check_ae0edef0af31_26 20170301 := by
  unfold check_ae0edef0af31_26 reached
  decide

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十七条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e46247ea50f9_27 := reached 20210501
theorem rule_e46247ea50f9_27 (d : Nat) (h : check_e46247ea50f9_27 d) (later : Nat) (le : d ≤ later) :
    check_e46247ea50f9_27 later := reached_later h le
example : ¬ check_e46247ea50f9_27 20210430 ∧ check_e46247ea50f9_27 20210501 := by
  unfold check_e46247ea50f9_27 reached
  decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第二十九条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_824367abfa9d_29 := reached 20200701
theorem rule_824367abfa9d_29 (d : Nat) (h : check_824367abfa9d_29 d) (later : Nat) (le : d ≤ later) :
    check_824367abfa9d_29 later := reached_later h le
example : ¬ check_824367abfa9d_29 20200630 ∧ check_824367abfa9d_29 20200701 := by
  unfold check_824367abfa9d_29 reached
  decide

end LocalLaw.Supplement
