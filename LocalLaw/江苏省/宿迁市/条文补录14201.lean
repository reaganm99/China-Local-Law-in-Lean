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

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八十七条（节选）　本条例自2018年6月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9df7081475d8_87 := reached 20180630
theorem rule_9df7081475d8_87 (d : Nat) (h : check_9df7081475d8_87 d) (later : Nat) (le : d ≤ later) :
    check_9df7081475d8_87 later := reached_later h le
example : ¬ check_9df7081475d8_87 20180629 ∧ check_9df7081475d8_87 20180630 := by
  unfold check_9df7081475d8_87 reached
  decide

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第四十七条（节选）　本条例自2022年12月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bdce701464a_47 := reached 20221231
theorem rule_0bdce701464a_47 (d : Nat) (h : check_0bdce701464a_47 d) (later : Nat) (le : d ≤ later) :
    check_0bdce701464a_47 later := reached_later h le
example : ¬ check_0bdce701464a_47 20221230 ∧ check_0bdce701464a_47 20221231 := by
  unfold check_0bdce701464a_47 reached
  decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第三十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_713f456be461_39 := reached 20210501
theorem rule_713f456be461_39 (d : Nat) (h : check_713f456be461_39 d) (later : Nat) (le : d ≤ later) :
    check_713f456be461_39 later := reached_later h le
example : ¬ check_713f456be461_39 20210430 ∧ check_713f456be461_39 20210501 := by
  unfold check_713f456be461_39 reached
  decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十七条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_293e5007a7be_77 := reached 20170601
theorem rule_293e5007a7be_77 (d : Nat) (h : check_293e5007a7be_77 d) (later : Nat) (le : d ≤ later) :
    check_293e5007a7be_77 later := reached_later h le
example : ¬ check_293e5007a7be_77 20170531 ∧ check_293e5007a7be_77 20170601 := by
  unfold check_293e5007a7be_77 reached
  decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第三十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dc8c9ed18b2_33 := reached 20190101
theorem rule_5dc8c9ed18b2_33 (d : Nat) (h : check_5dc8c9ed18b2_33 d) (later : Nat) (le : d ≤ later) :
    check_5dc8c9ed18b2_33 later := reached_later h le
example : ¬ check_5dc8c9ed18b2_33 20181231 ∧ check_5dc8c9ed18b2_33 20190101 := by
  unfold check_5dc8c9ed18b2_33 reached
  decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第五十五条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2321b96cf4fd_55 := reached 20220501
theorem rule_2321b96cf4fd_55 (d : Nat) (h : check_2321b96cf4fd_55 d) (later : Nat) (le : d ≤ later) :
    check_2321b96cf4fd_55 later := reached_later h le
example : ¬ check_2321b96cf4fd_55 20220430 ∧ check_2321b96cf4fd_55 20220501 := by
  unfold check_2321b96cf4fd_55 reached
  decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第五十八条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd5ad874cf01_58 := reached 20161201
theorem rule_bd5ad874cf01_58 (d : Nat) (h : check_bd5ad874cf01_58 d) (later : Nat) (le : d ≤ later) :
    check_bd5ad874cf01_58 later := reached_later h le
example : ¬ check_bd5ad874cf01_58 20161130 ∧ check_bd5ad874cf01_58 20161201 := by
  unfold check_bd5ad874cf01_58 reached
  decide

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第三十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba91a7143633_36 := reached 20240101
theorem rule_ba91a7143633_36 (d : Nat) (h : check_ba91a7143633_36 d) (later : Nat) (le : d ≤ later) :
    check_ba91a7143633_36 later := reached_later h le
example : ¬ check_ba91a7143633_36 20231231 ∧ check_ba91a7143633_36 20240101 := by
  unfold check_ba91a7143633_36 reached
  decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第四十六条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7efeecd3398a_46 := reached 20180101
theorem rule_7efeecd3398a_46 (d : Nat) (h : check_7efeecd3398a_46 d) (later : Nat) (le : d ≤ later) :
    check_7efeecd3398a_46 later := reached_later h le
