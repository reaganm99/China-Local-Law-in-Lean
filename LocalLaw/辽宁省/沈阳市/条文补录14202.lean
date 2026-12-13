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

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第三十七条（节选）　本条例自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cdd50cb917f6_37 := reached 20090901
theorem rule_cdd50cb917f6_37 (d : Nat) (h : check_cdd50cb917f6_37 d) (later : Nat) (le : d ≤ later) :
    check_cdd50cb917f6_37 later := reached_later h le
example : ¬ check_cdd50cb917f6_37 20090831 ∧ check_cdd50cb917f6_37 20090901 := by
  unfold check_cdd50cb917f6_37 reached
  decide

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三十六条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f77d31f0e78_36 := reached 20120101
theorem rule_2f77d31f0e78_36 (d : Nat) (h : check_2f77d31f0e78_36 d) (later : Nat) (le : d ≤ later) :
    check_2f77d31f0e78_36 later := reached_later h le
example : ¬ check_2f77d31f0e78_36 20111231 ∧ check_2f77d31f0e78_36 20120101 := by
  unfold check_2f77d31f0e78_36 reached
  decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第四十二条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ea5e7686920_42 := reached 20040101
theorem rule_6ea5e7686920_42 (d : Nat) (h : check_6ea5e7686920_42 d) (later : Nat) (le : d ≤ later) :
    check_6ea5e7686920_42 later := reached_later h le
example : ¬ check_6ea5e7686920_42 20031231 ∧ check_6ea5e7686920_42 20040101 := by
  unfold check_6ea5e7686920_42 reached
  decide

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第四十条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47043b4c55d2_40 := reached 20120101
theorem rule_47043b4c55d2_40 (d : Nat) (h : check_47043b4c55d2_40 d) (later : Nat) (le : d ≤ later) :
    check_47043b4c55d2_40 later := reached_later h le
example : ¬ check_47043b4c55d2_40 20111231 ∧ check_47043b4c55d2_40 20120101 := by
  unfold check_47043b4c55d2_40 reached
  decide

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十七条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2642e249346_27 := reached 20140301
theorem rule_e2642e249346_27 (d : Nat) (h : check_e2642e249346_27 d) (later : Nat) (le : d ≤ later) :
    check_e2642e249346_27 later := reached_later h le
example : ¬ check_e2642e249346_27 20140228 ∧ check_e2642e249346_27 20140301 := by
  unfold check_e2642e249346_27 reached
  decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第四十四条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dd93ce1ee1b_44 := reached 20050501
theorem rule_1dd93ce1ee1b_44 (d : Nat) (h : check_1dd93ce1ee1b_44 d) (later : Nat) (le : d ≤ later) :
    check_1dd93ce1ee1b_44 later := reached_later h le
example : ¬ check_1dd93ce1ee1b_44 20050430 ∧ check_1dd93ce1ee1b_44 20050501 := by
  unfold check_1dd93ce1ee1b_44 reached
  decide

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第二十四条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c11c48ceb4c5_24 := reached 20110501
theorem rule_c11c48ceb4c5_24 (d : Nat) (h : check_c11c48ceb4c5_24 d) (later : Nat) (le : d ≤ later) :
    check_c11c48ceb4c5_24 later := reached_later h le
example : ¬ check_c11c48ceb4c5_24 20110430 ∧ check_c11c48ceb4c5_24 20110501 := by
  unfold check_c11c48ceb4c5_24 reached
  decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第三十九条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66861cdfde92_39 := reached 20120101
theorem rule_66861cdfde92_39 (d : Nat) (h : check_66861cdfde92_39 d) (later : Nat) (le : d ≤ later) :
    check_66861cdfde92_39 later := reached_later h le
example : ¬ check_66861cdfde92_39 20111231 ∧ check_66861cdfde92_39 20120101 := by
  unfold check_66861cdfde92_39 reached
  decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第二十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bf5821a4a0a_26 := reached 20170101
