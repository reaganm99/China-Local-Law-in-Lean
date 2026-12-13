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

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第二十四条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_580fd4d878e2_24 := reached 20011001
theorem rule_580fd4d878e2_24 (d : Nat) (h : check_580fd4d878e2_24 d) (later : Nat) (le : d ≤ later) :
    check_580fd4d878e2_24 later := reached_later h le
example : ¬ check_580fd4d878e2_24 20010930 ∧ check_580fd4d878e2_24 20011001 := by
  unfold check_580fd4d878e2_24 reached
  decide

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3612aca98493_11 (published day : Nat) := reached published day
theorem rule_3612aca98493_11 (published d later : Nat) (h : check_3612aca98493_11 published d) (le : d ≤ later) :
    check_3612aca98493_11 published later := reached_later h le
example : ¬ check_3612aca98493_11 20240229 20240228 := by
  unfold check_3612aca98493_11 reached
  decide
example : check_3612aca98493_11 20240229 20240229 ∧ check_3612aca98493_11 20240229 20240301 := by
  unfold check_3612aca98493_11 reached
  decide

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第七十二条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c19e42ea53c4_72 := reached 20231101
theorem rule_c19e42ea53c4_72 (d : Nat) (h : check_c19e42ea53c4_72 d) (later : Nat) (le : d ≤ later) :
    check_c19e42ea53c4_72 later := reached_later h le
example : ¬ check_c19e42ea53c4_72 20231031 ∧ check_c19e42ea53c4_72 20231101 := by
  unfold check_c19e42ea53c4_72 reached
  decide

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第四十一条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c9d85b768dd_41 := reached 20250501
theorem rule_8c9d85b768dd_41 (d : Nat) (h : check_8c9d85b768dd_41 d) (later : Nat) (le : d ≤ later) :
    check_8c9d85b768dd_41 later := reached_later h le
example : ¬ check_8c9d85b768dd_41 20250430 ∧ check_8c9d85b768dd_41 20250501 := by
  unfold check_8c9d85b768dd_41 reached
  decide

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十六条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b117e7da3da_46 := reached 20050501
theorem rule_1b117e7da3da_46 (d : Nat) (h : check_1b117e7da3da_46 d) (later : Nat) (le : d ≤ later) :
    check_1b117e7da3da_46 later := reached_later h le
example : ¬ check_1b117e7da3da_46 20050430 ∧ check_1b117e7da3da_46 20050501 := by
  unfold check_1b117e7da3da_46 reached
  decide

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第六十条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5e54530b5b8_60 := reached 20100101
theorem rule_d5e54530b5b8_60 (d : Nat) (h : check_d5e54530b5b8_60 d) (later : Nat) (le : d ≤ later) :
    check_d5e54530b5b8_60 later := reached_later h le
example : ¬ check_d5e54530b5b8_60 20091231 ∧ check_d5e54530b5b8_60 20100101 := by
  unfold check_d5e54530b5b8_60 reached
  decide

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第四十四条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16809ba9a83b_44 := reached 20070901
theorem rule_16809ba9a83b_44 (d : Nat) (h : check_16809ba9a83b_44 d) (later : Nat) (le : d ≤ later) :
    check_16809ba9a83b_44 later := reached_later h le
example : ¬ check_16809ba9a83b_44 20070831 ∧ check_16809ba9a83b_44 20070901 := by
  unfold check_16809ba9a83b_44 reached
  decide

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第三十三条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6375452b8989_33 := reached 20090701
theorem rule_6375452b8989_33 (d : Nat) (h : check_6375452b8989_33 d) (later : Nat) (le : d ≤ later) :
    check_6375452b8989_33 later := reached_later h le
example : ¬ check_6375452b8989_33 20090630 ∧ check_6375452b8989_33 20090701 := by
  unfold check_6375452b8989_33 reached
  decide

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四十五条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ced354526ef_45 := reached 20191101
theorem rule_8ced354526ef_45 (d : Nat) (h : check_8ced354526ef_45 d) (later : Nat) (le : d ≤ later) :
    check_8ced354526ef_45 later := reached_later h le
example : ¬ check_8ced354526ef_45 20191031 ∧ check_8ced354526ef_45 20191101 := by
  unfold check_8ced354526ef_45 reached
  decide

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68a99bfa92ab_41 (published day : Nat) := reached published day
theorem rule_68a99bfa92ab_41 (published d later : Nat) (h : check_68a99bfa92ab_41 published d) (le : d ≤ later) :
    check_68a99bfa92ab_41 published later := reached_later h le
example : ¬ check_68a99bfa92ab_41 20240229 20240228 := by
  unfold check_68a99bfa92ab_41 reached
  decide
example : check_68a99bfa92ab_41 20240229 20240229 ∧ check_68a99bfa92ab_41 20240229 20240301 := by
  unfold check_68a99bfa92ab_41 reached
  decide

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第十二条（节选）　本规定自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_400a51e4ba9e_12 := reached 20050101
theorem rule_400a51e4ba9e_12 (d : Nat) (h : check_400a51e4ba9e_12 d) (later : Nat) (le : d ≤ later) :
    check_400a51e4ba9e_12 later := reached_later h le
example : ¬ check_400a51e4ba9e_12 20041231 ∧ check_400a51e4ba9e_12 20050101 := by
  unfold check_400a51e4ba9e_12 reached
  decide

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十七条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56df9d197ce4_27 := reached 20050101
theorem rule_56df9d197ce4_27 (d : Nat) (h : check_56df9d197ce4_27 d) (later : Nat) (le : d ≤ later) :
    check_56df9d197ce4_27 later := reached_later h le
example : ¬ check_56df9d197ce4_27 20041231 ∧ check_56df9d197ce4_27 20050101 := by
  unfold check_56df9d197ce4_27 reached
  decide

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aff1184042ef_46 (published day : Nat) := reached published day
theorem rule_aff1184042ef_46 (published d later : Nat) (h : check_aff1184042ef_46 published d) (le : d ≤ later) :
    check_aff1184042ef_46 published later := reached_later h le
