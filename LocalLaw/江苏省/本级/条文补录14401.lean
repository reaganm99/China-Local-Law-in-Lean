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

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第七十三条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3add263d9e0c_73 := reached 20210301
theorem rule_3add263d9e0c_73 (d : Nat) (h : check_3add263d9e0c_73 d) (later : Nat) (le : d ≤ later) :
    check_3add263d9e0c_73 later := reached_later h le
example : ¬ check_3add263d9e0c_73 20210228 ∧ check_3add263d9e0c_73 20210301 := by
  unfold check_3add263d9e0c_73 reached
  decide

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第五十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fc69fc23cde_52 := reached 20210101
theorem rule_7fc69fc23cde_52 (d : Nat) (h : check_7fc69fc23cde_52 d) (later : Nat) (le : d ≤ later) :
    check_7fc69fc23cde_52 later := reached_later h le
example : ¬ check_7fc69fc23cde_52 20201231 ∧ check_7fc69fc23cde_52 20210101 := by
  unfold check_7fc69fc23cde_52 reached
  decide

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第七十七条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce5961234a58_77 := reached 20201001
theorem rule_ce5961234a58_77 (d : Nat) (h : check_ce5961234a58_77 d) (later : Nat) (le : d ≤ later) :
    check_ce5961234a58_77 later := reached_later h le
example : ¬ check_ce5961234a58_77 20200930 ∧ check_ce5961234a58_77 20201001 := by
  unfold check_ce5961234a58_77 reached
  decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第四十条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14effadbe613_40 := reached 20070301
theorem rule_14effadbe613_40 (d : Nat) (h : check_14effadbe613_40 d) (later : Nat) (le : d ≤ later) :
    check_14effadbe613_40 later := reached_later h le
example : ¬ check_14effadbe613_40 20070228 ∧ check_14effadbe613_40 20070301 := by
  unfold check_14effadbe613_40 reached
  decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第四十条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfb792b14ae0_40 := reached 20150301
theorem rule_dfb792b14ae0_40 (d : Nat) (h : check_dfb792b14ae0_40 d) (later : Nat) (le : d ≤ later) :
    check_dfb792b14ae0_40 later := reached_later h le
example : ¬ check_dfb792b14ae0_40 20150228 ∧ check_dfb792b14ae0_40 20150301 := by
  unfold check_dfb792b14ae0_40 reached
  decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第五十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc8eb89f6135_50 := reached 20220501
theorem rule_fc8eb89f6135_50 (d : Nat) (h : check_fc8eb89f6135_50 d) (later : Nat) (le : d ≤ later) :
    check_fc8eb89f6135_50 later := reached_later h le
example : ¬ check_fc8eb89f6135_50 20220430 ∧ check_fc8eb89f6135_50 20220501 := by
  unfold check_fc8eb89f6135_50 reached
  decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第二十八条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7932f6c1a851_28 := reached 20040301
theorem rule_7932f6c1a851_28 (d : Nat) (h : check_7932f6c1a851_28 d) (later : Nat) (le : d ≤ later) :
    check_7932f6c1a851_28 later := reached_later h le
example : ¬ check_7932f6c1a851_28 20040229 ∧ check_7932f6c1a851_28 20040301 := by
  unfold check_7932f6c1a851_28 reached
  decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第八十三条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_270edf5e71bd_83 := reached 20230601
theorem rule_270edf5e71bd_83 (d : Nat) (h : check_270edf5e71bd_83 d) (later : Nat) (le : d ≤ later) :
    check_270edf5e71bd_83 later := reached_later h le
example : ¬ check_270edf5e71bd_83 20230531 ∧ check_270edf5e71bd_83 20230601 := by
  unfold check_270edf5e71bd_83 reached
  decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十六条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_140d761491b5_66 := reached 20170701
theorem rule_140d761491b5_66 (d : Nat) (h : check_140d761491b5_66 d) (later : Nat) (le : d ≤ later) :
    check_140d761491b5_66 later := reached_later h le
