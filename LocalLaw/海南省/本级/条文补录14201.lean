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

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第五十二条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9227e2f3ffe9_52 := reached 20110201
theorem rule_9227e2f3ffe9_52 (d : Nat) (h : check_9227e2f3ffe9_52 d) (later : Nat) (le : d ≤ later) :
    check_9227e2f3ffe9_52 later := reached_later h le
example : ¬ check_9227e2f3ffe9_52 20110131 ∧ check_9227e2f3ffe9_52 20110201 := by
  unfold check_9227e2f3ffe9_52 reached
  decide

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第四十五条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_498efbd5e64d_45 := reached 20260501
theorem rule_498efbd5e64d_45 (d : Nat) (h : check_498efbd5e64d_45 d) (later : Nat) (le : d ≤ later) :
    check_498efbd5e64d_45 later := reached_later h le
example : ¬ check_498efbd5e64d_45 20260430 ∧ check_498efbd5e64d_45 20260501 := by
  unfold check_498efbd5e64d_45 reached
  decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第四十条（节选）　本规定自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d858a1088755_40 := reached 20090801
theorem rule_d858a1088755_40 (d : Nat) (h : check_d858a1088755_40 d) (later : Nat) (le : d ≤ later) :
    check_d858a1088755_40 later := reached_later h le
example : ¬ check_d858a1088755_40 20090731 ∧ check_d858a1088755_40 20090801 := by
  unfold check_d858a1088755_40 reached
  decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_817c99c75cae_33 (published day : Nat) := reached published day
theorem rule_817c99c75cae_33 (published d later : Nat) (h : check_817c99c75cae_33 published d) (le : d ≤ later) :
    check_817c99c75cae_33 published later := reached_later h le
example : ¬ check_817c99c75cae_33 20240229 20240228 := by
  unfold check_817c99c75cae_33 reached
  decide
example : check_817c99c75cae_33 20240229 20240229 ∧ check_817c99c75cae_33 20240229 20240301 := by
  unfold check_817c99c75cae_33 reached
  decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第三十一条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a51730f02f87_31 := reached 20120501
theorem rule_a51730f02f87_31 (d : Nat) (h : check_a51730f02f87_31 d) (later : Nat) (le : d ≤ later) :
    check_a51730f02f87_31 later := reached_later h le
example : ¬ check_a51730f02f87_31 20120430 ∧ check_a51730f02f87_31 20120501 := by
  unfold check_a51730f02f87_31 reached
  decide

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3291d371061_17 (published day : Nat) := reached published day
theorem rule_f3291d371061_17 (published d later : Nat) (h : check_f3291d371061_17 published d) (le : d ≤ later) :
    check_f3291d371061_17 published later := reached_later h le
example : ¬ check_f3291d371061_17 20240229 20240228 := by
  unfold check_f3291d371061_17 reached
  decide
example : check_f3291d371061_17 20240229 20240229 ∧ check_f3291d371061_17 20240229 20240301 := by
  unfold check_f3291d371061_17 reached
  decide

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第二十四条（节选）　本规定自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_172da9795a45_24 := reached 20230101
theorem rule_172da9795a45_24 (d : Nat) (h : check_172da9795a45_24 d) (later : Nat) (le : d ≤ later) :
    check_172da9795a45_24 later := reached_later h le
example : ¬ check_172da9795a45_24 20221231 ∧ check_172da9795a45_24 20230101 := by
  unfold check_172da9795a45_24 reached
  decide

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第二十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcd7e591397f_20 (published day : Nat) := reached published day
theorem rule_fcd7e591397f_20 (published d later : Nat) (h : check_fcd7e591397f_20 published d) (le : d ≤ later) :
    check_fcd7e591397f_20 published later := reached_later h le
example : ¬ check_fcd7e591397f_20 20240229 20240228 := by
  unfold check_fcd7e591397f_20 reached
  decide
example : check_fcd7e591397f_20 20240229 20240229 ∧ check_fcd7e591397f_20 20240229 20240301 := by
  unfold check_fcd7e591397f_20 reached
  decide

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20dd169fba70_12 (published day : Nat) := reached published day
theorem rule_20dd169fba70_12 (published d later : Nat) (h : check_20dd169fba70_12 published d) (le : d ≤ later) :
    check_20dd169fba70_12 published later := reached_later h le
example : ¬ check_20dd169fba70_12 20240229 20240228 := by
  unfold check_20dd169fba70_12 reached
  decide
example : check_20dd169fba70_12 20240229 20240229 ∧ check_20dd169fba70_12 20240229 20240301 := by
  unfold check_20dd169fba70_12 reached
  decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第四十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03894ebd38e9_45 (published day : Nat) := reached published day
theorem rule_03894ebd38e9_45 (published d later : Nat) (h : check_03894ebd38e9_45 published d) (le : d ≤ later) :
    check_03894ebd38e9_45 published later := reached_later h le
example : ¬ check_03894ebd38e9_45 20240229 20240228 := by
  unfold check_03894ebd38e9_45 reached
  decide
example : check_03894ebd38e9_45 20240229 20240229 ∧ check_03894ebd38e9_45 20240229 20240301 := by
  unfold check_03894ebd38e9_45 reached
  decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第六十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b5ffb63b6d9_65 (published day : Nat) := reached published day
theorem rule_0b5ffb63b6d9_65 (published d later : Nat) (h : check_0b5ffb63b6d9_65 published d) (le : d ≤ later) :
    check_0b5ffb63b6d9_65 published later := reached_later h le
example : ¬ check_0b5ffb63b6d9_65 20240229 20240228 := by
  unfold check_0b5ffb63b6d9_65 reached
  decide
example : check_0b5ffb63b6d9_65 20240229 20240229 ∧ check_0b5ffb63b6d9_65 20240229 20240301 := by
  unfold check_0b5ffb63b6d9_65 reached
  decide

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十六条（节选）　本条例自2011年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1b660aa61e4_26 := reached 20110401
theorem rule_a1b660aa61e4_26 (d : Nat) (h : check_a1b660aa61e4_26 d) (later : Nat) (le : d ≤ later) :
    check_a1b660aa61e4_26 later := reached_later h le
