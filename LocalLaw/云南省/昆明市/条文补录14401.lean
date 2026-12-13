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

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第四十条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_989a2c6474d8_40 := reached 20081001
theorem rule_989a2c6474d8_40 (d : Nat) (h : check_989a2c6474d8_40 d) (later : Nat) (le : d ≤ later) :
    check_989a2c6474d8_40 later := reached_later h le
example : ¬ check_989a2c6474d8_40 20080930 ∧ check_989a2c6474d8_40 20081001 := by
  unfold check_989a2c6474d8_40 reached
  decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第六十六条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30b2145e9465_66 := reached 20130101
theorem rule_30b2145e9465_66 (d : Nat) (h : check_30b2145e9465_66 d) (later : Nat) (le : d ≤ later) :
    check_30b2145e9465_66 later := reached_later h le
example : ¬ check_30b2145e9465_66 20121231 ∧ check_30b2145e9465_66 20130101 := by
  unfold check_30b2145e9465_66 reached
  decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第二十五条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2131391aadc_25 := reached 20230501
theorem rule_d2131391aadc_25 (d : Nat) (h : check_d2131391aadc_25 d) (later : Nat) (le : d ≤ later) :
    check_d2131391aadc_25 later := reached_later h le
example : ¬ check_d2131391aadc_25 20230430 ∧ check_d2131391aadc_25 20230501 := by
  unfold check_d2131391aadc_25 reached
  decide

end LocalLaw.Supplement