example : ¬ check_aff1184042ef_46 20240229 20240228 := by
  unfold check_aff1184042ef_46 reached
  decide
example : check_aff1184042ef_46 20240229 20240229 ∧ check_aff1184042ef_46 20240229 20240301 := by
  unfold check_aff1184042ef_46 reached
  decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86c365e18969_70 (published day : Nat) := reached published day
theorem rule_86c365e18969_70 (published d later : Nat) (h : check_86c365e18969_70 published d) (le : d ≤ later) :
    check_86c365e18969_70 published later := reached_later h le
example : ¬ check_86c365e18969_70 20240229 20240228 := by
  unfold check_86c365e18969_70 reached
  decide
example : check_86c365e18969_70 20240229 20240229 ∧ check_86c365e18969_70 20240229 20240301 := by
  unfold check_86c365e18969_70 reached
  decide

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第四十条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccf5c4647fde_40 := reached 20200101
theorem rule_ccf5c4647fde_40 (d : Nat) (h : check_ccf5c4647fde_40 d) (later : Nat) (le : d ≤ later) :
    check_ccf5c4647fde_40 later := reached_later h le
example : ¬ check_ccf5c4647fde_40 20191231 ∧ check_ccf5c4647fde_40 20200101 := by
  unfold check_ccf5c4647fde_40 reached
  decide

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十九条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3496d91579d0_39 := reached 20170901
theorem rule_3496d91579d0_39 (d : Nat) (h : check_3496d91579d0_39 d) (later : Nat) (le : d ≤ later) :
    check_3496d91579d0_39 later := reached_later h le
example : ¬ check_3496d91579d0_39 20170831 ∧ check_3496d91579d0_39 20170901 := by
  unfold check_3496d91579d0_39 reached
  decide

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第四十三条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa984d44aca1_43 := reached 20110201
theorem rule_aa984d44aca1_43 (d : Nat) (h : check_aa984d44aca1_43 d) (later : Nat) (le : d ≤ later) :
    check_aa984d44aca1_43 later := reached_later h le
example : ¬ check_aa984d44aca1_43 20110131 ∧ check_aa984d44aca1_43 20110201 := by
  unfold check_aa984d44aca1_43 reached
  decide

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第七十条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c38f80eb4a8_70 := reached 20220601
theorem rule_5c38f80eb4a8_70 (d : Nat) (h : check_5c38f80eb4a8_70 d) (later : Nat) (le : d ≤ later) :
    check_5c38f80eb4a8_70 later := reached_later h le
example : ¬ check_5c38f80eb4a8_70 20220531 ∧ check_5c38f80eb4a8_70 20220601 := by
  unfold check_5c38f80eb4a8_70 reached
  decide

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第六十条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d998ad322815_60 := reached 20251001
theorem rule_d998ad322815_60 (d : Nat) (h : check_d998ad322815_60 d) (later : Nat) (le : d ≤ later) :
    check_d998ad322815_60 later := reached_later h le
example : ¬ check_d998ad322815_60 20250930 ∧ check_d998ad322815_60 20251001 := by
  unfold check_d998ad322815_60 reached
  decide

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第六十三条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99fc5d1f9424_63 := reached 20251101
theorem rule_99fc5d1f9424_63 (d : Nat) (h : check_99fc5d1f9424_63 d) (later : Nat) (le : d ≤ later) :
    check_99fc5d1f9424_63 later := reached_later h le
example : ¬ check_99fc5d1f9424_63 20251031 ∧ check_99fc5d1f9424_63 20251101 := by
  unfold check_99fc5d1f9424_63 reached
  decide

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第五十三条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83a6481c4672_53 := reached 20111001
theorem rule_83a6481c4672_53 (d : Nat) (h : check_83a6481c4672_53 d) (later : Nat) (le : d ≤ later) :
    check_83a6481c4672_53 later := reached_later h le
example : ¬ check_83a6481c4672_53 20110930 ∧ check_83a6481c4672_53 20111001 := by
  unfold check_83a6481c4672_53 reached
  decide

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第四十五条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b27dbb86639_45 := reached 20181101
theorem rule_5b27dbb86639_45 (d : Nat) (h : check_5b27dbb86639_45 d) (later : Nat) (le : d ≤ later) :
    check_5b27dbb86639_45 later := reached_later h le
example : ¬ check_5b27dbb86639_45 20181031 ∧ check_5b27dbb86639_45 20181101 := by
  unfold check_5b27dbb86639_45 reached
  decide

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第四十条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bcca7453f14_40 := reached 20010101
theorem rule_3bcca7453f14_40 (d : Nat) (h : check_3bcca7453f14_40 d) (later : Nat) (le : d ≤ later) :
    check_3bcca7453f14_40 later := reached_later h le
example : ¬ check_3bcca7453f14_40 20001231 ∧ check_3bcca7453f14_40 20010101 := by
  unfold check_3bcca7453f14_40 reached
  decide

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第三十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3627bc34ca93_33 := reached 20210101
theorem rule_3627bc34ca93_33 (d : Nat) (h : check_3627bc34ca93_33 d) (later : Nat) (le : d ≤ later) :
    check_3627bc34ca93_33 later := reached_later h le
example : ¬ check_3627bc34ca93_33 20201231 ∧ check_3627bc34ca93_33 20210101 := by
  unfold check_3627bc34ca93_33 reached
  decide

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第五十四条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c500cf2f13d9_54 := reached 20220901
theorem rule_c500cf2f13d9_54 (d : Nat) (h : check_c500cf2f13d9_54 d) (later : Nat) (le : d ≤ later) :
    check_c500cf2f13d9_54 later := reached_later h le