example : ¬ check_a1b660aa61e4_26 20110331 ∧ check_a1b660aa61e4_26 20110401 := by
  unfold check_a1b660aa61e4_26 reached
  decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十七条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d9a3046d31d_47 := reached 20150101
theorem rule_3d9a3046d31d_47 (d : Nat) (h : check_3d9a3046d31d_47 d) (later : Nat) (le : d ≤ later) :
    check_3d9a3046d31d_47 later := reached_later h le
example : ¬ check_3d9a3046d31d_47 20141231 ∧ check_3d9a3046d31d_47 20150101 := by
  unfold check_3d9a3046d31d_47 reached
  decide

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70956bc8fbc7_14 (published day : Nat) := reached published day
theorem rule_70956bc8fbc7_14 (published d later : Nat) (h : check_70956bc8fbc7_14 published d) (le : d ≤ later) :
    check_70956bc8fbc7_14 published later := reached_later h le
example : ¬ check_70956bc8fbc7_14 20240229 20240228 := by
  unfold check_70956bc8fbc7_14 reached
  decide
example : check_70956bc8fbc7_14 20240229 20240229 ∧ check_70956bc8fbc7_14 20240229 20240301 := by
  unfold check_70956bc8fbc7_14 reached
  decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第五十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d41770e9370c_56 := reached 20140101
theorem rule_d41770e9370c_56 (d : Nat) (h : check_d41770e9370c_56 d) (later : Nat) (le : d ≤ later) :
    check_d41770e9370c_56 later := reached_later h le
example : ¬ check_d41770e9370c_56 20131231 ∧ check_d41770e9370c_56 20140101 := by
  unfold check_d41770e9370c_56 reached
  decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第四十五条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d894aa28dd8_45 := reached 20140801
theorem rule_0d894aa28dd8_45 (d : Nat) (h : check_0d894aa28dd8_45 d) (later : Nat) (le : d ≤ later) :
    check_0d894aa28dd8_45 later := reached_later h le
example : ¬ check_0d894aa28dd8_45 20140731 ∧ check_0d894aa28dd8_45 20140801 := by
  unfold check_0d894aa28dd8_45 reached
  decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f7d5215997a_29 (published day : Nat) := reached published day
theorem rule_3f7d5215997a_29 (published d later : Nat) (h : check_3f7d5215997a_29 published d) (le : d ≤ later) :
    check_3f7d5215997a_29 published later := reached_later h le
example : ¬ check_3f7d5215997a_29 20240229 20240228 := by
  unfold check_3f7d5215997a_29 reached
  decide
example : check_3f7d5215997a_29 20240229 20240229 ∧ check_3f7d5215997a_29 20240229 20240301 := by
  unfold check_3f7d5215997a_29 reached
  decide

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二十九条（节选）　本规定自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd1d39290ad4_29 := reached 20250101
theorem rule_bd1d39290ad4_29 (d : Nat) (h : check_bd1d39290ad4_29 d) (later : Nat) (le : d ≤ later) :
    check_bd1d39290ad4_29 later := reached_later h le
example : ¬ check_bd1d39290ad4_29 20241231 ∧ check_bd1d39290ad4_29 20250101 := by
  unfold check_bd1d39290ad4_29 reached
  decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第八十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f96c7ddec92d_80 (published day : Nat) := reached published day
theorem rule_f96c7ddec92d_80 (published d later : Nat) (h : check_f96c7ddec92d_80 published d) (le : d ≤ later) :
    check_f96c7ddec92d_80 published later := reached_later h le
example : ¬ check_f96c7ddec92d_80 20240229 20240228 := by
  unfold check_f96c7ddec92d_80 reached
  decide
example : check_f96c7ddec92d_80 20240229 20240229 ∧ check_f96c7ddec92d_80 20240229 20240301 := by
  unfold check_f96c7ddec92d_80 reached
  decide

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第三十条（节选）　本规定自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd9f468901c0_30 := reached 20080101
theorem rule_cd9f468901c0_30 (d : Nat) (h : check_cd9f468901c0_30 d) (later : Nat) (le : d ≤ later) :
    check_cd9f468901c0_30 later := reached_later h le
example : ¬ check_cd9f468901c0_30 20071231 ∧ check_cd9f468901c0_30 20080101 := by
  unfold check_cd9f468901c0_30 reached
  decide

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce186ae79d0c_42 := reached 20210101
theorem rule_ce186ae79d0c_42 (d : Nat) (h : check_ce186ae79d0c_42 d) (later : Nat) (le : d ≤ later) :
    check_ce186ae79d0c_42 later := reached_later h le
example : ¬ check_ce186ae79d0c_42 20201231 ∧ check_ce186ae79d0c_42 20210101 := by
  unfold check_ce186ae79d0c_42 reached
  decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第四十二条（节选）　本规定自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85a1932dad39_42 := reached 20060901
theorem rule_85a1932dad39_42 (d : Nat) (h : check_85a1932dad39_42 d) (later : Nat) (le : d ≤ later) :
    check_85a1932dad39_42 later := reached_later h le
example : ¬ check_85a1932dad39_42 20060831 ∧ check_85a1932dad39_42 20060901 := by
  unfold check_85a1932dad39_42 reached
  decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第四十条（节选）　本规定自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_615757c8efba_40 := reached 20131101
theorem rule_615757c8efba_40 (d : Nat) (h : check_615757c8efba_40 d) (later : Nat) (le : d ≤ later) :
    check_615757c8efba_40 later := reached_later h le
example : ¬ check_615757c8efba_40 20131031 ∧ check_615757c8efba_40 20131101 := by
  unfold check_615757c8efba_40 reached
  decide

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三十六条（节选）　本条例自2001年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3becb9c2f46d_36 := reached 20010601
theorem rule_3becb9c2f46d_36 (d : Nat) (h : check_3becb9c2f46d_36 d) (later : Nat) (le : d ≤ later) :
    check_3becb9c2f46d_36 later := reached_later h le
