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

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第四十六条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_200a2db448db_46 := reached 20180801
theorem rule_200a2db448db_46 (d : Nat) (h : check_200a2db448db_46 d) (later : Nat) (le : d ≤ later) :
    check_200a2db448db_46 later := reached_later h le
example : ¬ check_200a2db448db_46 20180731 ∧ check_200a2db448db_46 20180801 := by
  unfold check_200a2db448db_46 reached
  decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第五十二条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b8472ceeae1_52 := reached 20061001
theorem rule_5b8472ceeae1_52 (d : Nat) (h : check_5b8472ceeae1_52 d) (later : Nat) (le : d ≤ later) :
    check_5b8472ceeae1_52 later := reached_later h le
example : ¬ check_5b8472ceeae1_52 20060930 ∧ check_5b8472ceeae1_52 20061001 := by
  unfold check_5b8472ceeae1_52 reached
  decide

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fe493ce44e8_38 (published day : Nat) := reached published day
theorem rule_9fe493ce44e8_38 (published d later : Nat) (h : check_9fe493ce44e8_38 published d) (le : d ≤ later) :
    check_9fe493ce44e8_38 published later := reached_later h le
example : ¬ check_9fe493ce44e8_38 20240229 20240228 := by
  unfold check_9fe493ce44e8_38 reached
  decide
example : check_9fe493ce44e8_38 20240229 20240229 ∧ check_9fe493ce44e8_38 20240229 20240301 := by
  unfold check_9fe493ce44e8_38 reached
  decide

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第十八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a216cf20964_18 (published day : Nat) := reached published day
theorem rule_3a216cf20964_18 (published d later : Nat) (h : check_3a216cf20964_18 published d) (le : d ≤ later) :
    check_3a216cf20964_18 published later := reached_later h le
example : ¬ check_3a216cf20964_18 20240229 20240228 := by
  unfold check_3a216cf20964_18 reached
  decide
example : check_3a216cf20964_18 20240229 20240229 ∧ check_3a216cf20964_18 20240229 20240301 := by
  unfold check_3a216cf20964_18 reached
  decide

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37b178b023ed_39 (published day : Nat) := reached published day
theorem rule_37b178b023ed_39 (published d later : Nat) (h : check_37b178b023ed_39 published d) (le : d ≤ later) :
    check_37b178b023ed_39 published later := reached_later h le
example : ¬ check_37b178b023ed_39 20240229 20240228 := by
  unfold check_37b178b023ed_39 reached
  decide
example : check_37b178b023ed_39 20240229 20240229 ∧ check_37b178b023ed_39 20240229 20240301 := by
  unfold check_37b178b023ed_39 reached
  decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第七十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1021ec9d121_72 (published day : Nat) := reached published day
theorem rule_c1021ec9d121_72 (published d later : Nat) (h : check_c1021ec9d121_72 published d) (le : d ≤ later) :
    check_c1021ec9d121_72 published later := reached_later h le
example : ¬ check_c1021ec9d121_72 20240229 20240228 := by
  unfold check_c1021ec9d121_72 reached
  decide
example : check_c1021ec9d121_72 20240229 20240229 ∧ check_c1021ec9d121_72 20240229 20240301 := by
  unfold check_c1021ec9d121_72 reached
  decide

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7a4c312e6e7_47 (published day : Nat) := reached published day
theorem rule_d7a4c312e6e7_47 (published d later : Nat) (h : check_d7a4c312e6e7_47 published d) (le : d ≤ later) :
    check_d7a4c312e6e7_47 published later := reached_later h le
example : ¬ check_d7a4c312e6e7_47 20240229 20240228 := by
  unfold check_d7a4c312e6e7_47 reached
  decide
example : check_d7a4c312e6e7_47 20240229 20240229 ∧ check_d7a4c312e6e7_47 20240229 20240301 := by
  unfold check_d7a4c312e6e7_47 reached
  decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第三十二条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_487e52c86d28_32 := reached 20160301
theorem rule_487e52c86d28_32 (d : Nat) (h : check_487e52c86d28_32 d) (later : Nat) (le : d ≤ later) :
    check_487e52c86d28_32 later := reached_later h le
example : ¬ check_487e52c86d28_32 20160229 ∧ check_487e52c86d28_32 20160301 := by
  unfold check_487e52c86d28_32 reached
  decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c095083ca06_26 (published day : Nat) := reached published day