example : ¬ check_c500cf2f13d9_54 20220831 ∧ check_c500cf2f13d9_54 20220901 := by
  unfold check_c500cf2f13d9_54 reached
  decide

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f69ec1744fd5_18 (published day : Nat) := reached published day
theorem rule_f69ec1744fd5_18 (published d later : Nat) (h : check_f69ec1744fd5_18 published d) (le : d ≤ later) :
    check_f69ec1744fd5_18 published later := reached_later h le
example : ¬ check_f69ec1744fd5_18 20240229 20240228 := by
  unfold check_f69ec1744fd5_18 reached
  decide
example : check_f69ec1744fd5_18 20240229 20240229 ∧ check_f69ec1744fd5_18 20240229 20240301 := by
  unfold check_f69ec1744fd5_18 reached
  decide

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第四十三条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84a55c1379d8_43 := reached 20211101
theorem rule_84a55c1379d8_43 (d : Nat) (h : check_84a55c1379d8_43 d) (later : Nat) (le : d ≤ later) :
    check_84a55c1379d8_43 later := reached_later h le
example : ¬ check_84a55c1379d8_43 20211031 ∧ check_84a55c1379d8_43 20211101 := by
  unfold check_84a55c1379d8_43 reached
  decide

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第五十条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1db3dfbe6d54_50 := reached 19980101
theorem rule_1db3dfbe6d54_50 (d : Nat) (h : check_1db3dfbe6d54_50 d) (later : Nat) (le : d ≤ later) :
    check_1db3dfbe6d54_50 later := reached_later h le
example : ¬ check_1db3dfbe6d54_50 19971231 ∧ check_1db3dfbe6d54_50 19980101 := by
  unfold check_1db3dfbe6d54_50 reached
  decide

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十九条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8e069265bd5_19 := reached 20060501
theorem rule_e8e069265bd5_19 (d : Nat) (h : check_e8e069265bd5_19 d) (later : Nat) (le : d ≤ later) :
    check_e8e069265bd5_19 later := reached_later h le
example : ¬ check_e8e069265bd5_19 20060430 ∧ check_e8e069265bd5_19 20060501 := by
  unfold check_e8e069265bd5_19 reached
  decide

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第五十二条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89febef5e369_52 := reached 20170101
theorem rule_89febef5e369_52 (d : Nat) (h : check_89febef5e369_52 d) (later : Nat) (le : d ≤ later) :
    check_89febef5e369_52 later := reached_later h le
example : ¬ check_89febef5e369_52 20161231 ∧ check_89febef5e369_52 20170101 := by
  unfold check_89febef5e369_52 reached
  decide

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第四十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e82613b92be_40 := reached 20090101
theorem rule_7e82613b92be_40 (d : Nat) (h : check_7e82613b92be_40 d) (later : Nat) (le : d ≤ later) :
    check_7e82613b92be_40 later := reached_later h le
example : ¬ check_7e82613b92be_40 20081231 ∧ check_7e82613b92be_40 20090101 := by
  unfold check_7e82613b92be_40 reached
  decide

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十八条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d56eaefacec4_38 := reached 20110301
theorem rule_d56eaefacec4_38 (d : Nat) (h : check_d56eaefacec4_38 d) (later : Nat) (le : d ≤ later) :
    check_d56eaefacec4_38 later := reached_later h le
example : ¬ check_d56eaefacec4_38 20110228 ∧ check_d56eaefacec4_38 20110301 := by
  unfold check_d56eaefacec4_38 reached
  decide

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十九条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fc55f51e8dd_39 := reached 20171101
theorem rule_3fc55f51e8dd_39 (d : Nat) (h : check_3fc55f51e8dd_39 d) (later : Nat) (le : d ≤ later) :
    check_3fc55f51e8dd_39 later := reached_later h le
example : ¬ check_3fc55f51e8dd_39 20171031 ∧ check_3fc55f51e8dd_39 20171101 := by
  unfold check_3fc55f51e8dd_39 reached
  decide

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a3e4f3f5065_28 (published day : Nat) := reached published day
theorem rule_5a3e4f3f5065_28 (published d later : Nat) (h : check_5a3e4f3f5065_28 published d) (le : d ≤ later) :
    check_5a3e4f3f5065_28 published later := reached_later h le
example : ¬ check_5a3e4f3f5065_28 20240229 20240228 := by
  unfold check_5a3e4f3f5065_28 reached
  decide
example : check_5a3e4f3f5065_28 20240229 20240229 ∧ check_5a3e4f3f5065_28 20240229 20240301 := by
  unfold check_5a3e4f3f5065_28 reached
  decide

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第十六条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a9de5683408_16 := reached 20100101
theorem rule_9a9de5683408_16 (d : Nat) (h : check_9a9de5683408_16 d) (later : Nat) (le : d ≤ later) :
    check_9a9de5683408_16 later := reached_later h le
example : ¬ check_9a9de5683408_16 20091231 ∧ check_9a9de5683408_16 20100101 := by
  unfold check_9a9de5683408_16 reached
  decide

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第四十条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f8ced0e476d_40 := reached 20090701
theorem rule_5f8ced0e476d_40 (d : Nat) (h : check_5f8ced0e476d_40 d) (later : Nat) (le : d ≤ later) :
    check_5f8ced0e476d_40 later := reached_later h le
example : ¬ check_5f8ced0e476d_40 20090630 ∧ check_5f8ced0e476d_40 20090701 := by
  unfold check_5f8ced0e476d_40 reached
  decide

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十七条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99e644f36e45_57 := reached 20050501
theorem rule_99e644f36e45_57 (d : Nat) (h : check_99e644f36e45_57 d) (later : Nat) (le : d ≤ later) :
    check_99e644f36e45_57 later := reached_later h le