example : ¬ check_3becb9c2f46d_36 20010531 ∧ check_3becb9c2f46d_36 20010601 := by
  unfold check_3becb9c2f46d_36 reached
  decide

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c556b32112ac_17 (published day : Nat) := reached published day
theorem rule_c556b32112ac_17 (published d later : Nat) (h : check_c556b32112ac_17 published d) (le : d ≤ later) :
    check_c556b32112ac_17 published later := reached_later h le
example : ¬ check_c556b32112ac_17 20240229 20240228 := by
  unfold check_c556b32112ac_17 reached
  decide
example : check_c556b32112ac_17 20240229 20240229 ∧ check_c556b32112ac_17 20240229 20240301 := by
  unfold check_c556b32112ac_17 reached
  decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五十五条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21ef2179a007_55 := reached 20081101
theorem rule_21ef2179a007_55 (d : Nat) (h : check_21ef2179a007_55 d) (later : Nat) (le : d ≤ later) :
    check_21ef2179a007_55 later := reached_later h le
example : ¬ check_21ef2179a007_55 20081031 ∧ check_21ef2179a007_55 20081101 := by
  unfold check_21ef2179a007_55 reached
  decide

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第二十五条（节选）　本规定自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2cb58eb95cb1_25 := reached 20110701
theorem rule_2cb58eb95cb1_25 (d : Nat) (h : check_2cb58eb95cb1_25 d) (later : Nat) (le : d ≤ later) :
    check_2cb58eb95cb1_25 later := reached_later h le
example : ¬ check_2cb58eb95cb1_25 20110630 ∧ check_2cb58eb95cb1_25 20110701 := by
  unfold check_2cb58eb95cb1_25 reached
  decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第三十七条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f50b929bac03_37 := reached 20210501
theorem rule_f50b929bac03_37 (d : Nat) (h : check_f50b929bac03_37 d) (later : Nat) (le : d ≤ later) :
    check_f50b929bac03_37 later := reached_later h le
example : ¬ check_f50b929bac03_37 20210430 ∧ check_f50b929bac03_37 20210501 := by
  unfold check_f50b929bac03_37 reached
  decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第六十二条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_062b51c15ee9_62 := reached 20111201
theorem rule_062b51c15ee9_62 (d : Nat) (h : check_062b51c15ee9_62 d) (later : Nat) (le : d ≤ later) :
    check_062b51c15ee9_62 later := reached_later h le
example : ¬ check_062b51c15ee9_62 20111130 ∧ check_062b51c15ee9_62 20111201 := by
  unfold check_062b51c15ee9_62 reached
  decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第三十二条（节选）　本条例自1994年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5be887f8ce9a_32 := reached 19940101
theorem rule_5be887f8ce9a_32 (d : Nat) (h : check_5be887f8ce9a_32 d) (later : Nat) (le : d ≤ later) :
    check_5be887f8ce9a_32 later := reached_later h le
example : ¬ check_5be887f8ce9a_32 19931231 ∧ check_5be887f8ce9a_32 19940101 := by
  unfold check_5be887f8ce9a_32 reached
  decide

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第三十一条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb8c9920aa3f_31 := reached 20100601
theorem rule_fb8c9920aa3f_31 (d : Nat) (h : check_fb8c9920aa3f_31 d) (later : Nat) (le : d ≤ later) :
    check_fb8c9920aa3f_31 later := reached_later h le
example : ¬ check_fb8c9920aa3f_31 20100531 ∧ check_fb8c9920aa3f_31 20100601 := by
  unfold check_fb8c9920aa3f_31 reached
  decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第五十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aeadc4615c3a_50 := reached 20090101
theorem rule_aeadc4615c3a_50 (d : Nat) (h : check_aeadc4615c3a_50 d) (later : Nat) (le : d ≤ later) :
    check_aeadc4615c3a_50 later := reached_later h le
example : ¬ check_aeadc4615c3a_50 20081231 ∧ check_aeadc4615c3a_50 20090101 := by
  unfold check_aeadc4615c3a_50 reached
  decide

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十九条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efdd6ec6e3bf_49 := reached 20200801
theorem rule_efdd6ec6e3bf_49 (d : Nat) (h : check_efdd6ec6e3bf_49 d) (later : Nat) (le : d ≤ later) :
    check_efdd6ec6e3bf_49 later := reached_later h le
example : ¬ check_efdd6ec6e3bf_49 20200731 ∧ check_efdd6ec6e3bf_49 20200801 := by
  unfold check_efdd6ec6e3bf_49 reached
  decide

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五十七条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9693e8ff41f2_57 := reached 20191101
theorem rule_9693e8ff41f2_57 (d : Nat) (h : check_9693e8ff41f2_57 d) (later : Nat) (le : d ≤ later) :
    check_9693e8ff41f2_57 later := reached_later h le
example : ¬ check_9693e8ff41f2_57 20191031 ∧ check_9693e8ff41f2_57 20191101 := by
  unfold check_9693e8ff41f2_57 reached
  decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第五十一条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d7c3fc23df0_51 := reached 20190301
theorem rule_2d7c3fc23df0_51 (d : Nat) (h : check_2d7c3fc23df0_51 d) (later : Nat) (le : d ≤ later) :
    check_2d7c3fc23df0_51 later := reached_later h le
example : ¬ check_2d7c3fc23df0_51 20190228 ∧ check_2d7c3fc23df0_51 20190301 := by
  unfold check_2d7c3fc23df0_51 reached
  decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第三十六条（节选）　本规定自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca28d14acef3_36 := reached 20090101
theorem rule_ca28d14acef3_36 (d : Nat) (h : check_ca28d14acef3_36 d) (later : Nat) (le : d ≤ later) :
    check_ca28d14acef3_36 later := reached_later h le
example : ¬ check_ca28d14acef3_36 20081231 ∧ check_ca28d14acef3_36 20090101 := by
  unfold check_ca28d14acef3_36 reached
  decide

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第十四条（节选）　本规定自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01f12d90b26e_14 := reached 20230101
theorem rule_01f12d90b26e_14 (d : Nat) (h : check_01f12d90b26e_14 d) (later : Nat) (le : d ≤ later) :
    check_01f12d90b26e_14 later := reached_later h le
