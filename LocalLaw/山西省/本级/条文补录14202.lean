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

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第二十五条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e94426cd2ad_25 := reached 20051001
theorem rule_8e94426cd2ad_25 (d : Nat) (h : check_8e94426cd2ad_25 d) (later : Nat) (le : d ≤ later) :
    check_8e94426cd2ad_25 later := reached_later h le
example : ¬ check_8e94426cd2ad_25 20050930 ∧ check_8e94426cd2ad_25 20051001 := by
  unfold check_8e94426cd2ad_25 reached
  decide

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第三十五条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_917fbf72c0e2_35 := reached 20150101
theorem rule_917fbf72c0e2_35 (d : Nat) (h : check_917fbf72c0e2_35 d) (later : Nat) (le : d ≤ later) :
    check_917fbf72c0e2_35 later := reached_later h le
example : ¬ check_917fbf72c0e2_35 20141231 ∧ check_917fbf72c0e2_35 20150101 := by
  unfold check_917fbf72c0e2_35 reached
  decide

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第四十九条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49e682f66b74_49 := reached 20250701
theorem rule_49e682f66b74_49 (d : Nat) (h : check_49e682f66b74_49 d) (later : Nat) (le : d ≤ later) :
    check_49e682f66b74_49 later := reached_later h le
example : ¬ check_49e682f66b74_49 20250630 ∧ check_49e682f66b74_49 20250701 := by
  unfold check_49e682f66b74_49 reached
  decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第四十六条（节选）　本条例自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0cc60f4ad96_46 := reached 20040601
theorem rule_e0cc60f4ad96_46 (d : Nat) (h : check_e0cc60f4ad96_46 d) (later : Nat) (le : d ≤ later) :
    check_e0cc60f4ad96_46 later := reached_later h le
example : ¬ check_e0cc60f4ad96_46 20040531 ∧ check_e0cc60f4ad96_46 20040601 := by
  unfold check_e0cc60f4ad96_46 reached
  decide

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十八条（节选）　本办法自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e9e37f1adf5_38 := reached 20060501
theorem rule_8e9e37f1adf5_38 (d : Nat) (h : check_8e9e37f1adf5_38 d) (later : Nat) (le : d ≤ later) :
    check_8e9e37f1adf5_38 later := reached_later h le
example : ¬ check_8e9e37f1adf5_38 20060430 ∧ check_8e9e37f1adf5_38 20060501 := by
  unfold check_8e9e37f1adf5_38 reached
  decide

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_091aa65d4696_53 (published day : Nat) := reached published day
theorem rule_091aa65d4696_53 (published d later : Nat) (h : check_091aa65d4696_53 published d) (le : d ≤ later) :
    check_091aa65d4696_53 published later := reached_later h le
example : ¬ check_091aa65d4696_53 20240229 20240228 := by
  unfold check_091aa65d4696_53 reached
  decide
example : check_091aa65d4696_53 20240229 20240229 ∧ check_091aa65d4696_53 20240229 20240301 := by
  unfold check_091aa65d4696_53 reached
  decide

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第五十四条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7c33371cae0_54 (published day : Nat) := reached published day
theorem rule_b7c33371cae0_54 (published d later : Nat) (h : check_b7c33371cae0_54 published d) (le : d ≤ later) :
    check_b7c33371cae0_54 published later := reached_later h le
example : ¬ check_b7c33371cae0_54 20240229 20240228 := by
  unfold check_b7c33371cae0_54 reached
  decide
example : check_b7c33371cae0_54 20240229 20240229 ∧ check_b7c33371cae0_54 20240229 20240301 := by
  unfold check_b7c33371cae0_54 reached
  decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十八条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e2a86c0d302_68 (published day : Nat) := reached published day
theorem rule_0e2a86c0d302_68 (published d later : Nat) (h : check_0e2a86c0d302_68 published d) (le : d ≤ later) :
    check_0e2a86c0d302_68 published later := reached_later h le
example : ¬ check_0e2a86c0d302_68 20240229 20240228 := by
  unfold check_0e2a86c0d302_68 reached
  decide
example : check_0e2a86c0d302_68 20240229 20240229 ∧ check_0e2a86c0d302_68 20240229 20240301 := by
  unfold check_0e2a86c0d302_68 reached
  decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第二十六条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca579b765dad_26 := reached 20080701
theorem rule_ca579b765dad_26 (d : Nat) (h : check_ca579b765dad_26 d) (later : Nat) (le : d ≤ later) :
    check_ca579b765dad_26 later := reached_later h le
example : ¬ check_ca579b765dad_26 20080630 ∧ check_ca579b765dad_26 20080701 := by
  unfold check_ca579b765dad_26 reached
  decide

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第二十六条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_375bd5577111_26 := reached 20070901
theorem rule_375bd5577111_26 (d : Nat) (h : check_375bd5577111_26 d) (later : Nat) (le : d ≤ later) :
    check_375bd5577111_26 later := reached_later h le
example : ¬ check_375bd5577111_26 20070831 ∧ check_375bd5577111_26 20070901 := by
  unfold check_375bd5577111_26 reached
  decide

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十八条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eae9ad3893a9_48 := reached 20050701
theorem rule_eae9ad3893a9_48 (d : Nat) (h : check_eae9ad3893a9_48 d) (later : Nat) (le : d ≤ later) :
    check_eae9ad3893a9_48 later := reached_later h le
example : ¬ check_eae9ad3893a9_48 20050630 ∧ check_eae9ad3893a9_48 20050701 := by
  unfold check_eae9ad3893a9_48 reached
  decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第四十一条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba35a0ef2261_41 := reached 19990101
theorem rule_ba35a0ef2261_41 (d : Nat) (h : check_ba35a0ef2261_41 d) (later : Nat) (le : d ≤ later) :
    check_ba35a0ef2261_41 later := reached_later h le