theorem rule_3bf5821a4a0a_26 (d : Nat) (h : check_3bf5821a4a0a_26 d) (later : Nat) (le : d ≤ later) :
    check_3bf5821a4a0a_26 later := reached_later h le
example : ¬ check_3bf5821a4a0a_26 20161231 ∧ check_3bf5821a4a0a_26 20170101 := by
  unfold check_3bf5821a4a0a_26 reached
  decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十七条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbc36c1f145c_77 := reached 20250501
theorem rule_cbc36c1f145c_77 (d : Nat) (h : check_cbc36c1f145c_77 d) (later : Nat) (le : d ≤ later) :
    check_cbc36c1f145c_77 later := reached_later h le
example : ¬ check_cbc36c1f145c_77 20250430 ∧ check_cbc36c1f145c_77 20250501 := by
  unfold check_cbc36c1f145c_77 reached
  decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第三十五条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4657d5ccd5d_35 := reached 20170101
theorem rule_e4657d5ccd5d_35 (d : Nat) (h : check_e4657d5ccd5d_35 d) (later : Nat) (le : d ≤ later) :
    check_e4657d5ccd5d_35 later := reached_later h le
example : ¬ check_e4657d5ccd5d_35 20161231 ∧ check_e4657d5ccd5d_35 20170101 := by
  unfold check_e4657d5ccd5d_35 reached
  decide

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第二十一条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aec289d514b4_21 := reached 19961001
theorem rule_aec289d514b4_21 (d : Nat) (h : check_aec289d514b4_21 d) (later : Nat) (le : d ≤ later) :
    check_aec289d514b4_21 later := reached_later h le
example : ¬ check_aec289d514b4_21 19960930 ∧ check_aec289d514b4_21 19961001 := by
  unfold check_aec289d514b4_21 reached
  decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第二十二条（节选）　本条例自2005年11月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37542dca459f_22 := reached 20051115
theorem rule_37542dca459f_22 (d : Nat) (h : check_37542dca459f_22 d) (later : Nat) (le : d ≤ later) :
    check_37542dca459f_22 later := reached_later h le
example : ¬ check_37542dca459f_22 20051114 ∧ check_37542dca459f_22 20051115 := by
  unfold check_37542dca459f_22 reached
  decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第五十四条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cf88e5d32b3_54 := reached 20180101
theorem rule_7cf88e5d32b3_54 (d : Nat) (h : check_7cf88e5d32b3_54 d) (later : Nat) (le : d ≤ later) :
    check_7cf88e5d32b3_54 later := reached_later h le
example : ¬ check_7cf88e5d32b3_54 20171231 ∧ check_7cf88e5d32b3_54 20180101 := by
  unfold check_7cf88e5d32b3_54 reached
  decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第四十三条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b41a35a9a30_43 := reached 20110801
theorem rule_3b41a35a9a30_43 (d : Nat) (h : check_3b41a35a9a30_43 d) (later : Nat) (le : d ≤ later) :
    check_3b41a35a9a30_43 later := reached_later h le
example : ¬ check_3b41a35a9a30_43 20110731 ∧ check_3b41a35a9a30_43 20110801 := by
  unfold check_3b41a35a9a30_43 reached
  decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第五十一条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2495461dbe2_51 := reached 20160101
theorem rule_d2495461dbe2_51 (d : Nat) (h : check_d2495461dbe2_51 d) (later : Nat) (le : d ≤ later) :
    check_d2495461dbe2_51 later := reached_later h le
example : ¬ check_d2495461dbe2_51 20151231 ∧ check_d2495461dbe2_51 20160101 := by
  unfold check_d2495461dbe2_51 reached
  decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第七十条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f130a0cf90e_70 := reached 20120101
theorem rule_2f130a0cf90e_70 (d : Nat) (h : check_2f130a0cf90e_70 d) (later : Nat) (le : d ≤ later) :
    check_2f130a0cf90e_70 later := reached_later h le
example : ¬ check_2f130a0cf90e_70 20111231 ∧ check_2f130a0cf90e_70 20120101 := by
  unfold check_2f130a0cf90e_70 reached
  decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第二十七条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60221131462e_27 := reached 20071201