theorem rule_2c095083ca06_26 (published d later : Nat) (h : check_2c095083ca06_26 published d) (le : d ≤ later) :
    check_2c095083ca06_26 published later := reached_later h le
example : ¬ check_2c095083ca06_26 20240229 20240228 := by
  unfold check_2c095083ca06_26 reached
  decide
example : check_2c095083ca06_26 20240229 20240229 ∧ check_2c095083ca06_26 20240229 20240301 := by
  unfold check_2c095083ca06_26 reached
  decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第三十五条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b32ac3500a45_35 := reached 20120701
theorem rule_b32ac3500a45_35 (d : Nat) (h : check_b32ac3500a45_35 d) (later : Nat) (le : d ≤ later) :
    check_b32ac3500a45_35 later := reached_later h le
example : ¬ check_b32ac3500a45_35 20120630 ∧ check_b32ac3500a45_35 20120701 := by
  unfold check_b32ac3500a45_35 reached
  decide

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第四十二条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdc9dd0261d6_42 := reached 20080701
theorem rule_fdc9dd0261d6_42 (d : Nat) (h : check_fdc9dd0261d6_42 d) (later : Nat) (le : d ≤ later) :
    check_fdc9dd0261d6_42 later := reached_later h le
example : ¬ check_fdc9dd0261d6_42 20080630 ∧ check_fdc9dd0261d6_42 20080701 := by
  unfold check_fdc9dd0261d6_42 reached
  decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第六十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96651660d287_63 (published day : Nat) := reached published day
theorem rule_96651660d287_63 (published d later : Nat) (h : check_96651660d287_63 published d) (le : d ≤ later) :
    check_96651660d287_63 published later := reached_later h le
example : ¬ check_96651660d287_63 20240229 20240228 := by
  unfold check_96651660d287_63 reached
  decide
example : check_96651660d287_63 20240229 20240229 ∧ check_96651660d287_63 20240229 20240301 := by
  unfold check_96651660d287_63 reached
  decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第九十一条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f61218c63b89_91 := reached 20110301
theorem rule_f61218c63b89_91 (d : Nat) (h : check_f61218c63b89_91 d) (later : Nat) (le : d ≤ later) :
    check_f61218c63b89_91 later := reached_later h le
example : ¬ check_f61218c63b89_91 20110228 ∧ check_f61218c63b89_91 20110301 := by
  unfold check_f61218c63b89_91 reached
  decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第四十九条（节选）　本条例自2007年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5134dad0058b_49 := reached 20070201
theorem rule_5134dad0058b_49 (d : Nat) (h : check_5134dad0058b_49 d) (later : Nat) (le : d ≤ later) :
    check_5134dad0058b_49 later := reached_later h le
example : ¬ check_5134dad0058b_49 20070131 ∧ check_5134dad0058b_49 20070201 := by
  unfold check_5134dad0058b_49 reached
  decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第五十六条（节选）　本条例自2010年10月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_972a537b5bc5_56 := reached 20101020
theorem rule_972a537b5bc5_56 (d : Nat) (h : check_972a537b5bc5_56 d) (later : Nat) (le : d ≤ later) :
    check_972a537b5bc5_56 later := reached_later h le
example : ¬ check_972a537b5bc5_56 20101019 ∧ check_972a537b5bc5_56 20101020 := by
  unfold check_972a537b5bc5_56 reached
  decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第四十五条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5432534a8641_45 := reached 20251001
theorem rule_5432534a8641_45 (d : Nat) (h : check_5432534a8641_45 d) (later : Nat) (le : d ≤ later) :
    check_5432534a8641_45 later := reached_later h le
example : ¬ check_5432534a8641_45 20250930 ∧ check_5432534a8641_45 20251001 := by
  unfold check_5432534a8641_45 reached
  decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第四十二条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b060620975d_42 := reached 20220501
theorem rule_5b060620975d_42 (d : Nat) (h : check_5b060620975d_42 d) (later : Nat) (le : d ≤ later) :
    check_5b060620975d_42 later := reached_later h le
example : ¬ check_5b060620975d_42 20220430 ∧ check_5b060620975d_42 20220501 := by
  unfold check_5b060620975d_42 reached
  decide

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第三十三条（节选）　本条例自2025年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81893798a640_33 := reached 20250101
theorem rule_81893798a640_33 (d : Nat) (h : check_81893798a640_33 d) (later : Nat) (le : d ≤ later) :
    check_81893798a640_33 later := reached_later h le
