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

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第八十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7f796a17a9e_84 := reached 20220301
theorem rule_d7f796a17a9e_84 (d : Nat) (h : check_d7f796a17a9e_84 d) (later : Nat) (le : d ≤ later) :
    check_d7f796a17a9e_84 later := reached_later h le
example : ¬ check_d7f796a17a9e_84 20220228 ∧ check_d7f796a17a9e_84 20220301 := by
  unfold check_d7f796a17a9e_84 reached
  decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第五十条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55469f52a95f_50 := reached 20190301
theorem rule_55469f52a95f_50 (d : Nat) (h : check_55469f52a95f_50 d) (later : Nat) (le : d ≤ later) :
    check_55469f52a95f_50 later := reached_later h le
example : ¬ check_55469f52a95f_50 20190228 ∧ check_55469f52a95f_50 20190301 := by
  unfold check_55469f52a95f_50 reached
  decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十六条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a006f5967c82_66 := reached 20160501
theorem rule_a006f5967c82_66 (d : Nat) (h : check_a006f5967c82_66 d) (later : Nat) (le : d ≤ later) :
    check_a006f5967c82_66 later := reached_later h le
example : ¬ check_a006f5967c82_66 20160430 ∧ check_a006f5967c82_66 20160501 := by
  unfold check_a006f5967c82_66 reached
  decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第五十四条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb9e1d1b3a21_54 := reached 20200301
theorem rule_cb9e1d1b3a21_54 (d : Nat) (h : check_cb9e1d1b3a21_54 d) (later : Nat) (le : d ≤ later) :
    check_cb9e1d1b3a21_54 later := reached_later h le
example : ¬ check_cb9e1d1b3a21_54 20200229 ∧ check_cb9e1d1b3a21_54 20200301 := by
  unfold check_cb9e1d1b3a21_54 reached
  decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第四十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f497d4000a5c_42 := reached 20200101
theorem rule_f497d4000a5c_42 (d : Nat) (h : check_f497d4000a5c_42 d) (later : Nat) (le : d ≤ later) :
    check_f497d4000a5c_42 later := reached_later h le
example : ¬ check_f497d4000a5c_42 20191231 ∧ check_f497d4000a5c_42 20200101 := by
  unfold check_f497d4000a5c_42 reached
  decide

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第二十二条（节选）　本规定自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_422cbb0e73f5_22 := reached 20250801
theorem rule_422cbb0e73f5_22 (d : Nat) (h : check_422cbb0e73f5_22 d) (later : Nat) (le : d ≤ later) :
    check_422cbb0e73f5_22 later := reached_later h le
example : ¬ check_422cbb0e73f5_22 20250731 ∧ check_422cbb0e73f5_22 20250801 := by
  unfold check_422cbb0e73f5_22 reached
  decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第五十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5fafa6f8ab2_51 := reached 20230301
theorem rule_c5fafa6f8ab2_51 (d : Nat) (h : check_c5fafa6f8ab2_51 d) (later : Nat) (le : d ≤ later) :
    check_c5fafa6f8ab2_51 later := reached_later h le
example : ¬ check_c5fafa6f8ab2_51 20230228 ∧ check_c5fafa6f8ab2_51 20230301 := by
  unfold check_c5fafa6f8ab2_51 reached
  decide

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第十七条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e7b3b9168d1_17 := reached 20210701
theorem rule_1e7b3b9168d1_17 (d : Nat) (h : check_1e7b3b9168d1_17 d) (later : Nat) (le : d ≤ later) :
    check_1e7b3b9168d1_17 later := reached_later h le
example : ¬ check_1e7b3b9168d1_17 20210630 ∧ check_1e7b3b9168d1_17 20210701 := by
  unfold check_1e7b3b9168d1_17 reached
  decide

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第四十二条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a13ccf2e9f5c_42 := reached 20200901
theorem rule_a13ccf2e9f5c_42 (d : Nat) (h : check_a13ccf2e9f5c_42 d) (later : Nat) (le : d ≤ later) :
    check_a13ccf2e9f5c_42 later := reached_later h le
example : ¬ check_a13ccf2e9f5c_42 20200831 ∧ check_a13ccf2e9f5c_42 20200901 := by
  unfold check_a13ccf2e9f5c_42 reached
  decide

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第二十四条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fdde00d4b74_24 := reached 20241101
theorem rule_1fdde00d4b74_24 (d : Nat) (h : check_1fdde00d4b74_24 d) (later : Nat) (le : d ≤ later) :
    check_1fdde00d4b74_24 later := reached_later h le
example : ¬ check_1fdde00d4b74_24 20241031 ∧ check_1fdde00d4b74_24 20241101 := by
  unfold check_1fdde00d4b74_24 reached
  decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第四十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e68a25aa4d11_46 := reached 20210101
theorem rule_e68a25aa4d11_46 (d : Nat) (h : check_e68a25aa4d11_46 d) (later : Nat) (le : d ≤ later) :
    check_e68a25aa4d11_46 later := reached_later h le
example : ¬ check_e68a25aa4d11_46 20201231 ∧ check_e68a25aa4d11_46 20210101 := by
  unfold check_e68a25aa4d11_46 reached
  decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第三十六条（节选）　本条例自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16454eef4f5d_36 := reached 20160201
theorem rule_16454eef4f5d_36 (d : Nat) (h : check_16454eef4f5d_36 d) (later : Nat) (le : d ≤ later) :
    check_16454eef4f5d_36 later := reached_later h le
example : ¬ check_16454eef4f5d_36 20160131 ∧ check_16454eef4f5d_36 20160201 := by
  unfold check_16454eef4f5d_36 reached
  decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三十九条（节选）　本条例自2018年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e25e1714a0c_39 := reached 20180401
theorem rule_6e25e1714a0c_39 (d : Nat) (h : check_6e25e1714a0c_39 d) (later : Nat) (le : d ≤ later) :
    check_6e25e1714a0c_39 later := reached_later h le
example : ¬ check_6e25e1714a0c_39 20180331 ∧ check_6e25e1714a0c_39 20180401 := by
  unfold check_6e25e1714a0c_39 reached
  decide

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第三十条（节选）　本条例自2017年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7da007a04c20_30 := reached 20171001
theorem rule_7da007a04c20_30 (d : Nat) (h : check_7da007a04c20_30 d) (later : Nat) (le : d ≤ later) :
    check_7da007a04c20_30 later := reached_later h le
example : ¬ check_7da007a04c20_30 20170930 ∧ check_7da007a04c20_30 20171001 := by
  unfold check_7da007a04c20_30 reached
  decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第三十四条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f257aa95d353_34 := reached 20161001
theorem rule_f257aa95d353_34 (d : Nat) (h : check_f257aa95d353_34 d) (later : Nat) (le : d ≤ later) :
    check_f257aa95d353_34 later := reached_later h le
example : ¬ check_f257aa95d353_34 20160930 ∧ check_f257aa95d353_34 20161001 := by
  unfold check_f257aa95d353_34 reached
  decide

end LocalLaw.Supplement