theorem rule_60221131462e_27 (d : Nat) (h : check_60221131462e_27 d) (later : Nat) (le : d ≤ later) :
    check_60221131462e_27 later := reached_later h le
example : ¬ check_60221131462e_27 20071130 ∧ check_60221131462e_27 20071201 := by
  unfold check_60221131462e_27 reached
  decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第五十二条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1efe5e31b9a_52 := reached 20230901
theorem rule_a1efe5e31b9a_52 (d : Nat) (h : check_a1efe5e31b9a_52 d) (later : Nat) (le : d ≤ later) :
    check_a1efe5e31b9a_52 later := reached_later h le
example : ¬ check_a1efe5e31b9a_52 20230831 ∧ check_a1efe5e31b9a_52 20230901 := by
  unfold check_a1efe5e31b9a_52 reached
  decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第四十六条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_986a460e49dd_46 := reached 20031201
theorem rule_986a460e49dd_46 (d : Nat) (h : check_986a460e49dd_46 d) (later : Nat) (le : d ≤ later) :
    check_986a460e49dd_46 later := reached_later h le
example : ¬ check_986a460e49dd_46 20031130 ∧ check_986a460e49dd_46 20031201 := by
  unfold check_986a460e49dd_46 reached
  decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第五十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98dd6e7f29af_57 := reached 20200101
theorem rule_98dd6e7f29af_57 (d : Nat) (h : check_98dd6e7f29af_57 d) (later : Nat) (le : d ≤ later) :
    check_98dd6e7f29af_57 later := reached_later h le
example : ¬ check_98dd6e7f29af_57 20191231 ∧ check_98dd6e7f29af_57 20200101 := by
  unfold check_98dd6e7f29af_57 reached
  decide

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第二十二条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c9e04c59817_22 := reached 20151001
theorem rule_6c9e04c59817_22 (d : Nat) (h : check_6c9e04c59817_22 d) (later : Nat) (le : d ≤ later) :
    check_6c9e04c59817_22 later := reached_later h le
example : ¬ check_6c9e04c59817_22 20150930 ∧ check_6c9e04c59817_22 20151001 := by
  unfold check_6c9e04c59817_22 reached
  decide

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cc8d1f1f843_38 := reached 20150101
theorem rule_7cc8d1f1f843_38 (d : Nat) (h : check_7cc8d1f1f843_38 d) (later : Nat) (le : d ≤ later) :
    check_7cc8d1f1f843_38 later := reached_later h le
example : ¬ check_7cc8d1f1f843_38 20141231 ∧ check_7cc8d1f1f843_38 20150101 := by
  unfold check_7cc8d1f1f843_38 reached
  decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第二十八条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e37fe7aefd50_28 := reached 20120901
theorem rule_e37fe7aefd50_28 (d : Nat) (h : check_e37fe7aefd50_28 d) (later : Nat) (le : d ≤ later) :
    check_e37fe7aefd50_28 later := reached_later h le
example : ¬ check_e37fe7aefd50_28 20120831 ∧ check_e37fe7aefd50_28 20120901 := by
  unfold check_e37fe7aefd50_28 reached
  decide

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第二十四条（节选）　本条例自2005年11月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe5935cf430c_24 := reached 20051115
theorem rule_fe5935cf430c_24 (d : Nat) (h : check_fe5935cf430c_24 d) (later : Nat) (le : d ≤ later) :
    check_fe5935cf430c_24 later := reached_later h le
example : ¬ check_fe5935cf430c_24 20051114 ∧ check_fe5935cf430c_24 20051115 := by
  unfold check_fe5935cf430c_24 reached
  decide

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三十八条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0fc2a046ba2_38 := reached 20201001
theorem rule_b0fc2a046ba2_38 (d : Nat) (h : check_b0fc2a046ba2_38 d) (later : Nat) (le : d ≤ later) :
    check_b0fc2a046ba2_38 later := reached_later h le
