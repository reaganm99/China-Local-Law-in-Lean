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

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第七十一条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adf5ac18c003_71 := reached 20180801
theorem rule_adf5ac18c003_71 (d : Nat) (h : check_adf5ac18c003_71 d) (later : Nat) (le : d ≤ later) :
    check_adf5ac18c003_71 later := reached_later h le
example : ¬ check_adf5ac18c003_71 20180731 ∧ check_adf5ac18c003_71 20180801 := by
  unfold check_adf5ac18c003_71 reached
  decide

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第四十一条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c211ec5f449d_41 := reached 20010701
theorem rule_c211ec5f449d_41 (d : Nat) (h : check_c211ec5f449d_41 d) (later : Nat) (le : d ≤ later) :
    check_c211ec5f449d_41 later := reached_later h le
example : ¬ check_c211ec5f449d_41 20010630 ∧ check_c211ec5f449d_41 20010701 := by
  unfold check_c211ec5f449d_41 reached
  decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第八十七条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdb5285a6d90_87 := reached 20230501
theorem rule_fdb5285a6d90_87 (d : Nat) (h : check_fdb5285a6d90_87 d) (later : Nat) (le : d ≤ later) :
    check_fdb5285a6d90_87 later := reached_later h le
example : ¬ check_fdb5285a6d90_87 20230430 ∧ check_fdb5285a6d90_87 20230501 := by
  unfold check_fdb5285a6d90_87 reached
  decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第六十五条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c0c2b241c1d_65 := reached 20120701
theorem rule_6c0c2b241c1d_65 (d : Nat) (h : check_6c0c2b241c1d_65 d) (later : Nat) (le : d ≤ later) :
    check_6c0c2b241c1d_65 later := reached_later h le
example : ¬ check_6c0c2b241c1d_65 20120630 ∧ check_6c0c2b241c1d_65 20120701 := by
  unfold check_6c0c2b241c1d_65 reached
  decide

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第五十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3e718aa6b43_50 := reached 20210101
theorem rule_f3e718aa6b43_50 (d : Nat) (h : check_f3e718aa6b43_50 d) (later : Nat) (le : d ≤ later) :
    check_f3e718aa6b43_50 later := reached_later h le
example : ¬ check_f3e718aa6b43_50 20201231 ∧ check_f3e718aa6b43_50 20210101 := by
  unfold check_f3e718aa6b43_50 reached
  decide

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第二十四条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67a330f6da48_24 := reached 20031201
theorem rule_67a330f6da48_24 (d : Nat) (h : check_67a330f6da48_24 d) (later : Nat) (le : d ≤ later) :
    check_67a330f6da48_24 later := reached_later h le
example : ¬ check_67a330f6da48_24 20031130 ∧ check_67a330f6da48_24 20031201 := by
  unfold check_67a330f6da48_24 reached
  decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第六十四条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d1b19d5a5cd_64 := reached 20160601
theorem rule_2d1b19d5a5cd_64 (d : Nat) (h : check_2d1b19d5a5cd_64 d) (later : Nat) (le : d ≤ later) :
    check_2d1b19d5a5cd_64 later := reached_later h le
example : ¬ check_2d1b19d5a5cd_64 20160531 ∧ check_2d1b19d5a5cd_64 20160601 := by
  unfold check_2d1b19d5a5cd_64 reached
  decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第六十七条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_583625fa1c80_67 := reached 20230601
theorem rule_583625fa1c80_67 (d : Nat) (h : check_583625fa1c80_67 d) (later : Nat) (le : d ≤ later) :
    check_583625fa1c80_67 later := reached_later h le
example : ¬ check_583625fa1c80_67 20230531 ∧ check_583625fa1c80_67 20230601 := by
  unfold check_583625fa1c80_67 reached
  decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第四十六条（节选）　本条例自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75b813b18933_46 := reached 20060801
theorem rule_75b813b18933_46 (d : Nat) (h : check_75b813b18933_46 d) (later : Nat) (le : d ≤ later) :
    check_75b813b18933_46 later := reached_later h le
example : ¬ check_75b813b18933_46 20060731 ∧ check_75b813b18933_46 20060801 := by
  unfold check_75b813b18933_46 reached
  decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第六十三条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_277a9dd402aa_63 := reached 20170601
theorem rule_277a9dd402aa_63 (d : Nat) (h : check_277a9dd402aa_63 d) (later : Nat) (le : d ≤ later) :
    check_277a9dd402aa_63 later := reached_later h le
example : ¬ check_277a9dd402aa_63 20170531 ∧ check_277a9dd402aa_63 20170601 := by
  unfold check_277a9dd402aa_63 reached
  decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十九条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38bfce2b8504_59 := reached 20100601