example : ¬ check_81893798a640_33 20241231 ∧ check_81893798a640_33 20250101 := by
  unfold check_81893798a640_33 reached
  decide

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第三十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6937638dab03_33 := reached 20200301
theorem rule_6937638dab03_33 (d : Nat) (h : check_6937638dab03_33 d) (later : Nat) (le : d ≤ later) :
    check_6937638dab03_33 later := reached_later h le
example : ¬ check_6937638dab03_33 20200229 ∧ check_6937638dab03_33 20200301 := by
  unfold check_6937638dab03_33 reached
  decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第四十九条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_945a181b61ed_49 := reached 20250501
theorem rule_945a181b61ed_49 (d : Nat) (h : check_945a181b61ed_49 d) (later : Nat) (le : d ≤ later) :
    check_945a181b61ed_49 later := reached_later h le
example : ¬ check_945a181b61ed_49 20250430 ∧ check_945a181b61ed_49 20250501 := by
  unfold check_945a181b61ed_49 reached
  decide

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_163982b22200_38 (published day : Nat) := reached published day
theorem rule_163982b22200_38 (published d later : Nat) (h : check_163982b22200_38 published d) (le : d ≤ later) :
    check_163982b22200_38 published later := reached_later h le
example : ¬ check_163982b22200_38 20240229 20240228 := by
  unfold check_163982b22200_38 reached
  decide
example : check_163982b22200_38 20240229 20240229 ∧ check_163982b22200_38 20240229 20240301 := by
  unfold check_163982b22200_38 reached
  decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第四十条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8c9cf8043e2_40 := reached 20090301
theorem rule_f8c9cf8043e2_40 (d : Nat) (h : check_f8c9cf8043e2_40 d) (later : Nat) (le : d ≤ later) :
    check_f8c9cf8043e2_40 later := reached_later h le
example : ¬ check_f8c9cf8043e2_40 20090228 ∧ check_f8c9cf8043e2_40 20090301 := by
  unfold check_f8c9cf8043e2_40 reached
  decide

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第三十一条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d55b51104188_31 := reached 20190301
theorem rule_d55b51104188_31 (d : Nat) (h : check_d55b51104188_31 d) (later : Nat) (le : d ≤ later) :
    check_d55b51104188_31 later := reached_later h le
example : ¬ check_d55b51104188_31 20190228 ∧ check_d55b51104188_31 20190301 := by
  unfold check_d55b51104188_31 reached
  decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第二十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb825c5980f3_29 (published day : Nat) := reached published day
theorem rule_bb825c5980f3_29 (published d later : Nat) (h : check_bb825c5980f3_29 published d) (le : d ≤ later) :
    check_bb825c5980f3_29 published later := reached_later h le
example : ¬ check_bb825c5980f3_29 20240229 20240228 := by
  unfold check_bb825c5980f3_29 reached
  decide
example : check_bb825c5980f3_29 20240229 20240229 ∧ check_bb825c5980f3_29 20240229 20240301 := by
  unfold check_bb825c5980f3_29 reached
  decide

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第二十七条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7eb7bb3d4109_27 := reached 20100401
theorem rule_7eb7bb3d4109_27 (d : Nat) (h : check_7eb7bb3d4109_27 d) (later : Nat) (le : d ≤ later) :
    check_7eb7bb3d4109_27 later := reached_later h le
example : ¬ check_7eb7bb3d4109_27 20100331 ∧ check_7eb7bb3d4109_27 20100401 := by
  unfold check_7eb7bb3d4109_27 reached
  decide

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第三十一条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfb042dda410_31 := reached 20201001
theorem rule_bfb042dda410_31 (d : Nat) (h : check_bfb042dda410_31 d) (later : Nat) (le : d ≤ later) :
    check_bfb042dda410_31 later := reached_later h le
example : ¬ check_bfb042dda410_31 20200930 ∧ check_bfb042dda410_31 20201001 := by
  unfold check_bfb042dda410_31 reached
  decide

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第五十二条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6749ea80942f_52 := reached 20200301
theorem rule_6749ea80942f_52 (d : Nat) (h : check_6749ea80942f_52 d) (later : Nat) (le : d ≤ later) :
    check_6749ea80942f_52 later := reached_later h le
