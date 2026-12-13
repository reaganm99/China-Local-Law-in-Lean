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

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3147a4f1ca12_69 (published day : Nat) := reached published day
theorem rule_3147a4f1ca12_69 (published d later : Nat) (h : check_3147a4f1ca12_69 published d) (le : d ≤ later) :
    check_3147a4f1ca12_69 published later := reached_later h le
example : ¬ check_3147a4f1ca12_69 20240229 20240228 := by
  unfold check_3147a4f1ca12_69 reached
  decide
example : check_3147a4f1ca12_69 20240229 20240229 ∧ check_3147a4f1ca12_69 20240229 20240301 := by
  unfold check_3147a4f1ca12_69 reached
  decide

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四十六条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abe2e8cb0423_46 := reached 20010301
theorem rule_abe2e8cb0423_46 (d : Nat) (h : check_abe2e8cb0423_46 d) (later : Nat) (le : d ≤ later) :
    check_abe2e8cb0423_46 later := reached_later h le
example : ¬ check_abe2e8cb0423_46 20010228 ∧ check_abe2e8cb0423_46 20010301 := by
  unfold check_abe2e8cb0423_46 reached
  decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第三十一条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a1376be7a81_31 := reached 20060301
theorem rule_5a1376be7a81_31 (d : Nat) (h : check_5a1376be7a81_31 d) (later : Nat) (le : d ≤ later) :
    check_5a1376be7a81_31 later := reached_later h le
example : ¬ check_5a1376be7a81_31 20060228 ∧ check_5a1376be7a81_31 20060301 := by
  unfold check_5a1376be7a81_31 reached
  decide

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第四十条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_608bec242744_40 := reached 20030101
theorem rule_608bec242744_40 (d : Nat) (h : check_608bec242744_40 d) (later : Nat) (le : d ≤ later) :
    check_608bec242744_40 later := reached_later h le
example : ¬ check_608bec242744_40 20021231 ∧ check_608bec242744_40 20030101 := by
  unfold check_608bec242744_40 reached
  decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第五十四条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41fd782ea5b0_54 := reached 20150101
theorem rule_41fd782ea5b0_54 (d : Nat) (h : check_41fd782ea5b0_54 d) (later : Nat) (le : d ≤ later) :
    check_41fd782ea5b0_54 later := reached_later h le
example : ¬ check_41fd782ea5b0_54 20141231 ∧ check_41fd782ea5b0_54 20150101 := by
  unfold check_41fd782ea5b0_54 reached
  decide

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第十八条（节选）　本规定自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_615cfa1435e9_18 := reached 20170101
theorem rule_615cfa1435e9_18 (d : Nat) (h : check_615cfa1435e9_18 d) (later : Nat) (le : d ≤ later) :
    check_615cfa1435e9_18 later := reached_later h le
example : ¬ check_615cfa1435e9_18 20161231 ∧ check_615cfa1435e9_18 20170101 := by
  unfold check_615cfa1435e9_18 reached
  decide

end LocalLaw.Supplement
