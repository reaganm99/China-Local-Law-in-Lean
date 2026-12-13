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

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第八十七条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8e68550ffb2_87 := reached 20190701
theorem rule_b8e68550ffb2_87 (d : Nat) (h : check_b8e68550ffb2_87 d) (later : Nat) (le : d ≤ later) :
    check_b8e68550ffb2_87 later := reached_later h le
example : ¬ check_b8e68550ffb2_87 20190630 ∧ check_b8e68550ffb2_87 20190701 := by
  unfold check_b8e68550ffb2_87 reached
  decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第五十四条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f610e5a9c0ba_54 := reached 20190301
theorem rule_f610e5a9c0ba_54 (d : Nat) (h : check_f610e5a9c0ba_54 d) (later : Nat) (le : d ≤ later) :
    check_f610e5a9c0ba_54 later := reached_later h le
example : ¬ check_f610e5a9c0ba_54 20190228 ∧ check_f610e5a9c0ba_54 20190301 := by
  unfold check_f610e5a9c0ba_54 reached
  decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第三十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c36c09a03563_38 := reached 20220101
theorem rule_c36c09a03563_38 (d : Nat) (h : check_c36c09a03563_38 d) (later : Nat) (le : d ≤ later) :
    check_c36c09a03563_38 later := reached_later h le
example : ¬ check_c36c09a03563_38 20211231 ∧ check_c36c09a03563_38 20220101 := by
  unfold check_c36c09a03563_38 reached
  decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七十六条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35f278c2ae71_76 := reached 20160601
theorem rule_35f278c2ae71_76 (d : Nat) (h : check_35f278c2ae71_76 d) (later : Nat) (le : d ≤ later) :
    check_35f278c2ae71_76 later := reached_later h le
example : ¬ check_35f278c2ae71_76 20160531 ∧ check_35f278c2ae71_76 20160601 := by
  unfold check_35f278c2ae71_76 reached
  decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第六十七条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b939f66f4944_67 := reached 20170601
theorem rule_b939f66f4944_67 (d : Nat) (h : check_b939f66f4944_67 d) (later : Nat) (le : d ≤ later) :
    check_b939f66f4944_67 later := reached_later h le
example : ¬ check_b939f66f4944_67 20170531 ∧ check_b939f66f4944_67 20170601 := by
  unfold check_b939f66f4944_67 reached
  decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第四十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_262b98132db9_40 := reached 20210301
theorem rule_262b98132db9_40 (d : Nat) (h : check_262b98132db9_40 d) (later : Nat) (le : d ≤ later) :
    check_262b98132db9_40 later := reached_later h le
example : ¬ check_262b98132db9_40 20210228 ∧ check_262b98132db9_40 20210301 := by
  unfold check_262b98132db9_40 reached
  decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第四十九条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_766cd8f4d8c7_49 := reached 20180301
theorem rule_766cd8f4d8c7_49 (d : Nat) (h : check_766cd8f4d8c7_49 d) (later : Nat) (le : d ≤ later) :
    check_766cd8f4d8c7_49 later := reached_later h le
example : ¬ check_766cd8f4d8c7_49 20180228 ∧ check_766cd8f4d8c7_49 20180301 := by
  unfold check_766cd8f4d8c7_49 reached
  decide

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第三十七条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7972025b1b45_37 := reached 20200501
theorem rule_7972025b1b45_37 (d : Nat) (h : check_7972025b1b45_37 d) (later : Nat) (le : d ≤ later) :
    check_7972025b1b45_37 later := reached_later h le
example : ¬ check_7972025b1b45_37 20200430 ∧ check_7972025b1b45_37 20200501 := by
  unfold check_7972025b1b45_37 reached
  decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第五十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3a47bcb1548_55 := reached 20220301
theorem rule_e3a47bcb1548_55 (d : Nat) (h : check_e3a47bcb1548_55 d) (later : Nat) (le : d ≤ later) :
    check_e3a47bcb1548_55 later := reached_later h le
example : ¬ check_e3a47bcb1548_55 20220228 ∧ check_e3a47bcb1548_55 20220301 := by
  unfold check_e3a47bcb1548_55 reached
  decide

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第六十条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16696d088346_60 := reached 20230501
theorem rule_16696d088346_60 (d : Nat) (h : check_16696d088346_60 d) (later : Nat) (le : d ≤ later) :
    check_16696d088346_60 later := reached_later h le
example : ¬ check_16696d088346_60 20230430 ∧ check_16696d088346_60 20230501 := by
  unfold check_16696d088346_60 reached
  decide

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第三十五条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26eddc1a7457_35 := reached 20210501
theorem rule_26eddc1a7457_35 (d : Nat) (h : check_26eddc1a7457_35 d) (later : Nat) (le : d ≤ later) :
    check_26eddc1a7457_35 later := reached_later h le
example : ¬ check_26eddc1a7457_35 20210430 ∧ check_26eddc1a7457_35 20210501 := by
  unfold check_26eddc1a7457_35 reached
  decide

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十八条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_677d81819e91_58 := reached 20240901
theorem rule_677d81819e91_58 (d : Nat) (h : check_677d81819e91_58 d) (later : Nat) (le : d ≤ later) :
    check_677d81819e91_58 later := reached_later h le
example : ¬ check_677d81819e91_58 20240831 ∧ check_677d81819e91_58 20240901 := by
  unfold check_677d81819e91_58 reached
  decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第六十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31a59af7b458_61 := reached 20180301
theorem rule_31a59af7b458_61 (d : Nat) (h : check_31a59af7b458_61 d) (later : Nat) (le : d ≤ later) :
    check_31a59af7b458_61 later := reached_later h le
example : ¬ check_31a59af7b458_61 20180228 ∧ check_31a59af7b458_61 20180301 := by
  unfold check_31a59af7b458_61 reached
  decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第五十九条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29712bb6cde3_59 := reached 20190901
theorem rule_29712bb6cde3_59 (d : Nat) (h : check_29712bb6cde3_59 d) (later : Nat) (le : d ≤ later) :
    check_29712bb6cde3_59 later := reached_later h le
example : ¬ check_29712bb6cde3_59 20190831 ∧ check_29712bb6cde3_59 20190901 := by
  unfold check_29712bb6cde3_59 reached
  decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第六十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_924585373bff_66 := reached 20200301
theorem rule_924585373bff_66 (d : Nat) (h : check_924585373bff_66 d) (later : Nat) (le : d ≤ later) :
    check_924585373bff_66 later := reached_later h le
example : ¬ check_924585373bff_66 20200229 ∧ check_924585373bff_66 20200301 := by
  unfold check_924585373bff_66 reached
  decide

end LocalLaw.Supplement