example : ¬ check_99e644f36e45_57 20050430 ∧ check_99e644f36e45_57 20050501 := by
  unfold check_99e644f36e45_57 reached
  decide

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第十五条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09f06efc14a4_15 := reached 20060901
theorem rule_09f06efc14a4_15 (d : Nat) (h : check_09f06efc14a4_15 d) (later : Nat) (le : d ≤ later) :
    check_09f06efc14a4_15 later := reached_later h le
example : ¬ check_09f06efc14a4_15 20060831 ∧ check_09f06efc14a4_15 20060901 := by
  unfold check_09f06efc14a4_15 reached
  decide

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第五十一条（节选）　本条例自1996年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d6bc906a97c_51 := reached 19961101
theorem rule_3d6bc906a97c_51 (d : Nat) (h : check_3d6bc906a97c_51 d) (later : Nat) (le : d ≤ later) :
    check_3d6bc906a97c_51 later := reached_later h le
example : ¬ check_3d6bc906a97c_51 19961031 ∧ check_3d6bc906a97c_51 19961101 := by
  unfold check_3d6bc906a97c_51 reached
  decide

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十八条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b10012f1c9bd_38 := reached 20020901
theorem rule_b10012f1c9bd_38 (d : Nat) (h : check_b10012f1c9bd_38 d) (later : Nat) (le : d ≤ later) :
    check_b10012f1c9bd_38 later := reached_later h le
example : ¬ check_b10012f1c9bd_38 20020831 ∧ check_b10012f1c9bd_38 20020901 := by
  unfold check_b10012f1c9bd_38 reached
  decide

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十八条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9325cd749710_48 := reached 20231101
theorem rule_9325cd749710_48 (d : Nat) (h : check_9325cd749710_48 d) (later : Nat) (le : d ≤ later) :
    check_9325cd749710_48 later := reached_later h le
example : ¬ check_9325cd749710_48 20231031 ∧ check_9325cd749710_48 20231101 := by
  unfold check_9325cd749710_48 reached
  decide

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第五十四条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3643bcdc3a72_54 := reached 20240501
theorem rule_3643bcdc3a72_54 (d : Nat) (h : check_3643bcdc3a72_54 d) (later : Nat) (le : d ≤ later) :
    check_3643bcdc3a72_54 later := reached_later h le
example : ¬ check_3643bcdc3a72_54 20240430 ∧ check_3643bcdc3a72_54 20240501 := by
  unfold check_3643bcdc3a72_54 reached
  decide

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第六十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81eb94a0b204_62 := reached 20230101
theorem rule_81eb94a0b204_62 (d : Nat) (h : check_81eb94a0b204_62 d) (later : Nat) (le : d ≤ later) :
    check_81eb94a0b204_62 later := reached_later h le
example : ¬ check_81eb94a0b204_62 20221231 ∧ check_81eb94a0b204_62 20230101 := by
  unfold check_81eb94a0b204_62 reached
  decide

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七十六条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2621b1950e60_76 := reached 20250101
theorem rule_2621b1950e60_76 (d : Nat) (h : check_2621b1950e60_76 d) (later : Nat) (le : d ≤ later) :
    check_2621b1950e60_76 later := reached_later h le
example : ¬ check_2621b1950e60_76 20241231 ∧ check_2621b1950e60_76 20250101 := by
  unfold check_2621b1950e60_76 reached
  decide

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十八条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff1f1d0a0ad6_68 := reached 20230101
theorem rule_ff1f1d0a0ad6_68 (d : Nat) (h : check_ff1f1d0a0ad6_68 d) (later : Nat) (le : d ≤ later) :
    check_ff1f1d0a0ad6_68 later := reached_later h le
example : ¬ check_ff1f1d0a0ad6_68 20221231 ∧ check_ff1f1d0a0ad6_68 20230101 := by
  unfold check_ff1f1d0a0ad6_68 reached
  decide

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第五十一条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92d345c53998_51 := reached 20211101
theorem rule_92d345c53998_51 (d : Nat) (h : check_92d345c53998_51 d) (later : Nat) (le : d ≤ later) :
    check_92d345c53998_51 later := reached_later h le
example : ¬ check_92d345c53998_51 20211031 ∧ check_92d345c53998_51 20211101 := by
  unfold check_92d345c53998_51 reached
  decide

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十八条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fdda9137c3d_48 := reached 20231001
theorem rule_1fdda9137c3d_48 (d : Nat) (h : check_1fdda9137c3d_48 d) (later : Nat) (le : d ≤ later) :
    check_1fdda9137c3d_48 later := reached_later h le
example : ¬ check_1fdda9137c3d_48 20230930 ∧ check_1fdda9137c3d_48 20231001 := by
  unfold check_1fdda9137c3d_48 reached
  decide

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第五十条（节选）　本条例自2002年10月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e556c6cd0450_50 := reached 20021015
theorem rule_e556c6cd0450_50 (d : Nat) (h : check_e556c6cd0450_50 d) (later : Nat) (le : d ≤ later) :
    check_e556c6cd0450_50 later := reached_later h le
example : ¬ check_e556c6cd0450_50 20021014 ∧ check_e556c6cd0450_50 20021015 := by
  unfold check_e556c6cd0450_50 reached
  decide

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第四十二条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b31bf001f97b_42 := reached 19971001
theorem rule_b31bf001f97b_42 (d : Nat) (h : check_b31bf001f97b_42 d) (later : Nat) (le : d ≤ later) :
    check_b31bf001f97b_42 later := reached_later h le
example : ¬ check_b31bf001f97b_42 19970930 ∧ check_b31bf001f97b_42 19971001 := by
  unfold check_b31bf001f97b_42 reached
  decide

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四十五条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbf0b50c0bdb_45 := reached 20170901
theorem rule_fbf0b50c0bdb_45 (d : Nat) (h : check_fbf0b50c0bdb_45 d) (later : Nat) (le : d ≤ later) :
    check_fbf0b50c0bdb_45 later := reached_later h le
