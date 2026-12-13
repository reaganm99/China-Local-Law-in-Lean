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

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十九条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b18b82cdcd80_59 := reached 20240101
theorem rule_b18b82cdcd80_59 (d : Nat) (h : check_b18b82cdcd80_59 d) (later : Nat) (le : d ≤ later) :
    check_b18b82cdcd80_59 later := reached_later h le
example : ¬ check_b18b82cdcd80_59 20231231 ∧ check_b18b82cdcd80_59 20240101 := by
  unfold check_b18b82cdcd80_59 reached
  decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第六十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c919c7221288_67 := reached 20210101
theorem rule_c919c7221288_67 (d : Nat) (h : check_c919c7221288_67 d) (later : Nat) (le : d ≤ later) :
    check_c919c7221288_67 later := reached_later h le
example : ¬ check_c919c7221288_67 20201231 ∧ check_c919c7221288_67 20210101 := by
  unfold check_c919c7221288_67 reached
  decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四十七条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_213cdfb1590b_47 := reached 20230301
theorem rule_213cdfb1590b_47 (d : Nat) (h : check_213cdfb1590b_47 d) (later : Nat) (le : d ≤ later) :
    check_213cdfb1590b_47 later := reached_later h le
example : ¬ check_213cdfb1590b_47 20230228 ∧ check_213cdfb1590b_47 20230301 := by
  unfold check_213cdfb1590b_47 reached
  decide

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十九条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffefa8f52340_39 := reached 20230901
theorem rule_ffefa8f52340_39 (d : Nat) (h : check_ffefa8f52340_39 d) (later : Nat) (le : d ≤ later) :
    check_ffefa8f52340_39 later := reached_later h le
example : ¬ check_ffefa8f52340_39 20230831 ∧ check_ffefa8f52340_39 20230901 := by
  unfold check_ffefa8f52340_39 reached
  decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十八条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d069e9d7b926_78 := reached 20160501
theorem rule_d069e9d7b926_78 (d : Nat) (h : check_d069e9d7b926_78 d) (later : Nat) (le : d ≤ later) :
    check_d069e9d7b926_78 later := reached_later h le
example : ¬ check_d069e9d7b926_78 20160430 ∧ check_d069e9d7b926_78 20160501 := by
  unfold check_d069e9d7b926_78 reached
  decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第五十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_906544868dc1_55 := reached 20190301
theorem rule_906544868dc1_55 (d : Nat) (h : check_906544868dc1_55 d) (later : Nat) (le : d ≤ later) :
    check_906544868dc1_55 later := reached_later h le
example : ¬ check_906544868dc1_55 20190228 ∧ check_906544868dc1_55 20190301 := by
  unfold check_906544868dc1_55 reached
  decide

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第三十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3da8cfe813da_30 := reached 20210301
theorem rule_3da8cfe813da_30 (d : Nat) (h : check_3da8cfe813da_30 d) (later : Nat) (le : d ≤ later) :
    check_3da8cfe813da_30 later := reached_later h le
example : ¬ check_3da8cfe813da_30 20210228 ∧ check_3da8cfe813da_30 20210301 := by
  unfold check_3da8cfe813da_30 reached
  decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第四十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37e02e8eeca7_48 := reached 20170101
theorem rule_37e02e8eeca7_48 (d : Nat) (h : check_37e02e8eeca7_48 d) (later : Nat) (le : d ≤ later) :
    check_37e02e8eeca7_48 later := reached_later h le
example : ¬ check_37e02e8eeca7_48 20161231 ∧ check_37e02e8eeca7_48 20170101 := by
  unfold check_37e02e8eeca7_48 reached
  decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第五十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d81e3b84bb66_54 := reached 20200101
theorem rule_d81e3b84bb66_54 (d : Nat) (h : check_d81e3b84bb66_54 d) (later : Nat) (le : d ≤ later) :
    check_d81e3b84bb66_54 later := reached_later h le
example : ¬ check_d81e3b84bb66_54 20191231 ∧ check_d81e3b84bb66_54 20200101 := by
  unfold check_d81e3b84bb66_54 reached
  decide

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第四十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b345bf64c37_43 := reached 20200501
theorem rule_8b345bf64c37_43 (d : Nat) (h : check_8b345bf64c37_43 d) (later : Nat) (le : d ≤ later) :
    check_8b345bf64c37_43 later := reached_later h le
example : ¬ check_8b345bf64c37_43 20200430 ∧ check_8b345bf64c37_43 20200501 := by
  unfold check_8b345bf64c37_43 reached
  decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第四十条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91529792f64c_40 := reached 20161001
theorem rule_91529792f64c_40 (d : Nat) (h : check_91529792f64c_40 d) (later : Nat) (le : d ≤ later) :
    check_91529792f64c_40 later := reached_later h le
example : ¬ check_91529792f64c_40 20160930 ∧ check_91529792f64c_40 20161001 := by
  unfold check_91529792f64c_40 reached
  decide

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第三十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4aee7ae41467_33 := reached 20220101
theorem rule_4aee7ae41467_33 (d : Nat) (h : check_4aee7ae41467_33 d) (later : Nat) (le : d ≤ later) :
    check_4aee7ae41467_33 later := reached_later h le
example : ¬ check_4aee7ae41467_33 20211231 ∧ check_4aee7ae41467_33 20220101 := by
  unfold check_4aee7ae41467_33 reached
  decide

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第三十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75d69d44958f_35 := reached 20220301
theorem rule_75d69d44958f_35 (d : Nat) (h : check_75d69d44958f_35 d) (later : Nat) (le : d ≤ later) :
    check_75d69d44958f_35 later := reached_later h le
example : ¬ check_75d69d44958f_35 20220228 ∧ check_75d69d44958f_35 20220301 := by
  unfold check_75d69d44958f_35 reached
  decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60f694c8ea35_43 := reached 20190101
theorem rule_60f694c8ea35_43 (d : Nat) (h : check_60f694c8ea35_43 d) (later : Nat) (le : d ≤ later) :
    check_60f694c8ea35_43 later := reached_later h le
example : ¬ check_60f694c8ea35_43 20181231 ∧ check_60f694c8ea35_43 20190101 := by
  unfold check_60f694c8ea35_43 reached
  decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第四十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_737f61e9ffd7_45 := reached 20180101
theorem rule_737f61e9ffd7_45 (d : Nat) (h : check_737f61e9ffd7_45 d) (later : Nat) (le : d ≤ later) :
    check_737f61e9ffd7_45 later := reached_later h le
example : ¬ check_737f61e9ffd7_45 20171231 ∧ check_737f61e9ffd7_45 20180101 := by
  unfold check_737f61e9ffd7_45 reached
  decide

end LocalLaw.Supplement