example : ¬ check_ba35a0ef2261_41 19981231 ∧ check_ba35a0ef2261_41 19990101 := by
  unfold check_ba35a0ef2261_41 reached
  decide

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abbdf6758f1d_29 := reached 20110101
theorem rule_abbdf6758f1d_29 (d : Nat) (h : check_abbdf6758f1d_29 d) (later : Nat) (le : d ≤ later) :
    check_abbdf6758f1d_29 later := reached_later h le
example : ¬ check_abbdf6758f1d_29 20101231 ∧ check_abbdf6758f1d_29 20110101 := by
  unfold check_abbdf6758f1d_29 reached
  decide

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文节选
第二十八条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a42e4ce8b814_28 := reached 20201001
theorem rule_a42e4ce8b814_28 (d : Nat) (h : check_a42e4ce8b814_28 d) (later : Nat) (le : d ≤ later) :
    check_a42e4ce8b814_28 later := reached_later h le
example : ¬ check_a42e4ce8b814_28 20200930 ∧ check_a42e4ce8b814_28 20201001 := by
  unfold check_a42e4ce8b814_28 reached
  decide

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第五十二条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5116096802ad_52 := reached 20131001
theorem rule_5116096802ad_52 (d : Nat) (h : check_5116096802ad_52 d) (later : Nat) (le : d ≤ later) :
    check_5116096802ad_52 later := reached_later h le
example : ¬ check_5116096802ad_52 20130930 ∧ check_5116096802ad_52 20131001 := by
  unfold check_5116096802ad_52 reached
  decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第六十八条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42190a381f1e_68 := reached 20130101
theorem rule_42190a381f1e_68 (d : Nat) (h : check_42190a381f1e_68 d) (later : Nat) (le : d ≤ later) :
    check_42190a381f1e_68 later := reached_later h le
example : ¬ check_42190a381f1e_68 20121231 ∧ check_42190a381f1e_68 20130101 := by
  unfold check_42190a381f1e_68 reached
  decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第四十五条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b56e1dea9421_45 := reached 20061001
theorem rule_b56e1dea9421_45 (d : Nat) (h : check_b56e1dea9421_45 d) (later : Nat) (le : d ≤ later) :
    check_b56e1dea9421_45 later := reached_later h le
example : ¬ check_b56e1dea9421_45 20060930 ∧ check_b56e1dea9421_45 20061001 := by
  unfold check_b56e1dea9421_45 reached
  decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第四十六条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b896986ddf7_46 := reached 20190301
theorem rule_9b896986ddf7_46 (d : Nat) (h : check_9b896986ddf7_46 d) (later : Nat) (le : d ≤ later) :
    check_9b896986ddf7_46 later := reached_later h le
example : ¬ check_9b896986ddf7_46 20190228 ∧ check_9b896986ddf7_46 20190301 := by
  unfold check_9b896986ddf7_46 reached
  decide

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第三十二条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea300d78147b_32 := reached 20111201
theorem rule_ea300d78147b_32 (d : Nat) (h : check_ea300d78147b_32 d) (later : Nat) (le : d ≤ later) :
    check_ea300d78147b_32 later := reached_later h le
example : ¬ check_ea300d78147b_32 20111130 ∧ check_ea300d78147b_32 20111201 := by
  unfold check_ea300d78147b_32 reached
  decide

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十七条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18d161dd8ce5_47 := reached 20070701
theorem rule_18d161dd8ce5_47 (d : Nat) (h : check_18d161dd8ce5_47 d) (later : Nat) (le : d ≤ later) :
    check_18d161dd8ce5_47 later := reached_later h le
example : ¬ check_18d161dd8ce5_47 20070630 ∧ check_18d161dd8ce5_47 20070701 := by
  unfold check_18d161dd8ce5_47 reached
  decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第四十四条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7eb5d47f2ead_44 := reached 20100101
theorem rule_7eb5d47f2ead_44 (d : Nat) (h : check_7eb5d47f2ead_44 d) (later : Nat) (le : d ≤ later) :
    check_7eb5d47f2ead_44 later := reached_later h le
example : ¬ check_7eb5d47f2ead_44 20091231 ∧ check_7eb5d47f2ead_44 20100101 := by
  unfold check_7eb5d47f2ead_44 reached
  decide

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第二十一条（节选）　本办法自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2645c4bd67ee_21 := reached 20160701
theorem rule_2645c4bd67ee_21 (d : Nat) (h : check_2645c4bd67ee_21 d) (later : Nat) (le : d ≤ later) :
    check_2645c4bd67ee_21 later := reached_later h le
example : ¬ check_2645c4bd67ee_21 20160630 ∧ check_2645c4bd67ee_21 20160701 := by
  unfold check_2645c4bd67ee_21 reached
  decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六十五条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d4f4eb0ccae_65 (published day : Nat) := reached published day
theorem rule_4d4f4eb0ccae_65 (published d later : Nat) (h : check_4d4f4eb0ccae_65 published d) (le : d ≤ later) :
    check_4d4f4eb0ccae_65 published later := reached_later h le
example : ¬ check_4d4f4eb0ccae_65 20240229 20240228 := by
  unfold check_4d4f4eb0ccae_65 reached
  decide
example : check_4d4f4eb0ccae_65 20240229 20240229 ∧ check_4d4f4eb0ccae_65 20240229 20240301 := by
  unfold check_4d4f4eb0ccae_65 reached
  decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第四十七条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26b4a3b2de48_47 := reached 20160101
theorem rule_26b4a3b2de48_47 (d : Nat) (h : check_26b4a3b2de48_47 d) (later : Nat) (le : d ≤ later) :
    check_26b4a3b2de48_47 later := reached_later h le