example : ¬ check_fbf0b50c0bdb_45 20170831 ∧ check_fbf0b50c0bdb_45 20170901 := by
  unfold check_fbf0b50c0bdb_45 reached
  decide

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十九条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cc958491582_39 := reached 20010101
theorem rule_8cc958491582_39 (d : Nat) (h : check_8cc958491582_39 d) (later : Nat) (le : d ≤ later) :
    check_8cc958491582_39 later := reached_later h le
example : ¬ check_8cc958491582_39 20001231 ∧ check_8cc958491582_39 20010101 := by
  unfold check_8cc958491582_39 reached
  decide

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十七条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_693667c12bda_47 := reached 20171101
theorem rule_693667c12bda_47 (d : Nat) (h : check_693667c12bda_47 d) (later : Nat) (le : d ≤ later) :
    check_693667c12bda_47 later := reached_later h le
example : ¬ check_693667c12bda_47 20171031 ∧ check_693667c12bda_47 20171101 := by
  unfold check_693667c12bda_47 reached
  decide

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十八条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ebafe9aca48f_58 := reached 20241101
theorem rule_ebafe9aca48f_58 (d : Nat) (h : check_ebafe9aca48f_58 d) (later : Nat) (le : d ≤ later) :
    check_ebafe9aca48f_58 later := reached_later h le
example : ¬ check_ebafe9aca48f_58 20241031 ∧ check_ebafe9aca48f_58 20241101 := by
  unfold check_ebafe9aca48f_58 reached
  decide

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六十五条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16696bd43dac_65 := reached 20191101
theorem rule_16696bd43dac_65 (d : Nat) (h : check_16696bd43dac_65 d) (later : Nat) (le : d ≤ later) :
    check_16696bd43dac_65 later := reached_later h le
example : ¬ check_16696bd43dac_65 20191031 ∧ check_16696bd43dac_65 20191101 := by
  unfold check_16696bd43dac_65 reached
  decide

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七十六条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb084507879e_76 := reached 20231001
theorem rule_cb084507879e_76 (d : Nat) (h : check_cb084507879e_76 d) (later : Nat) (le : d ≤ later) :
    check_cb084507879e_76 later := reached_later h le
example : ¬ check_cb084507879e_76 20230930 ∧ check_cb084507879e_76 20231001 := by
  unfold check_cb084507879e_76 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第四十三条（节选）　本办法自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d7d8f4f1e0e_43 := reached 19990101
theorem rule_9d7d8f4f1e0e_43 (d : Nat) (h : check_9d7d8f4f1e0e_43 d) (later : Nat) (le : d ≤ later) :
    check_9d7d8f4f1e0e_43 later := reached_later h le
example : ¬ check_9d7d8f4f1e0e_43 19981231 ∧ check_9d7d8f4f1e0e_43 19990101 := by
  unfold check_9d7d8f4f1e0e_43 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70da0b228b39_36 (published day : Nat) := reached published day
theorem rule_70da0b228b39_36 (published d later : Nat) (h : check_70da0b228b39_36 published d) (le : d ≤ later) :
    check_70da0b228b39_36 published later := reached_later h le
example : ¬ check_70da0b228b39_36 20240229 20240228 := by
  unfold check_70da0b228b39_36 reached
  decide
example : check_70da0b228b39_36 20240229 20240229 ∧ check_70da0b228b39_36 20240229 20240301 := by
  unfold check_70da0b228b39_36 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第四十五条（节选）　本办法自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06422e514f3a_45 := reached 20120101
theorem rule_06422e514f3a_45 (d : Nat) (h : check_06422e514f3a_45 d) (later : Nat) (le : d ≤ later) :
    check_06422e514f3a_45 later := reached_later h le
example : ¬ check_06422e514f3a_45 20111231 ∧ check_06422e514f3a_45 20120101 := by
  unfold check_06422e514f3a_45 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十七条（节选）　本办法自2025年11月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4591d5a5cb1_57 := reached 20251101
theorem rule_b4591d5a5cb1_57 (d : Nat) (h : check_b4591d5a5cb1_57 d) (later : Nat) (le : d ≤ later) :
    check_b4591d5a5cb1_57 later := reached_later h le
example : ¬ check_b4591d5a5cb1_57 20251031 ∧ check_b4591d5a5cb1_57 20251101 := by
  unfold check_b4591d5a5cb1_57 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十七条（节选）　本办法自1994年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db5c74670888_27 := reached 19940301
theorem rule_db5c74670888_27 (d : Nat) (h : check_db5c74670888_27 d) (later : Nat) (le : d ≤ later) :
    check_db5c74670888_27 later := reached_later h le
example : ¬ check_db5c74670888_27 19940228 ∧ check_db5c74670888_27 19940301 := by
  unfold check_db5c74670888_27 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第五十三条（节选）　本办法自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14a8966173ab_53 := reached 20190101
theorem rule_14a8966173ab_53 (d : Nat) (h : check_14a8966173ab_53 d) (later : Nat) (le : d ≤ later) :
    check_14a8966173ab_53 later := reached_later h le
example : ¬ check_14a8966173ab_53 20181231 ∧ check_14a8966173ab_53 20190101 := by
  unfold check_14a8966173ab_53 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第三十二条（节选）　本办法自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a65552261a7d_32 := reached 20031101
theorem rule_a65552261a7d_32 (d : Nat) (h : check_a65552261a7d_32 d) (later : Nat) (le : d ≤ later) :
    check_a65552261a7d_32 later := reached_later h le
example : ¬ check_a65552261a7d_32 20031031 ∧ check_a65552261a7d_32 20031101 := by
  unfold check_a65552261a7d_32 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二十五条（节选）　本办法自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b1039559448_25 := reached 20010901
