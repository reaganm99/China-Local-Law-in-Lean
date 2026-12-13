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

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第三十条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ce9a52758d8_30 := reached 20220301
theorem rule_0ce9a52758d8_30 (d : Nat) (h : check_0ce9a52758d8_30 d) (later : Nat) (le : d ≤ later) :
    check_0ce9a52758d8_30 later := reached_later h le
example : ¬ check_0ce9a52758d8_30 20220228 ∧ check_0ce9a52758d8_30 20220301 := by
  unfold check_0ce9a52758d8_30 reached
  decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ccb4ed885ae_37 := reached 20210101
theorem rule_5ccb4ed885ae_37 (d : Nat) (h : check_5ccb4ed885ae_37 d) (later : Nat) (le : d ≤ later) :
    check_5ccb4ed885ae_37 later := reached_later h le
example : ¬ check_5ccb4ed885ae_37 20201231 ∧ check_5ccb4ed885ae_37 20210101 := by
  unfold check_5ccb4ed885ae_37 reached
  decide

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第三十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b46706248e9c_36 := reached 20200301
theorem rule_b46706248e9c_36 (d : Nat) (h : check_b46706248e9c_36 d) (later : Nat) (le : d ≤ later) :
    check_b46706248e9c_36 later := reached_later h le
example : ¬ check_b46706248e9c_36 20200229 ∧ check_b46706248e9c_36 20200301 := by
  unfold check_b46706248e9c_36 reached
  decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第五十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_daae9d32e122_56 := reached 20190101
theorem rule_daae9d32e122_56 (d : Nat) (h : check_daae9d32e122_56 d) (later : Nat) (le : d ≤ later) :
    check_daae9d32e122_56 later := reached_later h le
example : ¬ check_daae9d32e122_56 20181231 ∧ check_daae9d32e122_56 20190101 := by
  unfold check_daae9d32e122_56 reached
  decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第四十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_846c0842bf23_45 := reached 20180101
theorem rule_846c0842bf23_45 (d : Nat) (h : check_846c0842bf23_45 d) (later : Nat) (le : d ≤ later) :
    check_846c0842bf23_45 later := reached_later h le
example : ¬ check_846c0842bf23_45 20171231 ∧ check_846c0842bf23_45 20180101 := by
  unfold check_846c0842bf23_45 reached
  decide

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第二十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6fb4ffae0f5_26 := reached 20220101
theorem rule_b6fb4ffae0f5_26 (d : Nat) (h : check_b6fb4ffae0f5_26 d) (later : Nat) (le : d ≤ later) :
    check_b6fb4ffae0f5_26 later := reached_later h le
example : ¬ check_b6fb4ffae0f5_26 20211231 ∧ check_b6fb4ffae0f5_26 20220101 := by
  unfold check_b6fb4ffae0f5_26 reached
  decide

end LocalLaw.Supplement