example : ¬ check_26b4a3b2de48_47 20151231 ∧ check_26b4a3b2de48_47 20160101 := by
  unfold check_26b4a3b2de48_47 reached
  decide

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第二十二条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b2b97be4d2e_22 := reached 20110701
theorem rule_9b2b97be4d2e_22 (d : Nat) (h : check_9b2b97be4d2e_22 d) (later : Nat) (le : d ≤ later) :
    check_9b2b97be4d2e_22 later := reached_later h le
example : ¬ check_9b2b97be4d2e_22 20110630 ∧ check_9b2b97be4d2e_22 20110701 := by
  unfold check_9b2b97be4d2e_22 reached
  decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第一百零五条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5801dd930fe3_105 := reached 20010301
theorem rule_5801dd930fe3_105 (d : Nat) (h : check_5801dd930fe3_105 d) (later : Nat) (le : d ≤ later) :
    check_5801dd930fe3_105 later := reached_later h le
example : ¬ check_5801dd930fe3_105 20010228 ∧ check_5801dd930fe3_105 20010301 := by
  unfold check_5801dd930fe3_105 reached
  decide

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第三十四条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97375abc40cf_34 := reached 20120301
theorem rule_97375abc40cf_34 (d : Nat) (h : check_97375abc40cf_34 d) (later : Nat) (le : d ≤ later) :
    check_97375abc40cf_34 later := reached_later h le
example : ¬ check_97375abc40cf_34 20120229 ∧ check_97375abc40cf_34 20120301 := by
  unfold check_97375abc40cf_34 reached
  decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第六十条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87fdbc05e6f0_60 := reached 20240101
theorem rule_87fdbc05e6f0_60 (d : Nat) (h : check_87fdbc05e6f0_60 d) (later : Nat) (le : d ≤ later) :
    check_87fdbc05e6f0_60 later := reached_later h le
example : ¬ check_87fdbc05e6f0_60 20231231 ∧ check_87fdbc05e6f0_60 20240101 := by
  unfold check_87fdbc05e6f0_60 reached
  decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第六十六条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a364033d690_66 := reached 20170801
theorem rule_6a364033d690_66 (d : Nat) (h : check_6a364033d690_66 d) (later : Nat) (le : d ≤ later) :
    check_6a364033d690_66 later := reached_later h le
example : ¬ check_6a364033d690_66 20170731 ∧ check_6a364033d690_66 20170801 := by
  unfold check_6a364033d690_66 reached
  decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30a492a1f802_42 (published day : Nat) := reached published day
theorem rule_30a492a1f802_42 (published d later : Nat) (h : check_30a492a1f802_42 published d) (le : d ≤ later) :
    check_30a492a1f802_42 published later := reached_later h le
example : ¬ check_30a492a1f802_42 20240229 20240228 := by
  unfold check_30a492a1f802_42 reached
  decide
example : check_30a492a1f802_42 20240229 20240229 ∧ check_30a492a1f802_42 20240229 20240301 := by
  unfold check_30a492a1f802_42 reached
  decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第五十二条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9c337ff9d6b_52 := reached 20030101
theorem rule_f9c337ff9d6b_52 (d : Nat) (h : check_f9c337ff9d6b_52 d) (later : Nat) (le : d ≤ later) :
    check_f9c337ff9d6b_52 later := reached_later h le
example : ¬ check_f9c337ff9d6b_52 20021231 ∧ check_f9c337ff9d6b_52 20030101 := by
  unfold check_f9c337ff9d6b_52 reached
  decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fb94d727ff2_39 (published day : Nat) := reached published day
theorem rule_0fb94d727ff2_39 (published d later : Nat) (h : check_0fb94d727ff2_39 published d) (le : d ≤ later) :
    check_0fb94d727ff2_39 published later := reached_later h le
example : ¬ check_0fb94d727ff2_39 20240229 20240228 := by
  unfold check_0fb94d727ff2_39 reached
  decide
example : check_0fb94d727ff2_39 20240229 20240229 ∧ check_0fb94d727ff2_39 20240229 20240301 := by
  unfold check_0fb94d727ff2_39 reached
  decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十九条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3dd6d638f74d_29 := reached 20151001
theorem rule_3dd6d638f74d_29 (d : Nat) (h : check_3dd6d638f74d_29 d) (later : Nat) (le : d ≤ later) :
    check_3dd6d638f74d_29 later := reached_later h le
example : ¬ check_3dd6d638f74d_29 20150930 ∧ check_3dd6d638f74d_29 20151001 := by
  unfold check_3dd6d638f74d_29 reached
  decide

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第六十二条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a9cad52974b_62 := reached 20100101
theorem rule_2a9cad52974b_62 (d : Nat) (h : check_2a9cad52974b_62 d) (later : Nat) (le : d ≤ later) :
    check_2a9cad52974b_62 later := reached_later h le
example : ¬ check_2a9cad52974b_62 20091231 ∧ check_2a9cad52974b_62 20100101 := by
  unfold check_2a9cad52974b_62 reached
  decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四十五条（节选）　本办法自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eee1ab8ac9ee_45 := reached 19990101
theorem rule_eee1ab8ac9ee_45 (d : Nat) (h : check_eee1ab8ac9ee_45 d) (later : Nat) (le : d ≤ later) :
    check_eee1ab8ac9ee_45 later := reached_later h le
example : ¬ check_eee1ab8ac9ee_45 19981231 ∧ check_eee1ab8ac9ee_45 19990101 := by
  unfold check_eee1ab8ac9ee_45 reached
  decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第四十七条（节选）　本办法自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b4db355cb08_47 := reached 20101001
theorem rule_3b4db355cb08_47 (d : Nat) (h : check_3b4db355cb08_47 d) (later : Nat) (le : d ≤ later) :
    check_3b4db355cb08_47 later := reached_later h le