theorem rule_0b1039559448_25 (d : Nat) (h : check_0b1039559448_25 d) (later : Nat) (le : d ≤ later) :
    check_0b1039559448_25 later := reached_later h le
example : ¬ check_0b1039559448_25 20010831 ∧ check_0b1039559448_25 20010901 := by
  unfold check_0b1039559448_25 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十七条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c16c85cf3155_37 := reached 20070101
theorem rule_c16c85cf3155_37 (d : Nat) (h : check_c16c85cf3155_37 d) (later : Nat) (le : d ≤ later) :
    check_c16c85cf3155_37 later := reached_later h le
example : ¬ check_c16c85cf3155_37 20061231 ∧ check_c16c85cf3155_37 20070101 := by
  unfold check_c16c85cf3155_37 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十八条（节选）　本规定自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c3e7e9b926d_28 := reached 20260101
theorem rule_8c3e7e9b926d_28 (d : Nat) (h : check_8c3e7e9b926d_28 d) (later : Nat) (le : d ≤ later) :
    check_8c3e7e9b926d_28 later := reached_later h le
example : ¬ check_8c3e7e9b926d_28 20251231 ∧ check_8c3e7e9b926d_28 20260101 := by
  unfold check_8c3e7e9b926d_28 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第三十四条（节选）　本办法自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9726ff218fbc_34 := reached 20140901
theorem rule_9726ff218fbc_34 (d : Nat) (h : check_9726ff218fbc_34 d) (later : Nat) (le : d ≤ later) :
    check_9726ff218fbc_34 later := reached_later h le
example : ¬ check_9726ff218fbc_34 20140831 ∧ check_9726ff218fbc_34 20140901 := by
  unfold check_9726ff218fbc_34 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f50ca03f939c_34 (published day : Nat) := reached published day
theorem rule_f50ca03f939c_34 (published d later : Nat) (h : check_f50ca03f939c_34 published d) (le : d ≤ later) :
    check_f50ca03f939c_34 published later := reached_later h le
example : ¬ check_f50ca03f939c_34 20240229 20240228 := by
  unfold check_f50ca03f939c_34 reached
  decide
example : check_f50ca03f939c_34 20240229 20240229 ∧ check_f50ca03f939c_34 20240229 20240301 := by
  unfold check_f50ca03f939c_34 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十六条（节选）　本办法自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fba39083c630_46 := reached 20110201
theorem rule_fba39083c630_46 (d : Nat) (h : check_fba39083c630_46 d) (later : Nat) (le : d ≤ later) :
    check_fba39083c630_46 later := reached_later h le
example : ¬ check_fba39083c630_46 20110131 ∧ check_fba39083c630_46 20110201 := by
  unfold check_fba39083c630_46 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十六条（节选）　本办法自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d1da0e2e8d2_26 := reached 20150901
theorem rule_3d1da0e2e8d2_26 (d : Nat) (h : check_3d1da0e2e8d2_26 d) (later : Nat) (le : d ≤ later) :
    check_3d1da0e2e8d2_26 later := reached_later h le
example : ¬ check_3d1da0e2e8d2_26 20150831 ∧ check_3d1da0e2e8d2_26 20150901 := by
  unfold check_3d1da0e2e8d2_26 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第五十六条（节选）　本办法自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0422c44dafe8_56 := reached 20081101
theorem rule_0422c44dafe8_56 (d : Nat) (h : check_0422c44dafe8_56 d) (later : Nat) (le : d ≤ later) :
    check_0422c44dafe8_56 later := reached_later h le
example : ¬ check_0422c44dafe8_56 20081031 ∧ check_0422c44dafe8_56 20081101 := by
  unfold check_0422c44dafe8_56 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十七条（节选）　本办法自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e915245e41b_47 := reached 19981001
theorem rule_0e915245e41b_47 (d : Nat) (h : check_0e915245e41b_47 d) (later : Nat) (le : d ≤ later) :
    check_0e915245e41b_47 later := reached_later h le
example : ¬ check_0e915245e41b_47 19980930 ∧ check_0e915245e41b_47 19981001 := by
  unfold check_0e915245e41b_47 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第二十四条（节选）　本办法自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e27477af83f1_24 := reached 20041101
theorem rule_e27477af83f1_24 (d : Nat) (h : check_e27477af83f1_24 d) (later : Nat) (le : d ≤ later) :
    check_e27477af83f1_24 later := reached_later h le
example : ¬ check_e27477af83f1_24 20041031 ∧ check_e27477af83f1_24 20041101 := by
  unfold check_e27477af83f1_24 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第五十六条（节选）　本办法自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc38368cd389_56 := reached 20091101
theorem rule_cc38368cd389_56 (d : Nat) (h : check_cc38368cd389_56 d) (later : Nat) (le : d ≤ later) :
    check_cc38368cd389_56 later := reached_later h le
example : ¬ check_cc38368cd389_56 20091031 ∧ check_cc38368cd389_56 20091101 := by
  unfold check_cc38368cd389_56 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9b58b671801_23 (published day : Nat) := reached published day
theorem rule_a9b58b671801_23 (published d later : Nat) (h : check_a9b58b671801_23 published d) (le : d ≤ later) :
    check_a9b58b671801_23 published later := reached_later h le
example : ¬ check_a9b58b671801_23 20240229 20240228 := by
  unfold check_a9b58b671801_23 reached
  decide
example : check_a9b58b671801_23 20240229 20240229 ∧ check_a9b58b671801_23 20240229 20240301 := by
  unfold check_a9b58b671801_23 reached
  decide

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d5af8915134_11 (published day : Nat) := reached published day
theorem rule_8d5af8915134_11 (published d later : Nat) (h : check_8d5af8915134_11 published d) (le : d ≤ later) :
    check_8d5af8915134_11 published later := reached_later h le
example : ¬ check_8d5af8915134_11 20240229 20240228 := by
  unfold check_8d5af8915134_11 reached
  decide