example : ¬ check_140d761491b5_66 20170630 ∧ check_140d761491b5_66 20170701 := by
  unfold check_140d761491b5_66 reached
  decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第五十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd8c7fba045f_55 := reached 20220301
theorem rule_dd8c7fba045f_55 (d : Nat) (h : check_dd8c7fba045f_55 d) (later : Nat) (le : d ≤ later) :
    check_dd8c7fba045f_55 later := reached_later h le
example : ¬ check_dd8c7fba045f_55 20220228 ∧ check_dd8c7fba045f_55 20220301 := by
  unfold check_dd8c7fba045f_55 reached
  decide

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第四十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_933d4736365f_40 := reached 20170101
theorem rule_933d4736365f_40 (d : Nat) (h : check_933d4736365f_40 d) (later : Nat) (le : d ≤ later) :
    check_933d4736365f_40 later := reached_later h le
example : ¬ check_933d4736365f_40 20161231 ∧ check_933d4736365f_40 20170101 := by
  unfold check_933d4736365f_40 reached
  decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第四十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ff3dfd51d73_45 := reached 20180301
theorem rule_0ff3dfd51d73_45 (d : Nat) (h : check_0ff3dfd51d73_45 d) (later : Nat) (le : d ≤ later) :
    check_0ff3dfd51d73_45 later := reached_later h le
example : ¬ check_0ff3dfd51d73_45 20180228 ∧ check_0ff3dfd51d73_45 20180301 := by
  unfold check_0ff3dfd51d73_45 reached
  decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第九十四条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01a9c73ee46d_94 := reached 20230501
theorem rule_01a9c73ee46d_94 (d : Nat) (h : check_01a9c73ee46d_94 d) (later : Nat) (le : d ≤ later) :
    check_01a9c73ee46d_94 later := reached_later h le
example : ¬ check_01a9c73ee46d_94 20230430 ∧ check_01a9c73ee46d_94 20230501 := by
  unfold check_01a9c73ee46d_94 reached
  decide

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04dab6aed38c_35 (published day : Nat) := reached published day
theorem rule_04dab6aed38c_35 (published d later : Nat) (h : check_04dab6aed38c_35 published d) (le : d ≤ later) :
    check_04dab6aed38c_35 published later := reached_later h le
example : ¬ check_04dab6aed38c_35 20240229 20240228 := by
  unfold check_04dab6aed38c_35 reached
  decide
example : check_04dab6aed38c_35 20240229 20240229 ∧ check_04dab6aed38c_35 20240229 20240301 := by
  unfold check_04dab6aed38c_35 reached
  decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第六十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3534dd3b7ce_60 := reached 20130101
theorem rule_e3534dd3b7ce_60 (d : Nat) (h : check_e3534dd3b7ce_60 d) (later : Nat) (le : d ≤ later) :
    check_e3534dd3b7ce_60 later := reached_later h le
example : ¬ check_e3534dd3b7ce_60 20121231 ∧ check_e3534dd3b7ce_60 20130101 := by
  unfold check_e3534dd3b7ce_60 reached
  decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十九条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb938474e9d3_39 := reached 20130101
theorem rule_cb938474e9d3_39 (d : Nat) (h : check_cb938474e9d3_39 d) (later : Nat) (le : d ≤ later) :
    check_cb938474e9d3_39 later := reached_later h le
example : ¬ check_cb938474e9d3_39 20121231 ∧ check_cb938474e9d3_39 20130101 := by
  unfold check_cb938474e9d3_39 reached
  decide

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十八条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5104edbc44a2_18 := reached 20220501
theorem rule_5104edbc44a2_18 (d : Nat) (h : check_5104edbc44a2_18 d) (later : Nat) (le : d ≤ later) :
    check_5104edbc44a2_18 later := reached_later h le
example : ¬ check_5104edbc44a2_18 20220430 ∧ check_5104edbc44a2_18 20220501 := by
  unfold check_5104edbc44a2_18 reached
  decide

end LocalLaw.Supplement