example : ¬ check_6749ea80942f_52 20200229 ∧ check_6749ea80942f_52 20200301 := by
  unfold check_6749ea80942f_52 reached
  decide

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四十五条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5835f755be7_45 := reached 20180501
theorem rule_e5835f755be7_45 (d : Nat) (h : check_e5835f755be7_45 d) (later : Nat) (le : d ≤ later) :
    check_e5835f755be7_45 later := reached_later h le
example : ¬ check_e5835f755be7_45 20180430 ∧ check_e5835f755be7_45 20180501 := by
  unfold check_e5835f755be7_45 reached
  decide

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第二十四条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cdff58aa8f4d_24 := reached 20130501
theorem rule_cdff58aa8f4d_24 (d : Nat) (h : check_cdff58aa8f4d_24 d) (later : Nat) (le : d ≤ later) :
    check_cdff58aa8f4d_24 later := reached_later h le
example : ¬ check_cdff58aa8f4d_24 20130430 ∧ check_cdff58aa8f4d_24 20130501 := by
  unfold check_cdff58aa8f4d_24 reached
  decide

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第十六条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fa1d4f2493f_16 := reached 20051001
theorem rule_4fa1d4f2493f_16 (d : Nat) (h : check_4fa1d4f2493f_16 d) (later : Nat) (le : d ≤ later) :
    check_4fa1d4f2493f_16 later := reached_later h le
example : ¬ check_4fa1d4f2493f_16 20050930 ∧ check_4fa1d4f2493f_16 20051001 := by
  unfold check_4fa1d4f2493f_16 reached
  decide

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第三十二条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce4ce292a7cb_32 := reached 20250501
theorem rule_ce4ce292a7cb_32 (d : Nat) (h : check_ce4ce292a7cb_32 d) (later : Nat) (le : d ≤ later) :
    check_ce4ce292a7cb_32 later := reached_later h le
example : ¬ check_ce4ce292a7cb_32 20250430 ∧ check_ce4ce292a7cb_32 20250501 := by
  unfold check_ce4ce292a7cb_32 reached
  decide

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第二十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4282971dfe6b_21 (published day : Nat) := reached published day
theorem rule_4282971dfe6b_21 (published d later : Nat) (h : check_4282971dfe6b_21 published d) (le : d ≤ later) :
    check_4282971dfe6b_21 published later := reached_later h le
example : ¬ check_4282971dfe6b_21 20240229 20240228 := by
  unfold check_4282971dfe6b_21 reached
  decide
example : check_4282971dfe6b_21 20240229 20240229 ∧ check_4282971dfe6b_21 20240229 20240301 := by
  unfold check_4282971dfe6b_21 reached
  decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第二十七条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1559e72d6e75_27 := reached 20140801
theorem rule_1559e72d6e75_27 (d : Nat) (h : check_1559e72d6e75_27 d) (later : Nat) (le : d ≤ later) :
    check_1559e72d6e75_27 later := reached_later h le
example : ¬ check_1559e72d6e75_27 20140731 ∧ check_1559e72d6e75_27 20140801 := by
  unfold check_1559e72d6e75_27 reached
  decide

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第二十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_361576ddd06d_26 := reached 20200101
theorem rule_361576ddd06d_26 (d : Nat) (h : check_361576ddd06d_26 d) (later : Nat) (le : d ≤ later) :
    check_361576ddd06d_26 later := reached_later h le
example : ¬ check_361576ddd06d_26 20191231 ∧ check_361576ddd06d_26 20200101 := by
  unfold check_361576ddd06d_26 reached
  decide

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3b261dde8e6_38 := reached 20210501
theorem rule_e3b261dde8e6_38 (d : Nat) (h : check_e3b261dde8e6_38 d) (later : Nat) (le : d ≤ later) :
    check_e3b261dde8e6_38 later := reached_later h le
example : ¬ check_e3b261dde8e6_38 20210430 ∧ check_e3b261dde8e6_38 20210501 := by
  unfold check_e3b261dde8e6_38 reached
  decide

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第二十六条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_479b0ee48358_26 := reached 20231201
theorem rule_479b0ee48358_26 (d : Nat) (h : check_479b0ee48358_26 d) (later : Nat) (le : d ≤ later) :
    check_479b0ee48358_26 later := reached_later h le