example : check_8d5af8915134_11 20240229 20240229 ∧ check_8d5af8915134_11 20240229 20240301 := by
  unfold check_8d5af8915134_11 reached
  decide

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十九条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fb2fbdb2a09_49 := reached 20060701
theorem rule_4fb2fbdb2a09_49 (d : Nat) (h : check_4fb2fbdb2a09_49 d) (later : Nat) (le : d ≤ later) :
    check_4fb2fbdb2a09_49 later := reached_later h le
example : ¬ check_4fb2fbdb2a09_49 20060630 ∧ check_4fb2fbdb2a09_49 20060701 := by
  unfold check_4fb2fbdb2a09_49 reached
  decide

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十八条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a83b2fe9373_48 := reached 20120301
theorem rule_0a83b2fe9373_48 (d : Nat) (h : check_0a83b2fe9373_48 d) (later : Nat) (le : d ≤ later) :
    check_0a83b2fe9373_48 later := reached_later h le
example : ¬ check_0a83b2fe9373_48 20120229 ∧ check_0a83b2fe9373_48 20120301 := by
  unfold check_0a83b2fe9373_48 reached
  decide

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第三十三条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67b64eb1b442_33 := reached 20111001
theorem rule_67b64eb1b442_33 (d : Nat) (h : check_67b64eb1b442_33 d) (later : Nat) (le : d ≤ later) :
    check_67b64eb1b442_33 later := reached_later h le
example : ¬ check_67b64eb1b442_33 20110930 ∧ check_67b64eb1b442_33 20111001 := by
  unfold check_67b64eb1b442_33 reached
  decide

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十九条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_788d88d6087e_49 := reached 20050101
theorem rule_788d88d6087e_49 (d : Nat) (h : check_788d88d6087e_49 d) (later : Nat) (le : d ≤ later) :
    check_788d88d6087e_49 later := reached_later h le
example : ¬ check_788d88d6087e_49 20041231 ∧ check_788d88d6087e_49 20050101 := by
  unfold check_788d88d6087e_49 reached
  decide

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十七条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_270a545e5fe5_67 := reached 19991001
theorem rule_270a545e5fe5_67 (d : Nat) (h : check_270a545e5fe5_67 d) (later : Nat) (le : d ≤ later) :
    check_270a545e5fe5_67 later := reached_later h le
example : ¬ check_270a545e5fe5_67 19990930 ∧ check_270a545e5fe5_67 19991001 := by
  unfold check_270a545e5fe5_67 reached
  decide

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第四十四条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ee58cbdb214_44 := reached 20020101
theorem rule_6ee58cbdb214_44 (d : Nat) (h : check_6ee58cbdb214_44 d) (later : Nat) (le : d ≤ later) :
    check_6ee58cbdb214_44 later := reached_later h le
example : ¬ check_6ee58cbdb214_44 20011231 ∧ check_6ee58cbdb214_44 20020101 := by
  unfold check_6ee58cbdb214_44 reached
  decide

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第四十三条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc8ed44634e3_43 := reached 20091101
theorem rule_dc8ed44634e3_43 (d : Nat) (h : check_dc8ed44634e3_43 d) (later : Nat) (le : d ≤ later) :
    check_dc8ed44634e3_43 later := reached_later h le
example : ¬ check_dc8ed44634e3_43 20091031 ∧ check_dc8ed44634e3_43 20091101 := by
  unfold check_dc8ed44634e3_43 reached
  decide

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85dc92405fb4_39 := reached 20260101
theorem rule_85dc92405fb4_39 (d : Nat) (h : check_85dc92405fb4_39 d) (later : Nat) (le : d ≤ later) :
    check_85dc92405fb4_39 later := reached_later h le
example : ¬ check_85dc92405fb4_39 20251231 ∧ check_85dc92405fb4_39 20260101 := by
  unfold check_85dc92405fb4_39 reached
  decide

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十九条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12ea20c4d814_29 := reached 20200901
theorem rule_12ea20c4d814_29 (d : Nat) (h : check_12ea20c4d814_29 d) (later : Nat) (le : d ≤ later) :
    check_12ea20c4d814_29 later := reached_later h le
example : ¬ check_12ea20c4d814_29 20200831 ∧ check_12ea20c4d814_29 20200901 := by
  unfold check_12ea20c4d814_29 reached
  decide

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第四十一条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e6d9f9fe35d_41 := reached 20240901
theorem rule_2e6d9f9fe35d_41 (d : Nat) (h : check_2e6d9f9fe35d_41 d) (later : Nat) (le : d ≤ later) :
    check_2e6d9f9fe35d_41 later := reached_later h le
example : ¬ check_2e6d9f9fe35d_41 20240831 ∧ check_2e6d9f9fe35d_41 20240901 := by
  unfold check_2e6d9f9fe35d_41 reached
  decide

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十九条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ee503995010_39 := reached 20190901
theorem rule_2ee503995010_39 (d : Nat) (h : check_2ee503995010_39 d) (later : Nat) (le : d ≤ later) :
    check_2ee503995010_39 later := reached_later h le
example : ¬ check_2ee503995010_39 20190831 ∧ check_2ee503995010_39 20190901 := by
  unfold check_2ee503995010_39 reached
  decide

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十八条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d1cdf90eea6_58 := reached 20251101
theorem rule_7d1cdf90eea6_58 (d : Nat) (h : check_7d1cdf90eea6_58 d) (later : Nat) (le : d ≤ later) :
    check_7d1cdf90eea6_58 later := reached_later h le
example : ¬ check_7d1cdf90eea6_58 20251031 ∧ check_7d1cdf90eea6_58 20251101 := by
  unfold check_7d1cdf90eea6_58 reached
  decide

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第三十一条（节选）　本条例自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a00ab540ea8_31 := reached 19960101
theorem rule_3a00ab540ea8_31 (d : Nat) (h : check_3a00ab540ea8_31 d) (later : Nat) (le : d ≤ later) :
    check_3a00ab540ea8_31 later := reached_later h le
