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

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第四十条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4442d830991b_40 := reached 20210501
theorem rule_4442d830991b_40 (d : Nat) (h : check_4442d830991b_40 d) (later : Nat) (le : d ≤ later) :
    check_4442d830991b_40 later := reached_later h le
example : ¬ check_4442d830991b_40 20210430 ∧ check_4442d830991b_40 20210501 := by
  unfold check_4442d830991b_40 reached
  decide

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第三十条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1904fff16654_30 := reached 20200301
theorem rule_1904fff16654_30 (d : Nat) (h : check_1904fff16654_30 d) (later : Nat) (le : d ≤ later) :
    check_1904fff16654_30 later := reached_later h le
example : ¬ check_1904fff16654_30 20200229 ∧ check_1904fff16654_30 20200301 := by
  unfold check_1904fff16654_30 reached
  decide

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十九条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa450d498e0e_29 := reached 20201201
theorem rule_aa450d498e0e_29 (d : Nat) (h : check_aa450d498e0e_29 d) (later : Nat) (le : d ≤ later) :
    check_aa450d498e0e_29 later := reached_later h le
example : ¬ check_aa450d498e0e_29 20201130 ∧ check_aa450d498e0e_29 20201201 := by
  unfold check_aa450d498e0e_29 reached
  decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第三十六条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad0bf28ba75d_36 := reached 20220501
theorem rule_ad0bf28ba75d_36 (d : Nat) (h : check_ad0bf28ba75d_36 d) (later : Nat) (le : d ≤ later) :
    check_ad0bf28ba75d_36 later := reached_later h le
example : ¬ check_ad0bf28ba75d_36 20220430 ∧ check_ad0bf28ba75d_36 20220501 := by
  unfold check_ad0bf28ba75d_36 reached
  decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第三十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ff06faa899d_35 := reached 20190301
theorem rule_6ff06faa899d_35 (d : Nat) (h : check_6ff06faa899d_35 d) (later : Nat) (le : d ≤ later) :
    check_6ff06faa899d_35 later := reached_later h le
example : ¬ check_6ff06faa899d_35 20190228 ∧ check_6ff06faa899d_35 20190301 := by
  unfold check_6ff06faa899d_35 reached
  decide

end LocalLaw.Supplement