example : ¬ check_01f12d90b26e_14 20221231 ∧ check_01f12d90b26e_14 20230101 := by
  unfold check_01f12d90b26e_14 reached
  decide

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十九条（节选）　本办法自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad1ec645f7f7_59 := reached 20110301
theorem rule_ad1ec645f7f7_59 (d : Nat) (h : check_ad1ec645f7f7_59 d) (later : Nat) (le : d ≤ later) :
    check_ad1ec645f7f7_59 later := reached_later h le
example : ¬ check_ad1ec645f7f7_59 20110228 ∧ check_ad1ec645f7f7_59 20110301 := by
  unfold check_ad1ec645f7f7_59 reached
  decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第三十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a51a2802384c_37 (published day : Nat) := reached published day
theorem rule_a51a2802384c_37 (published d later : Nat) (h : check_a51a2802384c_37 published d) (le : d ≤ later) :
    check_a51a2802384c_37 published later := reached_later h le
example : ¬ check_a51a2802384c_37 20240229 20240228 := by
  unfold check_a51a2802384c_37 reached
  decide
example : check_a51a2802384c_37 20240229 20240229 ∧ check_a51a2802384c_37 20240229 20240301 := by
  unfold check_a51a2802384c_37 reached
  decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第四十四条（节选）　本办法自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12f4262db827_44 := reached 20061001
theorem rule_12f4262db827_44 (d : Nat) (h : check_12f4262db827_44 d) (later : Nat) (le : d ≤ later) :
    check_12f4262db827_44 later := reached_later h le
example : ¬ check_12f4262db827_44 20060930 ∧ check_12f4262db827_44 20061001 := by
  unfold check_12f4262db827_44 reached
  decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第五十四条（节选）　本办法自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bb9efee1002_54 := reached 20101101
theorem rule_2bb9efee1002_54 (d : Nat) (h : check_2bb9efee1002_54 d) (later : Nat) (le : d ≤ later) :
    check_2bb9efee1002_54 later := reached_later h le
example : ¬ check_2bb9efee1002_54 20101031 ∧ check_2bb9efee1002_54 20101101 := by
  unfold check_2bb9efee1002_54 reached
  decide

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二十七条（节选）　本办法自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93a2bf78f879_27 := reached 20101001
theorem rule_93a2bf78f879_27 (d : Nat) (h : check_93a2bf78f879_27 d) (later : Nat) (le : d ≤ later) :
    check_93a2bf78f879_27 later := reached_later h le
example : ¬ check_93a2bf78f879_27 20100930 ∧ check_93a2bf78f879_27 20101001 := by
  unfold check_93a2bf78f879_27 reached
  decide

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第三十八条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b63f335a2243_38 := reached 20100101
theorem rule_b63f335a2243_38 (d : Nat) (h : check_b63f335a2243_38 d) (later : Nat) (le : d ≤ later) :
    check_b63f335a2243_38 later := reached_later h le
example : ¬ check_b63f335a2243_38 20091231 ∧ check_b63f335a2243_38 20100101 := by
  unfold check_b63f335a2243_38 reached
  decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十九条（节选）　本规定自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b30070b3e33a_39 := reached 20070501
theorem rule_b30070b3e33a_39 (d : Nat) (h : check_b30070b3e33a_39 d) (later : Nat) (le : d ≤ later) :
    check_b30070b3e33a_39 later := reached_later h le
example : ¬ check_b30070b3e33a_39 20070430 ∧ check_b30070b3e33a_39 20070501 := by
  unfold check_b30070b3e33a_39 reached
  decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十九条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcd4a79e07d1_49 := reached 20110101
theorem rule_fcd4a79e07d1_49 (d : Nat) (h : check_fcd4a79e07d1_49 d) (later : Nat) (le : d ≤ later) :
    check_fcd4a79e07d1_49 later := reached_later h le
example : ¬ check_fcd4a79e07d1_49 20101231 ∧ check_fcd4a79e07d1_49 20110101 := by
  unfold check_fcd4a79e07d1_49 reached
  decide

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第三十四条（节选）　本办法自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc78baa2e6bb_34 := reached 20140801
theorem rule_bc78baa2e6bb_34 (d : Nat) (h : check_bc78baa2e6bb_34 d) (later : Nat) (le : d ≤ later) :
    check_bc78baa2e6bb_34 later := reached_later h le
example : ¬ check_bc78baa2e6bb_34 20140731 ∧ check_bc78baa2e6bb_34 20140801 := by
  unfold check_bc78baa2e6bb_34 reached
  decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0a2890281fb_41 (published day : Nat) := reached published day
theorem rule_c0a2890281fb_41 (published d later : Nat) (h : check_c0a2890281fb_41 published d) (le : d ≤ later) :
    check_c0a2890281fb_41 published later := reached_later h le
example : ¬ check_c0a2890281fb_41 20240229 20240228 := by
  unfold check_c0a2890281fb_41 reached
  decide
example : check_c0a2890281fb_41 20240229 20240229 ∧ check_c0a2890281fb_41 20240229 20240301 := by
  unfold check_c0a2890281fb_41 reached
  decide

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第三十条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_557cbf929148_30 := reached 20110101
theorem rule_557cbf929148_30 (d : Nat) (h : check_557cbf929148_30 d) (later : Nat) (le : d ≤ later) :
    check_557cbf929148_30 later := reached_later h le
example : ¬ check_557cbf929148_30 20101231 ∧ check_557cbf929148_30 20110101 := by
  unfold check_557cbf929148_30 reached
  decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第三十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3c812443516_30 (published day : Nat) := reached published day
theorem rule_f3c812443516_30 (published d later : Nat) (h : check_f3c812443516_30 published d) (le : d ≤ later) :
    check_f3c812443516_30 published later := reached_later h le
example : ¬ check_f3c812443516_30 20240229 20240228 := by
  unfold check_f3c812443516_30 reached
  decide
example : check_f3c812443516_30 20240229 20240229 ∧ check_f3c812443516_30 20240229 20240301 := by
  unfold check_f3c812443516_30 reached
  decide

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二十八条（节选）　本规定自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_682abff5c0bc_28 := reached 20050701
theorem rule_682abff5c0bc_28 (d : Nat) (h : check_682abff5c0bc_28 d) (later : Nat) (le : d ≤ later) :
    check_682abff5c0bc_28 later := reached_later h le