theorem rule_38bfce2b8504_59 (d : Nat) (h : check_38bfce2b8504_59 d) (later : Nat) (le : d ≤ later) :
    check_38bfce2b8504_59 later := reached_later h le
example : ¬ check_38bfce2b8504_59 20100531 ∧ check_38bfce2b8504_59 20100601 := by
  unfold check_38bfce2b8504_59 reached
  decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第四十一条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de93a6ce8d7a_41 := reached 20011001
theorem rule_de93a6ce8d7a_41 (d : Nat) (h : check_de93a6ce8d7a_41 d) (later : Nat) (le : d ≤ later) :
    check_de93a6ce8d7a_41 later := reached_later h le
example : ¬ check_de93a6ce8d7a_41 20010930 ∧ check_de93a6ce8d7a_41 20011001 := by
  unfold check_de93a6ce8d7a_41 reached
  decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第四十五条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c208b48f7dc5_45 := reached 20070101
theorem rule_c208b48f7dc5_45 (d : Nat) (h : check_c208b48f7dc5_45 d) (later : Nat) (le : d ≤ later) :
    check_c208b48f7dc5_45 later := reached_later h le
example : ¬ check_c208b48f7dc5_45 20061231 ∧ check_c208b48f7dc5_45 20070101 := by
  unfold check_c208b48f7dc5_45 reached
  decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第二十六条（节选）　本规定自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d530027a2df_26 := reached 20060301
theorem rule_4d530027a2df_26 (d : Nat) (h : check_4d530027a2df_26 d) (later : Nat) (le : d ≤ later) :
    check_4d530027a2df_26 later := reached_later h le
example : ¬ check_4d530027a2df_26 20060228 ∧ check_4d530027a2df_26 20060301 := by
  unfold check_4d530027a2df_26 reached
  decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第五十条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_411d801f030f_50 := reached 20230301
theorem rule_411d801f030f_50 (d : Nat) (h : check_411d801f030f_50 d) (later : Nat) (le : d ≤ later) :
    check_411d801f030f_50 later := reached_later h le
example : ¬ check_411d801f030f_50 20230228 ∧ check_411d801f030f_50 20230301 := by
  unfold check_411d801f030f_50 reached
  decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第六十条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58f8394d5e5b_60 := reached 20190301
theorem rule_58f8394d5e5b_60 (d : Nat) (h : check_58f8394d5e5b_60 d) (later : Nat) (le : d ≤ later) :
    check_58f8394d5e5b_60 later := reached_later h le
example : ¬ check_58f8394d5e5b_60 20190228 ∧ check_58f8394d5e5b_60 20190301 := by
  unfold check_58f8394d5e5b_60 reached
  decide

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5dd9a29fb18_25 (published day : Nat) := reached published day
theorem rule_f5dd9a29fb18_25 (published d later : Nat) (h : check_f5dd9a29fb18_25 published d) (le : d ≤ later) :
    check_f5dd9a29fb18_25 published later := reached_later h le
example : ¬ check_f5dd9a29fb18_25 20240229 20240228 := by
  unfold check_f5dd9a29fb18_25 reached
  decide
example : check_f5dd9a29fb18_25 20240229 20240229 ∧ check_f5dd9a29fb18_25 20240229 20240301 := by
  unfold check_f5dd9a29fb18_25 reached
  decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第五十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c19bf90261c5_54 := reached 20250101
theorem rule_c19bf90261c5_54 (d : Nat) (h : check_c19bf90261c5_54 d) (later : Nat) (le : d ≤ later) :
    check_c19bf90261c5_54 later := reached_later h le
example : ¬ check_c19bf90261c5_54 20241231 ∧ check_c19bf90261c5_54 20250101 := by
  unfold check_c19bf90261c5_54 reached
  decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第四十二条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48608b8dc31b_42 := reached 20250501
theorem rule_48608b8dc31b_42 (d : Nat) (h : check_48608b8dc31b_42 d) (later : Nat) (le : d ≤ later) :
    check_48608b8dc31b_42 later := reached_later h le
example : ¬ check_48608b8dc31b_42 20250430 ∧ check_48608b8dc31b_42 20250501 := by
  unfold check_48608b8dc31b_42 reached
  decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第五十五条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba9e1a2068c9_55 := reached 20090501
theorem rule_ba9e1a2068c9_55 (d : Nat) (h : check_ba9e1a2068c9_55 d) (later : Nat) (le : d ≤ later) :
    check_ba9e1a2068c9_55 later := reached_later h le