example : ¬ check_3b4db355cb08_47 20100930 ∧ check_3b4db355cb08_47 20101001 := by
  unfold check_3b4db355cb08_47 reached
  decide

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十八条（节选）　本办法自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d43749ef6bb_28 := reached 20030901
theorem rule_9d43749ef6bb_28 (d : Nat) (h : check_9d43749ef6bb_28 d) (later : Nat) (le : d ≤ later) :
    check_9d43749ef6bb_28 later := reached_later h le
example : ¬ check_9d43749ef6bb_28 20030831 ∧ check_9d43749ef6bb_28 20030901 := by
  unfold check_9d43749ef6bb_28 reached
  decide

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01a905e14c02_27 (published day : Nat) := reached published day
theorem rule_01a905e14c02_27 (published d later : Nat) (h : check_01a905e14c02_27 published d) (le : d ≤ later) :
    check_01a905e14c02_27 published later := reached_later h le
example : ¬ check_01a905e14c02_27 20240229 20240228 := by
  unfold check_01a905e14c02_27 reached
  decide
example : check_01a905e14c02_27 20240229 20240229 ∧ check_01a905e14c02_27 20240229 20240301 := by
  unfold check_01a905e14c02_27 reached
  decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四十八条（节选）　本办法自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d71271ee31c6_48 := reached 20220701
theorem rule_d71271ee31c6_48 (d : Nat) (h : check_d71271ee31c6_48 d) (later : Nat) (le : d ≤ later) :
    check_d71271ee31c6_48 later := reached_later h le
example : ¬ check_d71271ee31c6_48 20220630 ∧ check_d71271ee31c6_48 20220701 := by
  unfold check_d71271ee31c6_48 reached
  decide

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十八条（节选）　本办法自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17149e0ce26b_18 := reached 20070501
theorem rule_17149e0ce26b_18 (d : Nat) (h : check_17149e0ce26b_18 d) (later : Nat) (le : d ≤ later) :
    check_17149e0ce26b_18 later := reached_later h le
example : ¬ check_17149e0ce26b_18 20070430 ∧ check_17149e0ce26b_18 20070501 := by
  unfold check_17149e0ce26b_18 reached
  decide

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f6d882f3b18_34 (published day : Nat) := reached published day
theorem rule_5f6d882f3b18_34 (published d later : Nat) (h : check_5f6d882f3b18_34 published d) (le : d ≤ later) :
    check_5f6d882f3b18_34 published later := reached_later h le
example : ¬ check_5f6d882f3b18_34 20240229 20240228 := by
  unfold check_5f6d882f3b18_34 reached
  decide
example : check_5f6d882f3b18_34 20240229 20240229 ∧ check_5f6d882f3b18_34 20240229 20240301 := by
  unfold check_5f6d882f3b18_34 reached
  decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第三十九条（节选）　本办法自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_496b186005d9_39 := reached 20190101
theorem rule_496b186005d9_39 (d : Nat) (h : check_496b186005d9_39 d) (later : Nat) (le : d ≤ later) :
    check_496b186005d9_39 later := reached_later h le
example : ¬ check_496b186005d9_39 20181231 ∧ check_496b186005d9_39 20190101 := by
  unfold check_496b186005d9_39 reached
  decide

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十七条（节选）　本办法自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_047247a013ef_37 := reached 20060901
theorem rule_047247a013ef_37 (d : Nat) (h : check_047247a013ef_37 d) (later : Nat) (le : d ≤ later) :
    check_047247a013ef_37 later := reached_later h le
example : ¬ check_047247a013ef_37 20060831 ∧ check_047247a013ef_37 20060901 := by
  unfold check_047247a013ef_37 reached
  decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5926530a6f55_39 (published day : Nat) := reached published day
theorem rule_5926530a6f55_39 (published d later : Nat) (h : check_5926530a6f55_39 published d) (le : d ≤ later) :
    check_5926530a6f55_39 published later := reached_later h le
example : ¬ check_5926530a6f55_39 20240229 20240228 := by
  unfold check_5926530a6f55_39 reached
  decide
example : check_5926530a6f55_39 20240229 20240229 ∧ check_5926530a6f55_39 20240229 20240301 := by
  unfold check_5926530a6f55_39 reached
  decide

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十九条（节选）　本办法自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af2c12cd3728_29 := reached 20070901
theorem rule_af2c12cd3728_29 (d : Nat) (h : check_af2c12cd3728_29 d) (later : Nat) (le : d ≤ later) :
    check_af2c12cd3728_29 later := reached_later h le
example : ¬ check_af2c12cd3728_29 20070831 ∧ check_af2c12cd3728_29 20070901 := by
  unfold check_af2c12cd3728_29 reached
  decide

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十九条（节选）　本办法自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d192356ce639_49 := reached 20170101
theorem rule_d192356ce639_49 (d : Nat) (h : check_d192356ce639_49 d) (later : Nat) (le : d ≤ later) :
    check_d192356ce639_49 later := reached_later h le
example : ¬ check_d192356ce639_49 20161231 ∧ check_d192356ce639_49 20170101 := by
  unfold check_d192356ce639_49 reached
  decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第九十四条（节选）　本办法自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4729a5747ba5_94 := reached 20050101
theorem rule_4729a5747ba5_94 (d : Nat) (h : check_4729a5747ba5_94 d) (later : Nat) (le : d ≤ later) :
    check_4729a5747ba5_94 later := reached_later h le
example : ¬ check_4729a5747ba5_94 20041231 ∧ check_4729a5747ba5_94 20050101 := by
  unfold check_4729a5747ba5_94 reached
  decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e4272cdcfeb_32 (published day : Nat) := reached published day