example : ¬ check_682abff5c0bc_28 20050630 ∧ check_682abff5c0bc_28 20050701 := by
  unfold check_682abff5c0bc_28 reached
  decide

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第三十二条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39ea35ecfdcb_32 := reached 20020101
theorem rule_39ea35ecfdcb_32 (d : Nat) (h : check_39ea35ecfdcb_32 d) (later : Nat) (le : d ≤ later) :
    check_39ea35ecfdcb_32 later := reached_later h le
example : ¬ check_39ea35ecfdcb_32 20011231 ∧ check_39ea35ecfdcb_32 20020101 := by
  unfold check_39ea35ecfdcb_32 reached
  decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第四十条（节选）　本办法自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a0fea2e80a9_40 := reached 20150901
theorem rule_1a0fea2e80a9_40 (d : Nat) (h : check_1a0fea2e80a9_40 d) (later : Nat) (le : d ≤ later) :
    check_1a0fea2e80a9_40 later := reached_later h le
example : ¬ check_1a0fea2e80a9_40 20150831 ∧ check_1a0fea2e80a9_40 20150901 := by
  unfold check_1a0fea2e80a9_40 reached
  decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十八条（节选）　本办法自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cd26a304bbc_38 := reached 20050701
theorem rule_8cd26a304bbc_38 (d : Nat) (h : check_8cd26a304bbc_38 d) (later : Nat) (le : d ≤ later) :
    check_8cd26a304bbc_38 later := reached_later h le
example : ¬ check_8cd26a304bbc_38 20050630 ∧ check_8cd26a304bbc_38 20050701 := by
  unfold check_8cd26a304bbc_38 reached
  decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第四十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f748abf5ed92_40 (published day : Nat) := reached published day
theorem rule_f748abf5ed92_40 (published d later : Nat) (h : check_f748abf5ed92_40 published d) (le : d ≤ later) :
    check_f748abf5ed92_40 published later := reached_later h le
example : ¬ check_f748abf5ed92_40 20240229 20240228 := by
  unfold check_f748abf5ed92_40 reached
  decide
example : check_f748abf5ed92_40 20240229 20240229 ∧ check_f748abf5ed92_40 20240229 20240301 := by
  unfold check_f748abf5ed92_40 reached
  decide

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第四十一条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e1f08581592_41 := reached 20140101
theorem rule_0e1f08581592_41 (d : Nat) (h : check_0e1f08581592_41 d) (later : Nat) (le : d ≤ later) :
    check_0e1f08581592_41 later := reached_later h le
example : ¬ check_0e1f08581592_41 20131231 ∧ check_0e1f08581592_41 20140101 := by
  unfold check_0e1f08581592_41 reached
  decide

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_467d15cffff0_39 (published day : Nat) := reached published day
theorem rule_467d15cffff0_39 (published d later : Nat) (h : check_467d15cffff0_39 published d) (le : d ≤ later) :
    check_467d15cffff0_39 published later := reached_later h le
example : ¬ check_467d15cffff0_39 20240229 20240228 := by
  unfold check_467d15cffff0_39 reached
  decide
example : check_467d15cffff0_39 20240229 20240229 ∧ check_467d15cffff0_39 20240229 20240301 := by
  unfold check_467d15cffff0_39 reached
  decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第八十四条（节选）　本办法自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e83476478a4d_84 := reached 20140301
theorem rule_e83476478a4d_84 (d : Nat) (h : check_e83476478a4d_84 d) (later : Nat) (le : d ≤ later) :
    check_e83476478a4d_84 later := reached_later h le
example : ¬ check_e83476478a4d_84 20140228 ∧ check_e83476478a4d_84 20140301 := by
  unfold check_e83476478a4d_84 reached
  decide

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_facf029d0343_13 (published day : Nat) := reached published day
theorem rule_facf029d0343_13 (published d later : Nat) (h : check_facf029d0343_13 published d) (le : d ≤ later) :
    check_facf029d0343_13 published later := reached_later h le
example : ¬ check_facf029d0343_13 20240229 20240228 := by
  unfold check_facf029d0343_13 reached
  decide
example : check_facf029d0343_13 20240229 20240229 ∧ check_facf029d0343_13 20240229 20240301 := by
  unfold check_facf029d0343_13 reached
  decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十六条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1ad6430e66b_66 := reached 20110201
theorem rule_c1ad6430e66b_66 (d : Nat) (h : check_c1ad6430e66b_66 d) (later : Nat) (le : d ≤ later) :
    check_c1ad6430e66b_66 later := reached_later h le
example : ¬ check_c1ad6430e66b_66 20110131 ∧ check_c1ad6430e66b_66 20110201 := by
  unfold check_c1ad6430e66b_66 reached
  decide

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十六条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a301548b3d4d_36 := reached 20121201
theorem rule_a301548b3d4d_36 (d : Nat) (h : check_a301548b3d4d_36 d) (later : Nat) (le : d ≤ later) :
    check_a301548b3d4d_36 later := reached_later h le
example : ¬ check_a301548b3d4d_36 20121130 ∧ check_a301548b3d4d_36 20121201 := by
  unfold check_a301548b3d4d_36 reached
  decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01ae8465a5f7_47 (published day : Nat) := reached published day
theorem rule_01ae8465a5f7_47 (published d later : Nat) (h : check_01ae8465a5f7_47 published d) (le : d ≤ later) :
    check_01ae8465a5f7_47 published later := reached_later h le
example : ¬ check_01ae8465a5f7_47 20240229 20240228 := by
  unfold check_01ae8465a5f7_47 reached
  decide
example : check_01ae8465a5f7_47 20240229 20240229 ∧ check_01ae8465a5f7_47 20240229 20240301 := by
  unfold check_01ae8465a5f7_47 reached
  decide

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第三十三条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f1dcee04ca7_33 := reached 20090801
theorem rule_6f1dcee04ca7_33 (d : Nat) (h : check_6f1dcee04ca7_33 d) (later : Nat) (le : d ≤ later) :
    check_6f1dcee04ca7_33 later := reached_later h le