example : ¬ check_3a00ab540ea8_31 19951231 ∧ check_3a00ab540ea8_31 19960101 := by
  unfold check_3a00ab540ea8_31 reached
  decide

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第四十条（节选）　本条例自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4cfe08f06ad_40 := reached 20111101
theorem rule_d4cfe08f06ad_40 (d : Nat) (h : check_d4cfe08f06ad_40 d) (later : Nat) (le : d ≤ later) :
    check_d4cfe08f06ad_40 later := reached_later h le
example : ¬ check_d4cfe08f06ad_40 20111031 ∧ check_d4cfe08f06ad_40 20111101 := by
  unfold check_d4cfe08f06ad_40 reached
  decide

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第四十条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c328f5835db_40 := reached 20061101
theorem rule_7c328f5835db_40 (d : Nat) (h : check_7c328f5835db_40 d) (later : Nat) (le : d ≤ later) :
    check_7c328f5835db_40 later := reached_later h le
example : ¬ check_7c328f5835db_40 20061031 ∧ check_7c328f5835db_40 20061101 := by
  unfold check_7c328f5835db_40 reached
  decide

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二十五条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbc7bc9088fc_25 := reached 20140901
theorem rule_fbc7bc9088fc_25 (d : Nat) (h : check_fbc7bc9088fc_25 d) (later : Nat) (le : d ≤ later) :
    check_fbc7bc9088fc_25 later := reached_later h le
example : ¬ check_fbc7bc9088fc_25 20140831 ∧ check_fbc7bc9088fc_25 20140901 := by
  unfold check_fbc7bc9088fc_25 reached
  decide

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第二十四条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_333fa1257d65_24 := reached 20040901
theorem rule_333fa1257d65_24 (d : Nat) (h : check_333fa1257d65_24 d) (later : Nat) (le : d ≤ later) :
    check_333fa1257d65_24 later := reached_later h le
example : ¬ check_333fa1257d65_24 20040831 ∧ check_333fa1257d65_24 20040901 := by
  unfold check_333fa1257d65_24 reached
  decide

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十九条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d29709da019b_19 := reached 20140101
theorem rule_d29709da019b_19 (d : Nat) (h : check_d29709da019b_19 d) (later : Nat) (le : d ≤ later) :
    check_d29709da019b_19 later := reached_later h le
example : ¬ check_d29709da019b_19 20131231 ∧ check_d29709da019b_19 20140101 := by
  unfold check_d29709da019b_19 reached
  decide

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十八条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a517d136b85e_58 := reached 20260101
theorem rule_a517d136b85e_58 (d : Nat) (h : check_a517d136b85e_58 d) (later : Nat) (le : d ≤ later) :
    check_a517d136b85e_58 later := reached_later h le
example : ¬ check_a517d136b85e_58 20251231 ∧ check_a517d136b85e_58 20260101 := by
  unfold check_a517d136b85e_58 reached
  decide

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十六条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5131b4984288_26 := reached 20231001
theorem rule_5131b4984288_26 (d : Nat) (h : check_5131b4984288_26 d) (later : Nat) (le : d ≤ later) :
    check_5131b4984288_26 later := reached_later h le
example : ¬ check_5131b4984288_26 20230930 ∧ check_5131b4984288_26 20231001 := by
  unfold check_5131b4984288_26 reached
  decide

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第五十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03e8974e4416_52 (published day : Nat) := reached published day
theorem rule_03e8974e4416_52 (published d later : Nat) (h : check_03e8974e4416_52 published d) (le : d ≤ later) :
    check_03e8974e4416_52 published later := reached_later h le
example : ¬ check_03e8974e4416_52 20240229 20240228 := by
  unfold check_03e8974e4416_52 reached
  decide
example : check_03e8974e4416_52 20240229 20240229 ∧ check_03e8974e4416_52 20240229 20240301 := by
  unfold check_03e8974e4416_52 reached
  decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五十五条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acb9fa39af93_55 := reached 20220701
theorem rule_acb9fa39af93_55 (d : Nat) (h : check_acb9fa39af93_55 d) (later : Nat) (le : d ≤ later) :
    check_acb9fa39af93_55 later := reached_later h le
example : ¬ check_acb9fa39af93_55 20220630 ∧ check_acb9fa39af93_55 20220701 := by
  unfold check_acb9fa39af93_55 reached
  decide

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第五十一条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ebb54f093d10_51 := reached 20250101
theorem rule_ebb54f093d10_51 (d : Nat) (h : check_ebb54f093d10_51 d) (later : Nat) (le : d ≤ later) :
    check_ebb54f093d10_51 later := reached_later h le
example : ¬ check_ebb54f093d10_51 20241231 ∧ check_ebb54f093d10_51 20250101 := by
  unfold check_ebb54f093d10_51 reached
  decide

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十六条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_486237c3273b_56 := reached 20260901
theorem rule_486237c3273b_56 (d : Nat) (h : check_486237c3273b_56 d) (later : Nat) (le : d ≤ later) :
    check_486237c3273b_56 later := reached_later h le
example : ¬ check_486237c3273b_56 20260831 ∧ check_486237c3273b_56 20260901 := by
  unfold check_486237c3273b_56 reached
  decide

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第五十四条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd13725a4479_54 := reached 20261101
theorem rule_dd13725a4479_54 (d : Nat) (h : check_dd13725a4479_54 d) (later : Nat) (le : d ≤ later) :
    check_dd13725a4479_54 later := reached_later h le
example : ¬ check_dd13725a4479_54 20261031 ∧ check_dd13725a4479_54 20261101 := by
  unfold check_dd13725a4479_54 reached
  decide

end LocalLaw.Supplement