theorem rule_0e4272cdcfeb_32 (published d later : Nat) (h : check_0e4272cdcfeb_32 published d) (le : d ≤ later) :
    check_0e4272cdcfeb_32 published later := reached_later h le
example : ¬ check_0e4272cdcfeb_32 20240229 20240228 := by
  unfold check_0e4272cdcfeb_32 reached
  decide
example : check_0e4272cdcfeb_32 20240229 20240229 ∧ check_0e4272cdcfeb_32 20240229 20240301 := by
  unfold check_0e4272cdcfeb_32 reached
  decide

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三十七条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ca0daf1bf8e_37 := reached 20180901
theorem rule_0ca0daf1bf8e_37 (d : Nat) (h : check_0ca0daf1bf8e_37 d) (later : Nat) (le : d ≤ later) :
    check_0ca0daf1bf8e_37 later := reached_later h le
example : ¬ check_0ca0daf1bf8e_37 20180831 ∧ check_0ca0daf1bf8e_37 20180901 := by
  unfold check_0ca0daf1bf8e_37 reached
  decide

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第三十六条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a0607183667_36 := reached 20130301
theorem rule_6a0607183667_36 (d : Nat) (h : check_6a0607183667_36 d) (later : Nat) (le : d ≤ later) :
    check_6a0607183667_36 later := reached_later h le
example : ¬ check_6a0607183667_36 20130228 ∧ check_6a0607183667_36 20130301 := by
  unfold check_6a0607183667_36 reached
  decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三十八条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18b91f7b3923_38 := reached 20060101
theorem rule_18b91f7b3923_38 (d : Nat) (h : check_18b91f7b3923_38 d) (later : Nat) (le : d ≤ later) :
    check_18b91f7b3923_38 later := reached_later h le
example : ¬ check_18b91f7b3923_38 20051231 ∧ check_18b91f7b3923_38 20060101 := by
  unfold check_18b91f7b3923_38 reached
  decide

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第四十六条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2398f0b83a2f_46 := reached 20230901
theorem rule_2398f0b83a2f_46 (d : Nat) (h : check_2398f0b83a2f_46 d) (later : Nat) (le : d ≤ later) :
    check_2398f0b83a2f_46 later := reached_later h le
example : ¬ check_2398f0b83a2f_46 20230831 ∧ check_2398f0b83a2f_46 20230901 := by
  unfold check_2398f0b83a2f_46 reached
  decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第五十条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b38087747f40_50 := reached 20020101
theorem rule_b38087747f40_50 (d : Nat) (h : check_b38087747f40_50 d) (later : Nat) (le : d ≤ later) :
    check_b38087747f40_50 later := reached_later h le
example : ¬ check_b38087747f40_50 20011231 ∧ check_b38087747f40_50 20020101 := by
  unfold check_b38087747f40_50 reached
  decide

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第四十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_638e27c35494_40 := reached 20150101
theorem rule_638e27c35494_40 (d : Nat) (h : check_638e27c35494_40 d) (later : Nat) (le : d ≤ later) :
    check_638e27c35494_40 later := reached_later h le
example : ¬ check_638e27c35494_40 20141231 ∧ check_638e27c35494_40 20150101 := by
  unfold check_638e27c35494_40 reached
  decide

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十九条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce976d69f611_39 := reached 20190301
theorem rule_ce976d69f611_39 (d : Nat) (h : check_ce976d69f611_39 d) (later : Nat) (le : d ≤ later) :
    check_ce976d69f611_39 later := reached_later h le
example : ¬ check_ce976d69f611_39 20190228 ∧ check_ce976d69f611_39 20190301 := by
  unfold check_ce976d69f611_39 reached
  decide

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_772230c88c82_32 (published day : Nat) := reached published day
theorem rule_772230c88c82_32 (published d later : Nat) (h : check_772230c88c82_32 published d) (le : d ≤ later) :
    check_772230c88c82_32 published later := reached_later h le
example : ¬ check_772230c88c82_32 20240229 20240228 := by
  unfold check_772230c88c82_32 reached
  decide
example : check_772230c88c82_32 20240229 20240229 ∧ check_772230c88c82_32 20240229 20240301 := by
  unfold check_772230c88c82_32 reached
  decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dd7ebcc7278_39 (published day : Nat) := reached published day
theorem rule_6dd7ebcc7278_39 (published d later : Nat) (h : check_6dd7ebcc7278_39 published d) (le : d ≤ later) :
    check_6dd7ebcc7278_39 published later := reached_later h le
example : ¬ check_6dd7ebcc7278_39 20240229 20240228 := by
  unfold check_6dd7ebcc7278_39 reached
  decide
example : check_6dd7ebcc7278_39 20240229 20240229 ∧ check_6dd7ebcc7278_39 20240229 20240301 := by
  unfold check_6dd7ebcc7278_39 reached
  decide

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第三十八条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f1c61244536_38 := reached 20110701
theorem rule_8f1c61244536_38 (d : Nat) (h : check_8f1c61244536_38 d) (later : Nat) (le : d ≤ later) :
    check_8f1c61244536_38 later := reached_later h le
example : ¬ check_8f1c61244536_38 20110630 ∧ check_8f1c61244536_38 20110701 := by
  unfold check_8f1c61244536_38 reached
  decide

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第二十五条（节选）　本办法自2021年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85f02f3fc469_25 := reached 20210101
theorem rule_85f02f3fc469_25 (d : Nat) (h : check_85f02f3fc469_25 d) (later : Nat) (le : d ≤ later) :
    check_85f02f3fc469_25 later := reached_later h le
example : ¬ check_85f02f3fc469_25 20201231 ∧ check_85f02f3fc469_25 20210101 := by
  unfold check_85f02f3fc469_25 reached
  decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第六十二条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8ccdbd0218a_62 := reached 20250701