example : ¬ check_6f1dcee04ca7_33 20090731 ∧ check_6f1dcee04ca7_33 20090801 := by
  unfold check_6f1dcee04ca7_33 reached
  decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第三十八条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c926f0b3f59_38 := reached 20131001
theorem rule_0c926f0b3f59_38 (d : Nat) (h : check_0c926f0b3f59_38 d) (later : Nat) (le : d ≤ later) :
    check_0c926f0b3f59_38 later := reached_later h le
example : ¬ check_0c926f0b3f59_38 20130930 ∧ check_0c926f0b3f59_38 20131001 := by
  unfold check_0c926f0b3f59_38 reached
  decide

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第二十四条（节选）　本规定自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3922394558f4_24 := reached 20170101
theorem rule_3922394558f4_24 (d : Nat) (h : check_3922394558f4_24 d) (later : Nat) (le : d ≤ later) :
    check_3922394558f4_24 later := reached_later h le
example : ¬ check_3922394558f4_24 20161231 ∧ check_3922394558f4_24 20170101 := by
  unfold check_3922394558f4_24 reached
  decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第五十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d75aef215379_55 := reached 20210101
theorem rule_d75aef215379_55 (d : Nat) (h : check_d75aef215379_55 d) (later : Nat) (le : d ≤ later) :
    check_d75aef215379_55 later := reached_later h le
example : ¬ check_d75aef215379_55 20201231 ∧ check_d75aef215379_55 20210101 := by
  unfold check_d75aef215379_55 reached
  decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第五十条（节选）　本规定自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b2cdf90fd3b_50 := reached 20160901
theorem rule_1b2cdf90fd3b_50 (d : Nat) (h : check_1b2cdf90fd3b_50 d) (later : Nat) (le : d ≤ later) :
    check_1b2cdf90fd3b_50 later := reached_later h le
example : ¬ check_1b2cdf90fd3b_50 20160831 ∧ check_1b2cdf90fd3b_50 20160901 := by
  unfold check_1b2cdf90fd3b_50 reached
  decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第六十一条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f42452526143_61 := reached 20120301
theorem rule_f42452526143_61 (d : Nat) (h : check_f42452526143_61 d) (later : Nat) (le : d ≤ later) :
    check_f42452526143_61 later := reached_later h le
example : ¬ check_f42452526143_61 20120229 ∧ check_f42452526143_61 20120301 := by
  unfold check_f42452526143_61 reached
  decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第三十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5a87b670d7f_36 := reached 20200501
theorem rule_a5a87b670d7f_36 (d : Nat) (h : check_a5a87b670d7f_36 d) (later : Nat) (le : d ≤ later) :
    check_a5a87b670d7f_36 later := reached_later h le
example : ¬ check_a5a87b670d7f_36 20200430 ∧ check_a5a87b670d7f_36 20200501 := by
  unfold check_a5a87b670d7f_36 reached
  decide

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第四十二条（节选）　本规定自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_211c1696d7b9_42 := reached 20211101
theorem rule_211c1696d7b9_42 (d : Nat) (h : check_211c1696d7b9_42 d) (later : Nat) (le : d ≤ later) :
    check_211c1696d7b9_42 later := reached_later h le
example : ¬ check_211c1696d7b9_42 20211031 ∧ check_211c1696d7b9_42 20211101 := by
  unfold check_211c1696d7b9_42 reached
  decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第二十四条（节选）　本规定自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_020c32d3a2f5_24 := reached 20220301
theorem rule_020c32d3a2f5_24 (d : Nat) (h : check_020c32d3a2f5_24 d) (later : Nat) (le : d ≤ later) :
    check_020c32d3a2f5_24 later := reached_later h le
example : ¬ check_020c32d3a2f5_24 20220228 ∧ check_020c32d3a2f5_24 20220301 := by
  unfold check_020c32d3a2f5_24 reached
  decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第五十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95be9d924bec_51 (published day : Nat) := reached published day
theorem rule_95be9d924bec_51 (published d later : Nat) (h : check_95be9d924bec_51 published d) (le : d ≤ later) :
    check_95be9d924bec_51 published later := reached_later h le
example : ¬ check_95be9d924bec_51 20240229 20240228 := by
  unfold check_95be9d924bec_51 reached
  decide
example : check_95be9d924bec_51 20240229 20240229 ∧ check_95be9d924bec_51 20240229 20240301 := by
  unfold check_95be9d924bec_51 reached
  decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第四十六条（节选）　本规定自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_112288aac7f6_46 := reached 20080101
theorem rule_112288aac7f6_46 (d : Nat) (h : check_112288aac7f6_46 d) (later : Nat) (le : d ≤ later) :
    check_112288aac7f6_46 later := reached_later h le
example : ¬ check_112288aac7f6_46 20071231 ∧ check_112288aac7f6_46 20080101 := by
  unfold check_112288aac7f6_46 reached
  decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二十七条（节选）　本规定自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d3e15d1f6f2_27 := reached 20130101
theorem rule_6d3e15d1f6f2_27 (d : Nat) (h : check_6d3e15d1f6f2_27 d) (later : Nat) (le : d ≤ later) :
    check_6d3e15d1f6f2_27 later := reached_later h le
example : ¬ check_6d3e15d1f6f2_27 20121231 ∧ check_6d3e15d1f6f2_27 20130101 := by
  unfold check_6d3e15d1f6f2_27 reached
  decide

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68bc4ca3ed03_23 (published day : Nat) := reached published day
theorem rule_68bc4ca3ed03_23 (published d later : Nat) (h : check_68bc4ca3ed03_23 published d) (le : d ≤ later) :
    check_68bc4ca3ed03_23 published later := reached_later h le
example : ¬ check_68bc4ca3ed03_23 20240229 20240228 := by
  unfold check_68bc4ca3ed03_23 reached
  decide
example : check_68bc4ca3ed03_23 20240229 20240229 ∧ check_68bc4ca3ed03_23 20240229 20240301 := by
  unfold check_68bc4ca3ed03_23 reached
  decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第五十四条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8dff7c4621df_54 := reached 20120901