example : ¬ check_b0fc2a046ba2_38 20200930 ∧ check_b0fc2a046ba2_38 20201001 := by
  unfold check_b0fc2a046ba2_38 reached
  decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第三十六条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61f5ef844891_36 := reached 20030701
theorem rule_61f5ef844891_36 (d : Nat) (h : check_61f5ef844891_36 d) (later : Nat) (le : d ≤ later) :
    check_61f5ef844891_36 later := reached_later h le
example : ¬ check_61f5ef844891_36 20030630 ∧ check_61f5ef844891_36 20030701 := by
  unfold check_61f5ef844891_36 reached
  decide

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第二十一条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93e1e9685eff_21 := reached 20040301
theorem rule_93e1e9685eff_21 (d : Nat) (h : check_93e1e9685eff_21 d) (later : Nat) (le : d ≤ later) :
    check_93e1e9685eff_21 later := reached_later h le
example : ¬ check_93e1e9685eff_21 20040229 ∧ check_93e1e9685eff_21 20040301 := by
  unfold check_93e1e9685eff_21 reached
  decide

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第四十一条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d4d502c67ce_41 := reached 20200501
theorem rule_4d4d502c67ce_41 (d : Nat) (h : check_4d4d502c67ce_41 d) (later : Nat) (le : d ≤ later) :
    check_4d4d502c67ce_41 later := reached_later h le
example : ¬ check_4d4d502c67ce_41 20200430 ∧ check_4d4d502c67ce_41 20200501 := by
  unfold check_4d4d502c67ce_41 reached
  decide

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第三十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea5a2d1917e1_31 := reached 20210101
theorem rule_ea5a2d1917e1_31 (d : Nat) (h : check_ea5a2d1917e1_31 d) (later : Nat) (le : d ≤ later) :
    check_ea5a2d1917e1_31 later := reached_later h le
example : ¬ check_ea5a2d1917e1_31 20201231 ∧ check_ea5a2d1917e1_31 20210101 := by
  unfold check_ea5a2d1917e1_31 reached
  decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第三十五条（节选）　本条例自1996年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f70145dd7620_35 := reached 19960701
theorem rule_f70145dd7620_35 (d : Nat) (h : check_f70145dd7620_35 d) (later : Nat) (le : d ≤ later) :
    check_f70145dd7620_35 later := reached_later h le
example : ¬ check_f70145dd7620_35 19960630 ∧ check_f70145dd7620_35 19960701 := by
  unfold check_f70145dd7620_35 reached
  decide

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第三十一条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8507bae058c_31 := reached 20140501
theorem rule_b8507bae058c_31 (d : Nat) (h : check_b8507bae058c_31 d) (later : Nat) (le : d ≤ later) :
    check_b8507bae058c_31 later := reached_later h le
example : ¬ check_b8507bae058c_31 20140430 ∧ check_b8507bae058c_31 20140501 := by
  unfold check_b8507bae058c_31 reached
  decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第四十四条（节选）　本条例自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bc4ec1029c8_44 := reached 20111101
theorem rule_8bc4ec1029c8_44 (d : Nat) (h : check_8bc4ec1029c8_44 d) (later : Nat) (le : d ≤ later) :
    check_8bc4ec1029c8_44 later := reached_later h le
example : ¬ check_8bc4ec1029c8_44 20111031 ∧ check_8bc4ec1029c8_44 20111101 := by
  unfold check_8bc4ec1029c8_44 reached
  decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第三十九条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55810b30d087_39 := reached 20090301
theorem rule_55810b30d087_39 (d : Nat) (h : check_55810b30d087_39 d) (later : Nat) (le : d ≤ later) :
    check_55810b30d087_39 later := reached_later h le
example : ¬ check_55810b30d087_39 20090228 ∧ check_55810b30d087_39 20090301 := by
  unfold check_55810b30d087_39 reached
  decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第六十四条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f52b376657da_64 := reached 20211101
theorem rule_f52b376657da_64 (d : Nat) (h : check_f52b376657da_64 d) (later : Nat) (le : d ≤ later) :
    check_f52b376657da_64 later := reached_later h le