example : ¬ check_ba9e1a2068c9_55 20090430 ∧ check_ba9e1a2068c9_55 20090501 := by
  unfold check_ba9e1a2068c9_55 reached
  decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第七十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_baea46f1855e_73 := reached 20200801
theorem rule_baea46f1855e_73 (d : Nat) (h : check_baea46f1855e_73 d) (later : Nat) (le : d ≤ later) :
    check_baea46f1855e_73 later := reached_later h le
example : ¬ check_baea46f1855e_73 20200731 ∧ check_baea46f1855e_73 20200801 := by
  unfold check_baea46f1855e_73 reached
  decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第五十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f073d67d341c_53 := reached 20220101
theorem rule_f073d67d341c_53 (d : Nat) (h : check_f073d67d341c_53 d) (later : Nat) (le : d ≤ later) :
    check_f073d67d341c_53 later := reached_later h le
example : ¬ check_f073d67d341c_53 20211231 ∧ check_f073d67d341c_53 20220101 := by
  unfold check_f073d67d341c_53 reached
  decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四十七条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_949201351e5f_47 := reached 20100301
theorem rule_949201351e5f_47 (d : Nat) (h : check_949201351e5f_47 d) (later : Nat) (le : d ≤ later) :
    check_949201351e5f_47 later := reached_later h le
example : ¬ check_949201351e5f_47 20100228 ∧ check_949201351e5f_47 20100301 := by
  unfold check_949201351e5f_47 reached
  decide

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第五十二条（节选）　本条例自2019年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8e4ccbfedfb_52 := reached 20190305
theorem rule_f8e4ccbfedfb_52 (d : Nat) (h : check_f8e4ccbfedfb_52 d) (later : Nat) (le : d ≤ later) :
    check_f8e4ccbfedfb_52 later := reached_later h le
example : ¬ check_f8e4ccbfedfb_52 20190304 ∧ check_f8e4ccbfedfb_52 20190305 := by
  unfold check_f8e4ccbfedfb_52 reached
  decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第四十一条（节选）　本条例自2020年5月19日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59f5b49100cd_41 := reached 20200519
theorem rule_59f5b49100cd_41 (d : Nat) (h : check_59f5b49100cd_41 d) (later : Nat) (le : d ≤ later) :
    check_59f5b49100cd_41 later := reached_later h le
example : ¬ check_59f5b49100cd_41 20200518 ∧ check_59f5b49100cd_41 20200519 := by
  unfold check_59f5b49100cd_41 reached
  decide

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第四十条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_494774c1e335_40 := reached 20110801
theorem rule_494774c1e335_40 (d : Nat) (h : check_494774c1e335_40 d) (later : Nat) (le : d ≤ later) :
    check_494774c1e335_40 later := reached_later h le
example : ¬ check_494774c1e335_40 20110731 ∧ check_494774c1e335_40 20110801 := by
  unfold check_494774c1e335_40 reached
  decide

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第六十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd04728146cd_61 := reached 20170101
theorem rule_cd04728146cd_61 (d : Nat) (h : check_cd04728146cd_61 d) (later : Nat) (le : d ≤ later) :
    check_cd04728146cd_61 later := reached_later h le
example : ¬ check_cd04728146cd_61 20161231 ∧ check_cd04728146cd_61 20170101 := by
  unfold check_cd04728146cd_61 reached
  decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第六十六条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_163d6b0a7b41_66 := reached 20210801
theorem rule_163d6b0a7b41_66 (d : Nat) (h : check_163d6b0a7b41_66 d) (later : Nat) (le : d ≤ later) :
    check_163d6b0a7b41_66 later := reached_later h le
example : ¬ check_163d6b0a7b41_66 20210731 ∧ check_163d6b0a7b41_66 20210801 := by
  unfold check_163d6b0a7b41_66 reached
  decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第四十三条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4502911af3b_43 := reached 20101001
theorem rule_e4502911af3b_43 (d : Nat) (h : check_e4502911af3b_43 d) (later : Nat) (le : d ≤ later) :
    check_e4502911af3b_43 later := reached_later h le
example : ¬ check_e4502911af3b_43 20100930 ∧ check_e4502911af3b_43 20101001 := by
  unfold check_e4502911af3b_43 reached
  decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第五十六条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11af47361a40_56 := reached 20210501
theorem rule_11af47361a40_56 (d : Nat) (h : check_11af47361a40_56 d) (later : Nat) (le : d ≤ later) :
    check_11af47361a40_56 later := reached_later h le
example : ¬ check_11af47361a40_56 20210430 ∧ check_11af47361a40_56 20210501 := by
  unfold check_11af47361a40_56 reached
  decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第七十二条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ff0fc08b1af_72 := reached 20150901
