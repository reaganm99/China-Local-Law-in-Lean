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

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第四十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12861f829f4b_43 := reached 20200301
theorem rule_12861f829f4b_43 (d : Nat) (h : check_12861f829f4b_43 d) (later : Nat) (le : d ≤ later) :
    check_12861f829f4b_43 later := reached_later h le
example : ¬ check_12861f829f4b_43 20200229 ∧ check_12861f829f4b_43 20200301 := by
  unfold check_12861f829f4b_43 reached
  decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第五十一条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9967c2792ecc_51 := reached 20191201
theorem rule_9967c2792ecc_51 (d : Nat) (h : check_9967c2792ecc_51 d) (later : Nat) (le : d ≤ later) :
    check_9967c2792ecc_51 later := reached_later h le
example : ¬ check_9967c2792ecc_51 20191130 ∧ check_9967c2792ecc_51 20191201 := by
  unfold check_9967c2792ecc_51 reached
  decide

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第二十二条（节选）　本规定自2021年5月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9eefe054f758_22 := reached 20210510
theorem rule_9eefe054f758_22 (d : Nat) (h : check_9eefe054f758_22 d) (later : Nat) (le : d ≤ later) :
    check_9eefe054f758_22 later := reached_later h le
example : ¬ check_9eefe054f758_22 20210509 ∧ check_9eefe054f758_22 20210510 := by
  unfold check_9eefe054f758_22 reached
  decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第六十五条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56d1cfab6dd6_65 := reached 20210301
theorem rule_56d1cfab6dd6_65 (d : Nat) (h : check_56d1cfab6dd6_65 d) (later : Nat) (le : d ≤ later) :
    check_56d1cfab6dd6_65 later := reached_later h le
example : ¬ check_56d1cfab6dd6_65 20210228 ∧ check_56d1cfab6dd6_65 20210301 := by
  unfold check_56d1cfab6dd6_65 reached
  decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第五十三条（节选）　本条例自2021年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c866d3e024b_53 := reached 20210322
theorem rule_3c866d3e024b_53 (d : Nat) (h : check_3c866d3e024b_53 d) (later : Nat) (le : d ≤ later) :
    check_3c866d3e024b_53 later := reached_later h le
example : ¬ check_3c866d3e024b_53 20210321 ∧ check_3c866d3e024b_53 20210322 := by
  unfold check_3c866d3e024b_53 reached
  decide

end LocalLaw.Supplement