theorem rule_b8ccdbd0218a_62 (d : Nat) (h : check_b8ccdbd0218a_62 d) (later : Nat) (le : d ≤ later) :
    check_b8ccdbd0218a_62 later := reached_later h le
example : ¬ check_b8ccdbd0218a_62 20250630 ∧ check_b8ccdbd0218a_62 20250701 := by
  unfold check_b8ccdbd0218a_62 reached
  decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第六十二条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1eefdaebe9d_62 := reached 20021201
theorem rule_d1eefdaebe9d_62 (d : Nat) (h : check_d1eefdaebe9d_62 d) (later : Nat) (le : d ≤ later) :
    check_d1eefdaebe9d_62 later := reached_later h le
example : ¬ check_d1eefdaebe9d_62 20021130 ∧ check_d1eefdaebe9d_62 20021201 := by
  unfold check_d1eefdaebe9d_62 reached
  decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第四十一条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86d81edf253f_41 := reached 20170901
theorem rule_86d81edf253f_41 (d : Nat) (h : check_86d81edf253f_41 d) (later : Nat) (le : d ≤ later) :
    check_86d81edf253f_41 later := reached_later h le
example : ¬ check_86d81edf253f_41 20170831 ∧ check_86d81edf253f_41 20170901 := by
  unfold check_86d81edf253f_41 reached
  decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第四十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f43aa8b1966_45 := reached 20210101
theorem rule_4f43aa8b1966_45 (d : Nat) (h : check_4f43aa8b1966_45 d) (later : Nat) (le : d ≤ later) :
    check_4f43aa8b1966_45 later := reached_later h le
example : ¬ check_4f43aa8b1966_45 20201231 ∧ check_4f43aa8b1966_45 20210101 := by
  unfold check_4f43aa8b1966_45 reached
  decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十九条（节选）　本办法自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0dd1ae32a6b_59 := reached 20050901
theorem rule_f0dd1ae32a6b_59 (d : Nat) (h : check_f0dd1ae32a6b_59 d) (later : Nat) (le : d ≤ later) :
    check_f0dd1ae32a6b_59 later := reached_later h le
example : ¬ check_f0dd1ae32a6b_59 20050831 ∧ check_f0dd1ae32a6b_59 20050901 := by
  unfold check_f0dd1ae32a6b_59 reached
  decide

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第二十七条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a376b6d26471_27 := reached 20040101
theorem rule_a376b6d26471_27 (d : Nat) (h : check_a376b6d26471_27 d) (later : Nat) (le : d ≤ later) :
    check_a376b6d26471_27 later := reached_later h le
example : ¬ check_a376b6d26471_27 20031231 ∧ check_a376b6d26471_27 20040101 := by
  unfold check_a376b6d26471_27 reached
  decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第四十二条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11f5a6be7026_42 := reached 20131001
theorem rule_11f5a6be7026_42 (d : Nat) (h : check_11f5a6be7026_42 d) (later : Nat) (le : d ≤ later) :
    check_11f5a6be7026_42 later := reached_later h le
example : ¬ check_11f5a6be7026_42 20130930 ∧ check_11f5a6be7026_42 20131001 := by
  unfold check_11f5a6be7026_42 reached
  decide

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四十九条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f7b732711b3_49 := reached 20101001
theorem rule_1f7b732711b3_49 (d : Nat) (h : check_1f7b732711b3_49 d) (later : Nat) (le : d ≤ later) :
    check_1f7b732711b3_49 later := reached_later h le
example : ¬ check_1f7b732711b3_49 20100930 ∧ check_1f7b732711b3_49 20101001 := by
  unfold check_1f7b732711b3_49 reached
  decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第五十七条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe8bf1208709_57 := reached 20081201
theorem rule_fe8bf1208709_57 (d : Nat) (h : check_fe8bf1208709_57 d) (later : Nat) (le : d ≤ later) :
    check_fe8bf1208709_57 later := reached_later h le
example : ¬ check_fe8bf1208709_57 20081130 ∧ check_fe8bf1208709_57 20081201 := by
  unfold check_fe8bf1208709_57 reached
  decide

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第二十五条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8722c52b9c5c_25 := reached 20121201
theorem rule_8722c52b9c5c_25 (d : Nat) (h : check_8722c52b9c5c_25 d) (later : Nat) (le : d ≤ later) :
    check_8722c52b9c5c_25 later := reached_later h le
example : ¬ check_8722c52b9c5c_25 20121130 ∧ check_8722c52b9c5c_25 20121201 := by
  unfold check_8722c52b9c5c_25 reached
  decide

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01531b6967f5_27 (published day : Nat) := reached published day
theorem rule_01531b6967f5_27 (published d later : Nat) (h : check_01531b6967f5_27 published d) (le : d ≤ later) :
    check_01531b6967f5_27 published later := reached_later h le
example : ¬ check_01531b6967f5_27 20240229 20240228 := by
  unfold check_01531b6967f5_27 reached
  decide
example : check_01531b6967f5_27 20240229 20240229 ∧ check_01531b6967f5_27 20240229 20240301 := by
  unfold check_01531b6967f5_27 reached
  decide

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第三十四条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19e7972f0834_34 := reached 20091001
theorem rule_19e7972f0834_34 (d : Nat) (h : check_19e7972f0834_34 d) (later : Nat) (le : d ≤ later) :
    check_19e7972f0834_34 later := reached_later h le
example : ¬ check_19e7972f0834_34 20090930 ∧ check_19e7972f0834_34 20091001 := by
  unfold check_19e7972f0834_34 reached
  decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第五十六条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1afa8a0a96d5_56 := reached 20080301