theorem rule_0ff0fc08b1af_72 (d : Nat) (h : check_0ff0fc08b1af_72 d) (later : Nat) (le : d ≤ later) :
    check_0ff0fc08b1af_72 later := reached_later h le
example : ¬ check_0ff0fc08b1af_72 20150831 ∧ check_0ff0fc08b1af_72 20150901 := by
  unfold check_0ff0fc08b1af_72 reached
  decide

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第四十六条（节选）　本条例自2020年6月14日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dd445fd9ce9_46 := reached 20200614
theorem rule_9dd445fd9ce9_46 (d : Nat) (h : check_9dd445fd9ce9_46 d) (later : Nat) (le : d ≤ later) :
    check_9dd445fd9ce9_46 later := reached_later h le
example : ¬ check_9dd445fd9ce9_46 20200613 ∧ check_9dd445fd9ce9_46 20200614 := by
  unfold check_9dd445fd9ce9_46 reached
  decide

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第二十六条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1699a8a9a1bc_26 := reached 20190601
theorem rule_1699a8a9a1bc_26 (d : Nat) (h : check_1699a8a9a1bc_26 d) (later : Nat) (le : d ≤ later) :
    check_1699a8a9a1bc_26 later := reached_later h le
example : ¬ check_1699a8a9a1bc_26 20190531 ∧ check_1699a8a9a1bc_26 20190601 := by
  unfold check_1699a8a9a1bc_26 reached
  decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第六十三条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e42d22ba14c_63 := reached 20190901
theorem rule_9e42d22ba14c_63 (d : Nat) (h : check_9e42d22ba14c_63 d) (later : Nat) (le : d ≤ later) :
    check_9e42d22ba14c_63 later := reached_later h le
example : ¬ check_9e42d22ba14c_63 20190831 ∧ check_9e42d22ba14c_63 20190901 := by
  unfold check_9e42d22ba14c_63 reached
  decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第六十五条（节选）　本条例自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_899c1a097606_65 := reached 20220201
theorem rule_899c1a097606_65 (d : Nat) (h : check_899c1a097606_65 d) (later : Nat) (le : d ≤ later) :
    check_899c1a097606_65 later := reached_later h le
example : ¬ check_899c1a097606_65 20220131 ∧ check_899c1a097606_65 20220201 := by
  unfold check_899c1a097606_65 reached
  decide

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第七十五条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db966d46a0bc_75 := reached 20230101
theorem rule_db966d46a0bc_75 (d : Nat) (h : check_db966d46a0bc_75 d) (later : Nat) (le : d ≤ later) :
    check_db966d46a0bc_75 later := reached_later h le
example : ¬ check_db966d46a0bc_75 20221231 ∧ check_db966d46a0bc_75 20230101 := by
  unfold check_db966d46a0bc_75 reached
  decide

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第七十四条（节选）　本条例自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89eadd110cc4_74 := reached 20220201
theorem rule_89eadd110cc4_74 (d : Nat) (h : check_89eadd110cc4_74 d) (later : Nat) (le : d ≤ later) :
    check_89eadd110cc4_74 later := reached_later h le
example : ¬ check_89eadd110cc4_74 20220131 ∧ check_89eadd110cc4_74 20220201 := by
  unfold check_89eadd110cc4_74 reached
  decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第三十七条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94962c93f18d_37 := reached 20111001
theorem rule_94962c93f18d_37 (d : Nat) (h : check_94962c93f18d_37 d) (later : Nat) (le : d ≤ later) :
    check_94962c93f18d_37 later := reached_later h le
example : ¬ check_94962c93f18d_37 20110930 ∧ check_94962c93f18d_37 20111001 := by
  unfold check_94962c93f18d_37 reached
  decide

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三十七条（节选）　本条例自2012年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c39d13e45bf_37 := reached 20120401
theorem rule_1c39d13e45bf_37 (d : Nat) (h : check_1c39d13e45bf_37 d) (later : Nat) (le : d ≤ later) :
    check_1c39d13e45bf_37 later := reached_later h le
example : ¬ check_1c39d13e45bf_37 20120331 ∧ check_1c39d13e45bf_37 20120401 := by
  unfold check_1c39d13e45bf_37 reached
  decide

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五十五条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1449a441bb63_55 := reached 20230301
theorem rule_1449a441bb63_55 (d : Nat) (h : check_1449a441bb63_55 d) (later : Nat) (le : d ≤ later) :
    check_1449a441bb63_55 later := reached_later h le
example : ¬ check_1449a441bb63_55 20230228 ∧ check_1449a441bb63_55 20230301 := by
  unfold check_1449a441bb63_55 reached
  decide

end LocalLaw.Supplement
