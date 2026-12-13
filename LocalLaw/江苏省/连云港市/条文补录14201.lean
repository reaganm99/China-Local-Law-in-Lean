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

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第三十条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93087593f13e_30 := reached 20200101
theorem rule_93087593f13e_30 (d : Nat) (h : check_93087593f13e_30 d) (later : Nat) (le : d ≤ later) :
    check_93087593f13e_30 later := reached_later h le
example : ¬ check_93087593f13e_30 20191231 ∧ check_93087593f13e_30 20200101 := by
  unfold check_93087593f13e_30 reached
  decide

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十七条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee3cb8939a94_57 := reached 20240301
theorem rule_ee3cb8939a94_57 (d : Nat) (h : check_ee3cb8939a94_57 d) (later : Nat) (le : d ≤ later) :
    check_ee3cb8939a94_57 later := reached_later h le
example : ¬ check_ee3cb8939a94_57 20240229 ∧ check_ee3cb8939a94_57 20240301 := by
  unfold check_ee3cb8939a94_57 reached
  decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第六十二条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa42ff21b7f9_62 := reached 20210201
theorem rule_fa42ff21b7f9_62 (d : Nat) (h : check_fa42ff21b7f9_62 d) (later : Nat) (le : d ≤ later) :
    check_fa42ff21b7f9_62 later := reached_later h le
example : ¬ check_fa42ff21b7f9_62 20210131 ∧ check_fa42ff21b7f9_62 20210201 := by
  unfold check_fa42ff21b7f9_62 reached
  decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第三十一条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_066b49700ce5_31 := reached 20210901
theorem rule_066b49700ce5_31 (d : Nat) (h : check_066b49700ce5_31 d) (later : Nat) (le : d ≤ later) :
    check_066b49700ce5_31 later := reached_later h le
example : ¬ check_066b49700ce5_31 20210831 ∧ check_066b49700ce5_31 20210901 := by
  unfold check_066b49700ce5_31 reached
  decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十七条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3d48d5c2350_77 := reached 20180701
theorem rule_f3d48d5c2350_77 (d : Nat) (h : check_f3d48d5c2350_77 d) (later : Nat) (le : d ≤ later) :
    check_f3d48d5c2350_77 later := reached_later h le
example : ¬ check_f3d48d5c2350_77 20180630 ∧ check_f3d48d5c2350_77 20180701 := by
  unfold check_f3d48d5c2350_77 reached
  decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第五十一条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0159163edfa0_51 := reached 20251101
theorem rule_0159163edfa0_51 (d : Nat) (h : check_0159163edfa0_51 d) (later : Nat) (le : d ≤ later) :
    check_0159163edfa0_51 later := reached_later h le
example : ¬ check_0159163edfa0_51 20251031 ∧ check_0159163edfa0_51 20251101 := by
  unfold check_0159163edfa0_51 reached
  decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第四十二条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f27d0c44ca15_42 := reached 20181001
theorem rule_f27d0c44ca15_42 (d : Nat) (h : check_f27d0c44ca15_42 d) (later : Nat) (le : d ≤ later) :
    check_f27d0c44ca15_42 later := reached_later h le
example : ¬ check_f27d0c44ca15_42 20180930 ∧ check_f27d0c44ca15_42 20181001 := by
  unfold check_f27d0c44ca15_42 reached
  decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第五十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f5b34e1be37_54 := reached 20210101
theorem rule_1f5b34e1be37_54 (d : Nat) (h : check_1f5b34e1be37_54 d) (later : Nat) (le : d ≤ later) :
    check_1f5b34e1be37_54 later := reached_later h le
example : ¬ check_1f5b34e1be37_54 20201231 ∧ check_1f5b34e1be37_54 20210101 := by
  unfold check_1f5b34e1be37_54 reached
  decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第四十一条（节选）　本条例自2023年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57a5cf561ff8_41 := reached 20230401
theorem rule_57a5cf561ff8_41 (d : Nat) (h : check_57a5cf561ff8_41 d) (later : Nat) (le : d ≤ later) :
    check_57a5cf561ff8_41 later := reached_later h le
example : ¬ check_57a5cf561ff8_41 20230331 ∧ check_57a5cf561ff8_41 20230401 := by
  unfold check_57a5cf561ff8_41 reached
  decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第三十七条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6cff3ba4926c_37 := reached 20191001
theorem rule_6cff3ba4926c_37 (d : Nat) (h : check_6cff3ba4926c_37 d) (later : Nat) (le : d ≤ later) :
    check_6cff3ba4926c_37 later := reached_later h le
example : ¬ check_6cff3ba4926c_37 20190930 ∧ check_6cff3ba4926c_37 20191001 := by
  unfold check_6cff3ba4926c_37 reached
  decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第四十二条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6b684cc7f61_42 := reached 20170201
theorem rule_a6b684cc7f61_42 (d : Nat) (h : check_a6b684cc7f61_42 d) (later : Nat) (le : d ≤ later) :
    check_a6b684cc7f61_42 later := reached_later h le
example : ¬ check_a6b684cc7f61_42 20170131 ∧ check_a6b684cc7f61_42 20170201 := by
  unfold check_a6b684cc7f61_42 reached
  decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第四十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d34e704fd617_45 := reached 20180301
theorem rule_d34e704fd617_45 (d : Nat) (h : check_d34e704fd617_45 d) (later : Nat) (le : d ≤ later) :
    check_d34e704fd617_45 later := reached_later h le
example : ¬ check_d34e704fd617_45 20180228 ∧ check_d34e704fd617_45 20180301 := by
  unfold check_d34e704fd617_45 reached
  decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第四十四条（节选）　本条例自2022年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27144837d422_44 := reached 20220401
theorem rule_27144837d422_44 (d : Nat) (h : check_27144837d422_44 d) (later : Nat) (le : d ≤ later) :
    check_27144837d422_44 later := reached_later h le
example : ¬ check_27144837d422_44 20220331 ∧ check_27144837d422_44 20220401 := by
  unfold check_27144837d422_44 reached
  decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第四十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27f5de6fba15_43 := reached 20200801
theorem rule_27f5de6fba15_43 (d : Nat) (h : check_27f5de6fba15_43 d) (later : Nat) (le : d ≤ later) :
    check_27f5de6fba15_43 later := reached_later h le
example : ¬ check_27f5de6fba15_43 20200731 ∧ check_27f5de6fba15_43 20200801 := by
  unfold check_27f5de6fba15_43 reached
  decide

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第二十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d82ef973d90_25 := reached 20220301
theorem rule_8d82ef973d90_25 (d : Nat) (h : check_8d82ef973d90_25 d) (later : Nat) (le : d ≤ later) :
    check_8d82ef973d90_25 later := reached_later h le
example : ¬ check_8d82ef973d90_25 20220228 ∧ check_8d82ef973d90_25 20220301 := by
  unfold check_8d82ef973d90_25 reached
  decide

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第四十四条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1fcfe8310a3_44 := reached 20230201
theorem rule_b1fcfe8310a3_44 (d : Nat) (h : check_b1fcfe8310a3_44 d) (later : Nat) (le : d ≤ later) :
    check_b1fcfe8310a3_44 later := reached_later h le
example : ¬ check_b1fcfe8310a3_44 20230131 ∧ check_b1fcfe8310a3_44 20230201 := by
  unfold check_b1fcfe8310a3_44 reached
  decide

end LocalLaw.Supplement