theorem rule_1afa8a0a96d5_56 (d : Nat) (h : check_1afa8a0a96d5_56 d) (later : Nat) (le : d ≤ later) :
    check_1afa8a0a96d5_56 later := reached_later h le
example : ¬ check_1afa8a0a96d5_56 20080229 ∧ check_1afa8a0a96d5_56 20080301 := by
  unfold check_1afa8a0a96d5_56 reached
  decide

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第四十一条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52ff6c746df4_41 := reached 20170301
theorem rule_52ff6c746df4_41 (d : Nat) (h : check_52ff6c746df4_41 d) (later : Nat) (le : d ≤ later) :
    check_52ff6c746df4_41 later := reached_later h le
example : ¬ check_52ff6c746df4_41 20170228 ∧ check_52ff6c746df4_41 20170301 := by
  unfold check_52ff6c746df4_41 reached
  decide

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第二十四条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e47aae4d68ce_24 := reached 20080301
theorem rule_e47aae4d68ce_24 (d : Nat) (h : check_e47aae4d68ce_24 d) (later : Nat) (le : d ≤ later) :
    check_e47aae4d68ce_24 later := reached_later h le
example : ¬ check_e47aae4d68ce_24 20080229 ∧ check_e47aae4d68ce_24 20080301 := by
  unfold check_e47aae4d68ce_24 reached
  decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第三十七条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65a5093646bd_37 := reached 20050501
theorem rule_65a5093646bd_37 (d : Nat) (h : check_65a5093646bd_37 d) (later : Nat) (le : d ≤ later) :
    check_65a5093646bd_37 later := reached_later h le
example : ¬ check_65a5093646bd_37 20050430 ∧ check_65a5093646bd_37 20050501 := by
  unfold check_65a5093646bd_37 reached
  decide

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第五十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_900383ee45fc_50 := reached 20170301
theorem rule_900383ee45fc_50 (d : Nat) (h : check_900383ee45fc_50 d) (later : Nat) (le : d ≤ later) :
    check_900383ee45fc_50 later := reached_later h le
example : ¬ check_900383ee45fc_50 20170228 ∧ check_900383ee45fc_50 20170301 := by
  unfold check_900383ee45fc_50 reached
  decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第二十六条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81b35950058a_26 := reached 20061101
theorem rule_81b35950058a_26 (d : Nat) (h : check_81b35950058a_26 d) (later : Nat) (le : d ≤ later) :
    check_81b35950058a_26 later := reached_later h le
example : ¬ check_81b35950058a_26 20061031 ∧ check_81b35950058a_26 20061101 := by
  unfold check_81b35950058a_26 reached
  decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第五十八条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4af4c06e380b_58 := reached 20220701
theorem rule_4af4c06e380b_58 (d : Nat) (h : check_4af4c06e380b_58 d) (later : Nat) (le : d ≤ later) :
    check_4af4c06e380b_58 later := reached_later h le
example : ¬ check_4af4c06e380b_58 20220630 ∧ check_4af4c06e380b_58 20220701 := by
  unfold check_4af4c06e380b_58 reached
  decide

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第七十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56943767deaf_70 := reached 20260101
theorem rule_56943767deaf_70 (d : Nat) (h : check_56943767deaf_70 d) (later : Nat) (le : d ≤ later) :
    check_56943767deaf_70 later := reached_later h le
example : ¬ check_56943767deaf_70 20251231 ∧ check_56943767deaf_70 20260101 := by
  unfold check_56943767deaf_70 reached
  decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d758c040305c_47 (published day : Nat) := reached published day
theorem rule_d758c040305c_47 (published d later : Nat) (h : check_d758c040305c_47 published d) (le : d ≤ later) :
    check_d758c040305c_47 published later := reached_later h le
example : ¬ check_d758c040305c_47 20240229 20240228 := by
  unfold check_d758c040305c_47 reached
  decide
example : check_d758c040305c_47 20240229 20240229 ∧ check_d758c040305c_47 20240229 20240301 := by
  unfold check_d758c040305c_47 reached
  decide

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第三十三条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ebf19f43179_33 := reached 20000101
theorem rule_8ebf19f43179_33 (d : Nat) (h : check_8ebf19f43179_33 d) (later : Nat) (le : d ≤ later) :
    check_8ebf19f43179_33 later := reached_later h le
example : ¬ check_8ebf19f43179_33 19991231 ∧ check_8ebf19f43179_33 20000101 := by
  unfold check_8ebf19f43179_33 reached
  decide

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07071f8c04c6_26 (published day : Nat) := reached published day
theorem rule_07071f8c04c6_26 (published d later : Nat) (h : check_07071f8c04c6_26 published d) (le : d ≤ later) :
    check_07071f8c04c6_26 published later := reached_later h le
example : ¬ check_07071f8c04c6_26 20240229 20240228 := by
  unfold check_07071f8c04c6_26 reached
  decide
example : check_07071f8c04c6_26 20240229 20240229 ∧ check_07071f8c04c6_26 20240229 20240301 := by
  unfold check_07071f8c04c6_26 reached
  decide

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第三十七条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0be0ffad8fe_37 := reached 20171201
theorem rule_e0be0ffad8fe_37 (d : Nat) (h : check_e0be0ffad8fe_37 d) (later : Nat) (le : d ≤ later) :
    check_e0be0ffad8fe_37 later := reached_later h le
example : ¬ check_e0be0ffad8fe_37 20171130 ∧ check_e0be0ffad8fe_37 20171201 := by
  unfold check_e0be0ffad8fe_37 reached
  decide

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第四十八条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b529a425401_48 := reached 20120601
theorem rule_3b529a425401_48 (d : Nat) (h : check_3b529a425401_48 d) (later : Nat) (le : d ≤ later) :
    check_3b529a425401_48 later := reached_later h le
