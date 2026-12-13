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

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第三十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f3fb5581378_33 := reached 20220501
theorem rule_4f3fb5581378_33 (d : Nat) (h : check_4f3fb5581378_33 d) (later : Nat) (le : d ≤ later) :
    check_4f3fb5581378_33 later := reached_later h le
example : ¬ check_4f3fb5581378_33 20220430 ∧ check_4f3fb5581378_33 20220501 := by
  unfold check_4f3fb5581378_33 reached
  decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第四十一条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_399ec06182be_41 := reached 20161001
theorem rule_399ec06182be_41 (d : Nat) (h : check_399ec06182be_41 d) (later : Nat) (le : d ≤ later) :
    check_399ec06182be_41 later := reached_later h le
example : ¬ check_399ec06182be_41 20160930 ∧ check_399ec06182be_41 20161001 := by
  unfold check_399ec06182be_41 reached
  decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第五十条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20b1da958355_50 := reached 20201201
theorem rule_20b1da958355_50 (d : Nat) (h : check_20b1da958355_50 d) (later : Nat) (le : d ≤ later) :
    check_20b1da958355_50 later := reached_later h le
example : ¬ check_20b1da958355_50 20201130 ∧ check_20b1da958355_50 20201201 := by
  unfold check_20b1da958355_50 reached
  decide

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第四十三条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a05c95beddff_43 := reached 20210301
theorem rule_a05c95beddff_43 (d : Nat) (h : check_a05c95beddff_43 d) (later : Nat) (le : d ≤ later) :
    check_a05c95beddff_43 later := reached_later h le
example : ¬ check_a05c95beddff_43 20210228 ∧ check_a05c95beddff_43 20210301 := by
  unfold check_a05c95beddff_43 reached
  decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第四十三条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e9bab3be2d2_43 := reached 20190301
theorem rule_3e9bab3be2d2_43 (d : Nat) (h : check_3e9bab3be2d2_43 d) (later : Nat) (le : d ≤ later) :
    check_3e9bab3be2d2_43 later := reached_later h le
example : ¬ check_3e9bab3be2d2_43 20190228 ∧ check_3e9bab3be2d2_43 20190301 := by
  unfold check_3e9bab3be2d2_43 reached
  decide

end LocalLaw.Supplement