theorem rule_8dff7c4621df_54 (d : Nat) (h : check_8dff7c4621df_54 d) (later : Nat) (le : d ≤ later) :
    check_8dff7c4621df_54 later := reached_later h le
example : ¬ check_8dff7c4621df_54 20120831 ∧ check_8dff7c4621df_54 20120901 := by
  unfold check_8dff7c4621df_54 reached
  decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64607af8c7d6_39 (published day : Nat) := reached published day
theorem rule_64607af8c7d6_39 (published d later : Nat) (h : check_64607af8c7d6_39 published d) (le : d ≤ later) :
    check_64607af8c7d6_39 published later := reached_later h le
example : ¬ check_64607af8c7d6_39 20240229 20240228 := by
  unfold check_64607af8c7d6_39 reached
  decide
example : check_64607af8c7d6_39 20240229 20240229 ∧ check_64607af8c7d6_39 20240229 20240301 := by
  unfold check_64607af8c7d6_39 reached
  decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第三十二条（节选）　本规定自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b021d08ccdaf_32 := reached 20151201
theorem rule_b021d08ccdaf_32 (d : Nat) (h : check_b021d08ccdaf_32 d) (later : Nat) (le : d ≤ later) :
    check_b021d08ccdaf_32 later := reached_later h le
example : ¬ check_b021d08ccdaf_32 20151130 ∧ check_b021d08ccdaf_32 20151201 := by
  unfold check_b021d08ccdaf_32 reached
  decide

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第二十四条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f1c1849c1ef_24 := reached 20130901
theorem rule_5f1c1849c1ef_24 (d : Nat) (h : check_5f1c1849c1ef_24 d) (later : Nat) (le : d ≤ later) :
    check_5f1c1849c1ef_24 later := reached_later h le
example : ¬ check_5f1c1849c1ef_24 20130831 ∧ check_5f1c1849c1ef_24 20130901 := by
  unfold check_5f1c1849c1ef_24 reached
  decide

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第十六条（节选）　本规定自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b01b1ab2899_16 := reached 20220701
theorem rule_0b01b1ab2899_16 (d : Nat) (h : check_0b01b1ab2899_16 d) (later : Nat) (le : d ≤ later) :
    check_0b01b1ab2899_16 later := reached_later h le
example : ¬ check_0b01b1ab2899_16 20220630 ∧ check_0b01b1ab2899_16 20220701 := by
  unfold check_0b01b1ab2899_16 reached
  decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三十六条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_259d9aa9d1dc_36 := reached 20190901
theorem rule_259d9aa9d1dc_36 (d : Nat) (h : check_259d9aa9d1dc_36 d) (later : Nat) (le : d ≤ later) :
    check_259d9aa9d1dc_36 later := reached_later h le
example : ¬ check_259d9aa9d1dc_36 20190831 ∧ check_259d9aa9d1dc_36 20190901 := by
  unfold check_259d9aa9d1dc_36 reached
  decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第五十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40a5c8f5e54a_50 (published day : Nat) := reached published day
theorem rule_40a5c8f5e54a_50 (published d later : Nat) (h : check_40a5c8f5e54a_50 published d) (le : d ≤ later) :
    check_40a5c8f5e54a_50 published later := reached_later h le
example : ¬ check_40a5c8f5e54a_50 20240229 20240228 := by
  unfold check_40a5c8f5e54a_50 reached
  decide
example : check_40a5c8f5e54a_50 20240229 20240229 ∧ check_40a5c8f5e54a_50 20240229 20240301 := by
  unfold check_40a5c8f5e54a_50 reached
  decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第四十二条（节选）　本规定自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf28889c0d39_42 := reached 20081001
theorem rule_cf28889c0d39_42 (d : Nat) (h : check_cf28889c0d39_42 d) (later : Nat) (le : d ≤ later) :
    check_cf28889c0d39_42 later := reached_later h le
example : ¬ check_cf28889c0d39_42 20080930 ∧ check_cf28889c0d39_42 20081001 := by
  unfold check_cf28889c0d39_42 reached
  decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第二十九条（节选）　本规定自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6b24cae87af_29 := reached 20170101
theorem rule_d6b24cae87af_29 (d : Nat) (h : check_d6b24cae87af_29 d) (later : Nat) (le : d ≤ later) :
    check_d6b24cae87af_29 later := reached_later h le
example : ¬ check_d6b24cae87af_29 20161231 ∧ check_d6b24cae87af_29 20170101 := by
  unfold check_d6b24cae87af_29 reached
  decide

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第二十八条（节选）　本规定自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b94af03ea2b_28 := reached 20160901
theorem rule_5b94af03ea2b_28 (d : Nat) (h : check_5b94af03ea2b_28 d) (later : Nat) (le : d ≤ later) :
    check_5b94af03ea2b_28 later := reached_later h le
example : ¬ check_5b94af03ea2b_28 20160831 ∧ check_5b94af03ea2b_28 20160901 := by
  unfold check_5b94af03ea2b_28 reached
  decide

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edc8d98f497f_27 := reached 20210101
theorem rule_edc8d98f497f_27 (d : Nat) (h : check_edc8d98f497f_27 d) (later : Nat) (le : d ≤ later) :
    check_edc8d98f497f_27 later := reached_later h le
example : ¬ check_edc8d98f497f_27 20201231 ∧ check_edc8d98f497f_27 20210101 := by
  unfold check_edc8d98f497f_27 reached
  decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第四十条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cae984094d0_40 := reached 20110801
theorem rule_9cae984094d0_40 (d : Nat) (h : check_9cae984094d0_40 d) (later : Nat) (le : d ≤ later) :
    check_9cae984094d0_40 later := reached_later h le
example : ¬ check_9cae984094d0_40 20110731 ∧ check_9cae984094d0_40 20110801 := by
  unfold check_9cae984094d0_40 reached
  decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八十五条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06c0be1e6aae_85 := reached 20100301
theorem rule_06c0be1e6aae_85 (d : Nat) (h : check_06c0be1e6aae_85 d) (later : Nat) (le : d ≤ later) :
    check_06c0be1e6aae_85 later := reached_later h le