example : ¬ check_479b0ee48358_26 20231130 ∧ check_479b0ee48358_26 20231201 := by
  unfold check_479b0ee48358_26 reached
  decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第二十九条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d83fec97de0_29 := reached 20130501
theorem rule_3d83fec97de0_29 (d : Nat) (h : check_3d83fec97de0_29 d) (later : Nat) (le : d ≤ later) :
    check_3d83fec97de0_29 later := reached_later h le
example : ¬ check_3d83fec97de0_29 20130430 ∧ check_3d83fec97de0_29 20130501 := by
  unfold check_3d83fec97de0_29 reached
  decide

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第二十二条（节选）　本条例自2019年6月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_712ad7bfcee8_22 := reached 20190601
theorem rule_712ad7bfcee8_22 (d : Nat) (h : check_712ad7bfcee8_22 d) (later : Nat) (le : d ≤ later) :
    check_712ad7bfcee8_22 later := reached_later h le
example : ¬ check_712ad7bfcee8_22 20190531 ∧ check_712ad7bfcee8_22 20190601 := by
  unfold check_712ad7bfcee8_22 reached
  decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第六十一条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3545483c009_61 := reached 20061201
theorem rule_e3545483c009_61 (d : Nat) (h : check_e3545483c009_61 d) (later : Nat) (le : d ≤ later) :
    check_e3545483c009_61 later := reached_later h le
example : ¬ check_e3545483c009_61 20061130 ∧ check_e3545483c009_61 20061201 := by
  unfold check_e3545483c009_61 reached
  decide

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第三十七条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08e395906c66_37 := reached 20260501
theorem rule_08e395906c66_37 (d : Nat) (h : check_08e395906c66_37 d) (later : Nat) (le : d ≤ later) :
    check_08e395906c66_37 later := reached_later h le
example : ¬ check_08e395906c66_37 20260430 ∧ check_08e395906c66_37 20260501 := by
  unfold check_08e395906c66_37 reached
  decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第四十三条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_939d1fcd30ea_43 := reached 20180601
theorem rule_939d1fcd30ea_43 (d : Nat) (h : check_939d1fcd30ea_43 d) (later : Nat) (le : d ≤ later) :
    check_939d1fcd30ea_43 later := reached_later h le
example : ¬ check_939d1fcd30ea_43 20180531 ∧ check_939d1fcd30ea_43 20180601 := by
  unfold check_939d1fcd30ea_43 reached
  decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第四十一条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fe93e8bc769_41 := reached 20040701
theorem rule_5fe93e8bc769_41 (d : Nat) (h : check_5fe93e8bc769_41 d) (later : Nat) (le : d ≤ later) :
    check_5fe93e8bc769_41 later := reached_later h le
example : ¬ check_5fe93e8bc769_41 20040630 ∧ check_5fe93e8bc769_41 20040701 := by
  unfold check_5fe93e8bc769_41 reached
  decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第二十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_484ceb686cc5_29 := reached 20160101
theorem rule_484ceb686cc5_29 (d : Nat) (h : check_484ceb686cc5_29 d) (later : Nat) (le : d ≤ later) :
    check_484ceb686cc5_29 later := reached_later h le
example : ¬ check_484ceb686cc5_29 20151231 ∧ check_484ceb686cc5_29 20160101 := by
  unfold check_484ceb686cc5_29 reached
  decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第三十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c27d2bfe9133_30 := reached 20090101
theorem rule_c27d2bfe9133_30 (d : Nat) (h : check_c27d2bfe9133_30 d) (later : Nat) (le : d ≤ later) :
    check_c27d2bfe9133_30 later := reached_later h le
example : ¬ check_c27d2bfe9133_30 20081231 ∧ check_c27d2bfe9133_30 20090101 := by
  unfold check_c27d2bfe9133_30 reached
  decide

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十七条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c85cd6c83a1_37 := reached 20090301
theorem rule_3c85cd6c83a1_37 (d : Nat) (h : check_3c85cd6c83a1_37 d) (later : Nat) (le : d ≤ later) :
    check_3c85cd6c83a1_37 later := reached_later h le
example : ¬ check_3c85cd6c83a1_37 20090228 ∧ check_3c85cd6c83a1_37 20090301 := by
  unfold check_3c85cd6c83a1_37 reached
  decide

end LocalLaw.Supplement