example : ¬ check_f52b376657da_64 20211031 ∧ check_f52b376657da_64 20211101 := by
  unfold check_f52b376657da_64 reached
  decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第三十三条（节选）　本条例自2020年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72b2a6ac4a80_33 := reached 20200101
theorem rule_72b2a6ac4a80_33 (d : Nat) (h : check_72b2a6ac4a80_33 d) (later : Nat) (le : d ≤ later) :
    check_72b2a6ac4a80_33 later := reached_later h le
example : ¬ check_72b2a6ac4a80_33 20191231 ∧ check_72b2a6ac4a80_33 20200101 := by
  unfold check_72b2a6ac4a80_33 reached
  decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第五十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81d0ef21968e_55 := reached 20190101
theorem rule_81d0ef21968e_55 (d : Nat) (h : check_81d0ef21968e_55 d) (later : Nat) (le : d ≤ later) :
    check_81d0ef21968e_55 later := reached_later h le
example : ¬ check_81d0ef21968e_55 20181231 ∧ check_81d0ef21968e_55 20190101 := by
  unfold check_81d0ef21968e_55 reached
  decide

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第三十三条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06c0477e609c_33 := reached 20160701
theorem rule_06c0477e609c_33 (d : Nat) (h : check_06c0477e609c_33 d) (later : Nat) (le : d ≤ later) :
    check_06c0477e609c_33 later := reached_later h le
example : ¬ check_06c0477e609c_33 20160630 ∧ check_06c0477e609c_33 20160701 := by
  unfold check_06c0477e609c_33 reached
  decide

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第四十二条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e39de1ad2ede_42 := reached 20260101
theorem rule_e39de1ad2ede_42 (d : Nat) (h : check_e39de1ad2ede_42 d) (later : Nat) (le : d ≤ later) :
    check_e39de1ad2ede_42 later := reached_later h le
example : ¬ check_e39de1ad2ede_42 20251231 ∧ check_e39de1ad2ede_42 20260101 := by
  unfold check_e39de1ad2ede_42 reached
  decide

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第四十二条（节选）　本条例自2000年6月18日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8911e70accc4_42 := reached 20000618
theorem rule_8911e70accc4_42 (d : Nat) (h : check_8911e70accc4_42 d) (later : Nat) (le : d ≤ later) :
    check_8911e70accc4_42 later := reached_later h le
example : ¬ check_8911e70accc4_42 20000617 ∧ check_8911e70accc4_42 20000618 := by
  unfold check_8911e70accc4_42 reached
  decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第三十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc8bf1ee6755_30 := reached 20220101
theorem rule_cc8bf1ee6755_30 (d : Nat) (h : check_cc8bf1ee6755_30 d) (later : Nat) (le : d ≤ later) :
    check_cc8bf1ee6755_30 later := reached_later h le
example : ¬ check_cc8bf1ee6755_30 20211231 ∧ check_cc8bf1ee6755_30 20220101 := by
  unfold check_cc8bf1ee6755_30 reached
  decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第四十条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4208d65eeef_40 := reached 20140101
theorem rule_b4208d65eeef_40 (d : Nat) (h : check_b4208d65eeef_40 d) (later : Nat) (le : d ≤ later) :
    check_b4208d65eeef_40 later := reached_later h le
example : ¬ check_b4208d65eeef_40 20131231 ∧ check_b4208d65eeef_40 20140101 := by
  unfold check_b4208d65eeef_40 reached
  decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第三十七条（节选）　本条例自2014年11月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb56fef7b0da_37 := reached 20141115
theorem rule_eb56fef7b0da_37 (d : Nat) (h : check_eb56fef7b0da_37 d) (later : Nat) (le : d ≤ later) :
    check_eb56fef7b0da_37 later := reached_later h le
example : ¬ check_eb56fef7b0da_37 20141114 ∧ check_eb56fef7b0da_37 20141115 := by
  unfold check_eb56fef7b0da_37 reached
  decide

end LocalLaw.Supplement