example : ¬ check_06c0be1e6aae_85 20100228 ∧ check_06c0be1e6aae_85 20100301 := by
  unfold check_06c0be1e6aae_85 reached
  decide

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9df6b84a995e_19 := reached 20200101
theorem rule_9df6b84a995e_19 (d : Nat) (h : check_9df6b84a995e_19 d) (later : Nat) (le : d ≤ later) :
    check_9df6b84a995e_19 later := reached_later h le
example : ¬ check_9df6b84a995e_19 20191231 ∧ check_9df6b84a995e_19 20200101 := by
  unfold check_9df6b84a995e_19 reached
  decide

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十六条（节选）　本条例自1998年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ad3129aa173_26 := reached 19981201
theorem rule_6ad3129aa173_26 (d : Nat) (h : check_6ad3129aa173_26 d) (later : Nat) (le : d ≤ later) :
    check_6ad3129aa173_26 later := reached_later h le
example : ¬ check_6ad3129aa173_26 19981130 ∧ check_6ad3129aa173_26 19981201 := by
  unfold check_6ad3129aa173_26 reached
  decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第三十六条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4aad6caace83_36 := reached 20150901
theorem rule_4aad6caace83_36 (d : Nat) (h : check_4aad6caace83_36 d) (later : Nat) (le : d ≤ later) :
    check_4aad6caace83_36 later := reached_later h le
example : ¬ check_4aad6caace83_36 20150831 ∧ check_4aad6caace83_36 20150901 := by
  unfold check_4aad6caace83_36 reached
  decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十八条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71b23470f524_28 := reached 20101001
theorem rule_71b23470f524_28 (d : Nat) (h : check_71b23470f524_28 d) (later : Nat) (le : d ≤ later) :
    check_71b23470f524_28 later := reached_later h le
example : ¬ check_71b23470f524_28 20100930 ∧ check_71b23470f524_28 20101001 := by
  unfold check_71b23470f524_28 reached
  decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第二十五条（节选）　本规定自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81c924884f23_25 := reached 20110901
theorem rule_81c924884f23_25 (d : Nat) (h : check_81c924884f23_25 d) (later : Nat) (le : d ≤ later) :
    check_81c924884f23_25 later := reached_later h le
example : ¬ check_81c924884f23_25 20110831 ∧ check_81c924884f23_25 20110901 := by
  unfold check_81c924884f23_25 reached
  decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第四十五条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f95e019e52d_45 := reached 20230101
theorem rule_6f95e019e52d_45 (d : Nat) (h : check_6f95e019e52d_45 d) (later : Nat) (le : d ≤ later) :
    check_6f95e019e52d_45 later := reached_later h le
example : ¬ check_6f95e019e52d_45 20221231 ∧ check_6f95e019e52d_45 20230101 := by
  unfold check_6f95e019e52d_45 reached
  decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第五十五条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91fccf5c65b4_55 := reached 20141201
theorem rule_91fccf5c65b4_55 (d : Nat) (h : check_91fccf5c65b4_55 d) (later : Nat) (le : d ≤ later) :
    check_91fccf5c65b4_55 later := reached_later h le
example : ¬ check_91fccf5c65b4_55 20141130 ∧ check_91fccf5c65b4_55 20141201 := by
  unfold check_91fccf5c65b4_55 reached
  decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第五十条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ea86ae5dc84_50 := reached 20250601
theorem rule_3ea86ae5dc84_50 (d : Nat) (h : check_3ea86ae5dc84_50 d) (later : Nat) (le : d ≤ later) :
    check_3ea86ae5dc84_50 later := reached_later h le
example : ¬ check_3ea86ae5dc84_50 20250531 ∧ check_3ea86ae5dc84_50 20250601 := by
  unfold check_3ea86ae5dc84_50 reached
  decide

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第四十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2eb23fab9946_40 := reached 20160101
theorem rule_2eb23fab9946_40 (d : Nat) (h : check_2eb23fab9946_40 d) (later : Nat) (le : d ≤ later) :
    check_2eb23fab9946_40 later := reached_later h le
example : ¬ check_2eb23fab9946_40 20151231 ∧ check_2eb23fab9946_40 20160101 := by
  unfold check_2eb23fab9946_40 reached
  decide

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22b3a6690805_7 (published day : Nat) := reached published day
theorem rule_22b3a6690805_7 (published d later : Nat) (h : check_22b3a6690805_7 published d) (le : d ≤ later) :
    check_22b3a6690805_7 published later := reached_later h le
example : ¬ check_22b3a6690805_7 20240229 20240228 := by
  unfold check_22b3a6690805_7 reached
  decide
example : check_22b3a6690805_7 20240229 20240229 ∧ check_22b3a6690805_7 20240229 20240301 := by
  unfold check_22b3a6690805_7 reached
  decide

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80853f44d315_45 (published day : Nat) := reached published day
theorem rule_80853f44d315_45 (published d later : Nat) (h : check_80853f44d315_45 published d) (le : d ≤ later) :
    check_80853f44d315_45 published later := reached_later h le
example : ¬ check_80853f44d315_45 20240229 20240228 := by
  unfold check_80853f44d315_45 reached
  decide
example : check_80853f44d315_45 20240229 20240229 ∧ check_80853f44d315_45 20240229 20240301 := by
  unfold check_80853f44d315_45 reached
  decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第六十五条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54f7ec134c97_65 := reached 20120101
theorem rule_54f7ec134c97_65 (d : Nat) (h : check_54f7ec134c97_65 d) (later : Nat) (le : d ≤ later) :
    check_54f7ec134c97_65 later := reached_later h le
example : ¬ check_54f7ec134c97_65 20111231 ∧ check_54f7ec134c97_65 20120101 := by
  unfold check_54f7ec134c97_65 reached
  decide

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第二十三条（节选）　本规定自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb04e487786f_23 := reached 20230901
theorem rule_eb04e487786f_23 (d : Nat) (h : check_eb04e487786f_23 d) (later : Nat) (le : d ≤ later) :
    check_eb04e487786f_23 later := reached_later h le
example : ¬ check_eb04e487786f_23 20230831 ∧ check_eb04e487786f_23 20230901 := by
  unfold check_eb04e487786f_23 reached
  decide

end LocalLaw.Supplement