example : ¬ check_3b529a425401_48 20120531 ∧ check_3b529a425401_48 20120601 := by
  unfold check_3b529a425401_48 reached
  decide

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第十条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_547eb08acc24_10 := reached 20160101
theorem rule_547eb08acc24_10 (d : Nat) (h : check_547eb08acc24_10 d) (later : Nat) (le : d ≤ later) :
    check_547eb08acc24_10 later := reached_later h le
example : ¬ check_547eb08acc24_10 20151231 ∧ check_547eb08acc24_10 20160101 := by
  unfold check_547eb08acc24_10 reached
  decide

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第三十五条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53e5fc70fc1e_35 := reached 20210601
theorem rule_53e5fc70fc1e_35 (d : Nat) (h : check_53e5fc70fc1e_35 d) (later : Nat) (le : d ≤ later) :
    check_53e5fc70fc1e_35 later := reached_later h le
example : ¬ check_53e5fc70fc1e_35 20210531 ∧ check_53e5fc70fc1e_35 20210601 := by
  unfold check_53e5fc70fc1e_35 reached
  decide

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第三十三条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc1593e02c5e_33 := reached 20070101
theorem rule_bc1593e02c5e_33 (d : Nat) (h : check_bc1593e02c5e_33 d) (later : Nat) (le : d ≤ later) :
    check_bc1593e02c5e_33 later := reached_later h le
example : ¬ check_bc1593e02c5e_33 20061231 ∧ check_bc1593e02c5e_33 20070101 := by
  unfold check_bc1593e02c5e_33 reached
  decide

/- 《山西省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f
原文节选
第五条（节选）　本规定自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e369b65992a2_5 := reached 20061101
theorem rule_e369b65992a2_5 (d : Nat) (h : check_e369b65992a2_5 d) (later : Nat) (le : d ≤ later) :
    check_e369b65992a2_5 later := reached_later h le
example : ¬ check_e369b65992a2_5 20061031 ∧ check_e369b65992a2_5 20061101 := by
  unfold check_e369b65992a2_5 reached
  decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第二十八条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8412fa87a1a9_28 := reached 20090101
theorem rule_8412fa87a1a9_28 (d : Nat) (h : check_8412fa87a1a9_28 d) (later : Nat) (le : d ≤ later) :
    check_8412fa87a1a9_28 later := reached_later h le
example : ¬ check_8412fa87a1a9_28 20081231 ∧ check_8412fa87a1a9_28 20090101 := by
  unfold check_8412fa87a1a9_28 reached
  decide

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2127be64680_36 (published day : Nat) := reached published day
theorem rule_e2127be64680_36 (published d later : Nat) (h : check_e2127be64680_36 published d) (le : d ≤ later) :
    check_e2127be64680_36 published later := reached_later h le
example : ¬ check_e2127be64680_36 20240229 20240228 := by
  unfold check_e2127be64680_36 reached
  decide
example : check_e2127be64680_36 20240229 20240229 ∧ check_e2127be64680_36 20240229 20240301 := by
  unfold check_e2127be64680_36 reached
  decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第四十四条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a109722ec7b_44 := reached 20110101
theorem rule_0a109722ec7b_44 (d : Nat) (h : check_0a109722ec7b_44 d) (later : Nat) (le : d ≤ later) :
    check_0a109722ec7b_44 later := reached_later h le
example : ¬ check_0a109722ec7b_44 20101231 ∧ check_0a109722ec7b_44 20110101 := by
  unfold check_0a109722ec7b_44 reached
  decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第五十三条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b45f786b6136_53 := reached 20020901
theorem rule_b45f786b6136_53 (d : Nat) (h : check_b45f786b6136_53 d) (later : Nat) (le : d ≤ later) :
    check_b45f786b6136_53 later := reached_later h le
example : ¬ check_b45f786b6136_53 20020831 ∧ check_b45f786b6136_53 20020901 := by
  unfold check_b45f786b6136_53 reached
  decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第五十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4b156ea0d40_50 := reached 20220101
theorem rule_b4b156ea0d40_50 (d : Nat) (h : check_b4b156ea0d40_50 d) (later : Nat) (le : d ≤ later) :
    check_b4b156ea0d40_50 later := reached_later h le
example : ¬ check_b4b156ea0d40_50 20211231 ∧ check_b4b156ea0d40_50 20220101 := by
  unfold check_b4b156ea0d40_50 reached
  decide

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第三十四条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbf45a24c78a_34 := reached 20081001
theorem rule_cbf45a24c78a_34 (d : Nat) (h : check_cbf45a24c78a_34 d) (later : Nat) (le : d ≤ later) :
    check_cbf45a24c78a_34 later := reached_later h le
example : ¬ check_cbf45a24c78a_34 20080930 ∧ check_cbf45a24c78a_34 20081001 := by
  unfold check_cbf45a24c78a_34 reached
  decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第五十一条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b799e172a21_51 := reached 20070101
theorem rule_3b799e172a21_51 (d : Nat) (h : check_3b799e172a21_51 d) (later : Nat) (le : d ≤ later) :
    check_3b799e172a21_51 later := reached_later h le
example : ¬ check_3b799e172a21_51 20061231 ∧ check_3b799e172a21_51 20070101 := by
  unfold check_3b799e172a21_51 reached
  decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第四十七条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e87f9fb5337d_47 := reached 20180501
theorem rule_e87f9fb5337d_47 (d : Nat) (h : check_e87f9fb5337d_47 d) (later : Nat) (le : d ≤ later) :
    check_e87f9fb5337d_47 later := reached_later h le
example : ¬ check_e87f9fb5337d_47 20180430 ∧ check_e87f9fb5337d_47 20180501 := by
  unfold check_e87f9fb5337d_47 reached
  decide

end LocalLaw.Supplement