example : ¬ check_7efeecd3398a_46 20171231 ∧ check_7efeecd3398a_46 20180101 := by
  unfold check_7efeecd3398a_46 reached
  decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第三十九条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1c05b6a9296_39 := reached 20200301
theorem rule_b1c05b6a9296_39 (d : Nat) (h : check_b1c05b6a9296_39 d) (later : Nat) (le : d ≤ later) :
    check_b1c05b6a9296_39 later := reached_later h le
example : ¬ check_b1c05b6a9296_39 20200229 ∧ check_b1c05b6a9296_39 20200301 := by
  unfold check_b1c05b6a9296_39 reached
  decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第四十六条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c9cd573149f_46 := reached 20200701
theorem rule_8c9cd573149f_46 (d : Nat) (h : check_8c9cd573149f_46 d) (later : Nat) (le : d ≤ later) :
    check_8c9cd573149f_46 later := reached_later h le
example : ¬ check_8c9cd573149f_46 20200630 ∧ check_8c9cd573149f_46 20200701 := by
  unfold check_8c9cd573149f_46 reached
  decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第五十条（节选）　本条例自2019年6月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bd1d74e24e6_50 := reached 20190630
theorem rule_7bd1d74e24e6_50 (d : Nat) (h : check_7bd1d74e24e6_50 d) (later : Nat) (le : d ≤ later) :
    check_7bd1d74e24e6_50 later := reached_later h le
example : ¬ check_7bd1d74e24e6_50 20190629 ∧ check_7bd1d74e24e6_50 20190630 := by
  unfold check_7bd1d74e24e6_50 reached
  decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第三十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec398fad8ef5_35 := reached 20220101
theorem rule_ec398fad8ef5_35 (d : Nat) (h : check_ec398fad8ef5_35 d) (later : Nat) (le : d ≤ later) :
    check_ec398fad8ef5_35 later := reached_later h le
example : ¬ check_ec398fad8ef5_35 20211231 ∧ check_ec398fad8ef5_35 20220101 := by
  unfold check_ec398fad8ef5_35 reached
  decide

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第三十七条（节选）　本条例自2022年10月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e2b94654fd9_37 := reached 20221030
theorem rule_2e2b94654fd9_37 (d : Nat) (h : check_2e2b94654fd9_37 d) (later : Nat) (le : d ≤ later) :
    check_2e2b94654fd9_37 later := reached_later h le
example : ¬ check_2e2b94654fd9_37 20221029 ∧ check_2e2b94654fd9_37 20221030 := by
  unfold check_2e2b94654fd9_37 reached
  decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第四十五条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d363891cc18_45 := reached 20250901
theorem rule_3d363891cc18_45 (d : Nat) (h : check_3d363891cc18_45 d) (later : Nat) (le : d ≤ later) :
    check_3d363891cc18_45 later := reached_later h le
example : ¬ check_3d363891cc18_45 20250831 ∧ check_3d363891cc18_45 20250901 := by
  unfold check_3d363891cc18_45 reached
  decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第五十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5079ded6f420_58 := reached 20220101
theorem rule_5079ded6f420_58 (d : Nat) (h : check_5079ded6f420_58 d) (later : Nat) (le : d ≤ later) :
    check_5079ded6f420_58 later := reached_later h le
example : ¬ check_5079ded6f420_58 20211231 ∧ check_5079ded6f420_58 20220101 := by
  unfold check_5079ded6f420_58 reached
  decide

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第四十二条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c8c98e524ed_42 := reached 20221101
theorem rule_2c8c98e524ed_42 (d : Nat) (h : check_2c8c98e524ed_42 d) (later : Nat) (le : d ≤ later) :
    check_2c8c98e524ed_42 later := reached_later h le
example : ¬ check_2c8c98e524ed_42 20221031 ∧ check_2c8c98e524ed_42 20221101 := by
  unfold check_2c8c98e524ed_42 reached
  decide

end LocalLaw.Supplement
