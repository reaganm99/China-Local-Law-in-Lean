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

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第四十条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf4c0f4f1741_40 := reached 20211101
theorem rule_cf4c0f4f1741_40 (d : Nat) (h : check_cf4c0f4f1741_40 d) (later : Nat) (le : d ≤ later) :
    check_cf4c0f4f1741_40 later := reached_later h le
example : ¬ check_cf4c0f4f1741_40 20211031 ∧ check_cf4c0f4f1741_40 20211101 := by
  unfold check_cf4c0f4f1741_40 reached
  decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第七十五条（节选）　本条例自2016年4月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91a94061c1d1_75 := reached 20160420
theorem rule_91a94061c1d1_75 (d : Nat) (h : check_91a94061c1d1_75 d) (later : Nat) (le : d ≤ later) :
    check_91a94061c1d1_75 later := reached_later h le
example : ¬ check_91a94061c1d1_75 20160419 ∧ check_91a94061c1d1_75 20160420 := by
  unfold check_91a94061c1d1_75 reached
  decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第六十一条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4f9fb83b21e_61 := reached 20190701
theorem rule_e4f9fb83b21e_61 (d : Nat) (h : check_e4f9fb83b21e_61 d) (later : Nat) (le : d ≤ later) :
    check_e4f9fb83b21e_61 later := reached_later h le
example : ¬ check_e4f9fb83b21e_61 20190630 ∧ check_e4f9fb83b21e_61 20190701 := by
  unfold check_e4f9fb83b21e_61 reached
  decide

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第二十九条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a80f99b64eb_29 := reached 20170301
theorem rule_5a80f99b64eb_29 (d : Nat) (h : check_5a80f99b64eb_29 d) (later : Nat) (le : d ≤ later) :
    check_5a80f99b64eb_29 later := reached_later h le
example : ¬ check_5a80f99b64eb_29 20170228 ∧ check_5a80f99b64eb_29 20170301 := by
  unfold check_5a80f99b64eb_29 reached
  decide

end LocalLaw.Supplement
