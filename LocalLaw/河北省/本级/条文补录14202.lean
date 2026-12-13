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

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三十七条（节选）　本条例自2003年8月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_110a8015eabd_37 := reached 20030820
theorem rule_110a8015eabd_37 (d : Nat) (h : check_110a8015eabd_37 d) (later : Nat) (le : d ≤ later) :
    check_110a8015eabd_37 later := reached_later h le
example : ¬ check_110a8015eabd_37 20030819 ∧ check_110a8015eabd_37 20030820 := by
  unfold check_110a8015eabd_37 reached
  decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第五十六条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0d27f7af7c3_56 := reached 20171101
theorem rule_d0d27f7af7c3_56 (d : Nat) (h : check_d0d27f7af7c3_56 d) (later : Nat) (le : d ≤ later) :
    check_d0d27f7af7c3_56 later := reached_later h le
example : ¬ check_d0d27f7af7c3_56 20171031 ∧ check_d0d27f7af7c3_56 20171101 := by
  unfold check_d0d27f7af7c3_56 reached
  decide

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第六十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d41e432a84e_65 := reached 20221001
theorem rule_8d41e432a84e_65 (d : Nat) (h : check_8d41e432a84e_65 d) (later : Nat) (le : d ≤ later) :
    check_8d41e432a84e_65 later := reached_later h le
example : ¬ check_8d41e432a84e_65 20220930 ∧ check_8d41e432a84e_65 20221001 := by
  unfold check_8d41e432a84e_65 reached
  decide

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第九十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d090338a9f8_96 := reached 20230101
theorem rule_8d090338a9f8_96 (d : Nat) (h : check_8d090338a9f8_96 d) (later : Nat) (le : d ≤ later) :
    check_8d090338a9f8_96 later := reached_later h le
example : ¬ check_8d090338a9f8_96 20221231 ∧ check_8d090338a9f8_96 20230101 := by
  unfold check_8d090338a9f8_96 reached
  decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第四十三条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b6cd4d00a7e_43 := reached 20161001
theorem rule_7b6cd4d00a7e_43 (d : Nat) (h : check_7b6cd4d00a7e_43 d) (later : Nat) (le : d ≤ later) :
    check_7b6cd4d00a7e_43 later := reached_later h le
example : ¬ check_7b6cd4d00a7e_43 20160930 ∧ check_7b6cd4d00a7e_43 20161001 := by
  unfold check_7b6cd4d00a7e_43 reached
  decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adb475454362_38 (published day : Nat) := reached published day
theorem rule_adb475454362_38 (published d later : Nat) (h : check_adb475454362_38 published d) (le : d ≤ later) :
    check_adb475454362_38 published later := reached_later h le
example : ¬ check_adb475454362_38 20240229 20240228 := by
  unfold check_adb475454362_38 reached
  decide
example : check_adb475454362_38 20240229 20240229 ∧ check_adb475454362_38 20240229 20240301 := by
  unfold check_adb475454362_38 reached
  decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第六十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e84e09d7002_62 := reached 20230101
theorem rule_5e84e09d7002_62 (d : Nat) (h : check_5e84e09d7002_62 d) (later : Nat) (le : d ≤ later) :
    check_5e84e09d7002_62 later := reached_later h le
example : ¬ check_5e84e09d7002_62 20221231 ∧ check_5e84e09d7002_62 20230101 := by
  unfold check_5e84e09d7002_62 reached
  decide

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed6cacded8fd_31 (published day : Nat) := reached published day
theorem rule_ed6cacded8fd_31 (published d later : Nat) (h : check_ed6cacded8fd_31 published d) (le : d ≤ later) :
    check_ed6cacded8fd_31 published later := reached_later h le
example : ¬ check_ed6cacded8fd_31 20240229 20240228 := by
  unfold check_ed6cacded8fd_31 reached
  decide
example : check_ed6cacded8fd_31 20240229 20240229 ∧ check_ed6cacded8fd_31 20240229 20240301 := by
  unfold check_ed6cacded8fd_31 reached
  decide

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第二十五条（节选）　本决定自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3689c9359565_25 := reached 20190601
theorem rule_3689c9359565_25 (d : Nat) (h : check_3689c9359565_25 d) (later : Nat) (le : d ≤ later) :
    check_3689c9359565_25 later := reached_later h le
example : ¬ check_3689c9359565_25 20190531 ∧ check_3689c9359565_25 20190601 := by
  unfold check_3689c9359565_25 reached
  decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第三十二条（节选）　本决定自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f9c5f9df0f8_32 := reached 20181101
theorem rule_0f9c5f9df0f8_32 (d : Nat) (h : check_0f9c5f9df0f8_32 d) (later : Nat) (le : d ≤ later) :
    check_0f9c5f9df0f8_32 later := reached_later h le
example : ¬ check_0f9c5f9df0f8_32 20181031 ∧ check_0f9c5f9df0f8_32 20181101 := by
  unfold check_0f9c5f9df0f8_32 reached
  decide

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第三十条（节选）　本决定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d9f8ee866f8_30 (published day : Nat) := reached published day
theorem rule_8d9f8ee866f8_30 (published d later : Nat) (h : check_8d9f8ee866f8_30 published d) (le : d ≤ later) :
    check_8d9f8ee866f8_30 published later := reached_later h le
example : ¬ check_8d9f8ee866f8_30 20240229 20240228 := by
  unfold check_8d9f8ee866f8_30 reached
  decide
example : check_8d9f8ee866f8_30 20240229 20240229 ∧ check_8d9f8ee866f8_30 20240229 20240301 := by
  unfold check_8d9f8ee866f8_30 reached
  decide

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十九条（节选）　本规定自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af2fb4a244c4_19 := reached 20201001
theorem rule_af2fb4a244c4_19 (d : Nat) (h : check_af2fb4a244c4_19 d) (later : Nat) (le : d ≤ later) :
    check_af2fb4a244c4_19 later := reached_later h le
example : ¬ check_af2fb4a244c4_19 20200930 ∧ check_af2fb4a244c4_19 20201001 := by
  unfold check_af2fb4a244c4_19 reached
  decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第四十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3694bfb8133_47 (published day : Nat) := reached published day
theorem rule_f3694bfb8133_47 (published d later : Nat) (h : check_f3694bfb8133_47 published d) (le : d ≤ later) :
    check_f3694bfb8133_47 published later := reached_later h le
example : ¬ check_f3694bfb8133_47 20240229 20240228 := by
  unfold check_f3694bfb8133_47 reached
  decide
example : check_f3694bfb8133_47 20240229 20240229 ∧ check_f3694bfb8133_47 20240229 20240301 := by
  unfold check_f3694bfb8133_47 reached
  decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e331197abdc3_70 (published day : Nat) := reached published day
theorem rule_e331197abdc3_70 (published d later : Nat) (h : check_e331197abdc3_70 published d) (le : d ≤ later) :
    check_e331197abdc3_70 published later := reached_later h le
example : ¬ check_e331197abdc3_70 20240229 20240228 := by
  unfold check_e331197abdc3_70 reached
  decide
example : check_e331197abdc3_70 20240229 20240229 ∧ check_e331197abdc3_70 20240229 20240301 := by
  unfold check_e331197abdc3_70 reached
  decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第二十七条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0f76a8a81c4_27 := reached 20060701
theorem rule_a0f76a8a81c4_27 (d : Nat) (h : check_a0f76a8a81c4_27 d) (later : Nat) (le : d ≤ later) :
    check_a0f76a8a81c4_27 later := reached_later h le
example : ¬ check_a0f76a8a81c4_27 20060630 ∧ check_a0f76a8a81c4_27 20060701 := by
  unfold check_a0f76a8a81c4_27 reached
  decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十九条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c978e7381f0_29 := reached 20150901
theorem rule_5c978e7381f0_29 (d : Nat) (h : check_5c978e7381f0_29 d) (later : Nat) (le : d ≤ later) :
    check_5c978e7381f0_29 later := reached_later h le
example : ¬ check_5c978e7381f0_29 20150831 ∧ check_5c978e7381f0_29 20150901 := by
  unfold check_5c978e7381f0_29 reached
  decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第五十五条（节选）　本条例自2015年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0137303619b7_55 := reached 20151101
theorem rule_0137303619b7_55 (d : Nat) (h : check_0137303619b7_55 d) (later : Nat) (le : d ≤ later) :
    check_0137303619b7_55 later := reached_later h le
example : ¬ check_0137303619b7_55 20151031 ∧ check_0137303619b7_55 20151101 := by
  unfold check_0137303619b7_55 reached
  decide

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2bb8f6914d8_20 (published day : Nat) := reached published day
theorem rule_a2bb8f6914d8_20 (published d later : Nat) (h : check_a2bb8f6914d8_20 published d) (le : d ≤ later) :
    check_a2bb8f6914d8_20 published later := reached_later h le
example : ¬ check_a2bb8f6914d8_20 20240229 20240228 := by
  unfold check_a2bb8f6914d8_20 reached
  decide
example : check_a2bb8f6914d8_20 20240229 20240229 ∧ check_a2bb8f6914d8_20 20240229 20240301 := by
  unfold check_a2bb8f6914d8_20 reached
  decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第五十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e375e61cdda_52 := reached 20170301
theorem rule_2e375e61cdda_52 (d : Nat) (h : check_2e375e61cdda_52 d) (later : Nat) (le : d ≤ later) :
    check_2e375e61cdda_52 later := reached_later h le
example : ¬ check_2e375e61cdda_52 20170228 ∧ check_2e375e61cdda_52 20170301 := by
  unfold check_2e375e61cdda_52 reached
  decide

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六十八条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fa898fd068d_68 := reached 20240101
theorem rule_3fa898fd068d_68 (d : Nat) (h : check_3fa898fd068d_68 d) (later : Nat) (le : d ≤ later) :
    check_3fa898fd068d_68 later := reached_later h le
example : ¬ check_3fa898fd068d_68 20231231 ∧ check_3fa898fd068d_68 20240101 := by
  unfold check_3fa898fd068d_68 reached
  decide

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0ae82183e88_29 (published day : Nat) := reached published day
theorem rule_d0ae82183e88_29 (published d later : Nat) (h : check_d0ae82183e88_29 published d) (le : d ≤ later) :
    check_d0ae82183e88_29 published later := reached_later h le
example : ¬ check_d0ae82183e88_29 20240229 20240228 := by
  unfold check_d0ae82183e88_29 reached
  decide
example : check_d0ae82183e88_29 20240229 20240229 ∧ check_d0ae82183e88_29 20240229 20240301 := by
  unfold check_d0ae82183e88_29 reached
  decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第三十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd7fc4f3f073_33 (published day : Nat) := reached published day
theorem rule_cd7fc4f3f073_33 (published d later : Nat) (h : check_cd7fc4f3f073_33 published d) (le : d ≤ later) :
    check_cd7fc4f3f073_33 published later := reached_later h le
example : ¬ check_cd7fc4f3f073_33 20240229 20240228 := by
  unfold check_cd7fc4f3f073_33 reached
  decide
example : check_cd7fc4f3f073_33 20240229 20240229 ∧ check_cd7fc4f3f073_33 20240229 20240301 := by
  unfold check_cd7fc4f3f073_33 reached
  decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第三十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a942f8bab6c_34 := reached 20140101
theorem rule_9a942f8bab6c_34 (d : Nat) (h : check_9a942f8bab6c_34 d) (later : Nat) (le : d ≤ later) :
    check_9a942f8bab6c_34 later := reached_later h le
example : ¬ check_9a942f8bab6c_34 20131231 ∧ check_9a942f8bab6c_34 20140101 := by
  unfold check_9a942f8bab6c_34 reached
  decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第五十六条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71bf86719977_56 := reached 20161201
theorem rule_71bf86719977_56 (d : Nat) (h : check_71bf86719977_56 d) (later : Nat) (le : d ≤ later) :
    check_71bf86719977_56 later := reached_later h le
example : ¬ check_71bf86719977_56 20161130 ∧ check_71bf86719977_56 20161201 := by
  unfold check_71bf86719977_56 reached
  decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3771ea957b4_43 := reached 20190101
theorem rule_a3771ea957b4_43 (d : Nat) (h : check_a3771ea957b4_43 d) (later : Nat) (le : d ≤ later) :
    check_a3771ea957b4_43 later := reached_later h le
example : ¬ check_a3771ea957b4_43 20181231 ∧ check_a3771ea957b4_43 20190101 := by
  unfold check_a3771ea957b4_43 reached
  decide

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d731baccf2d4_17 (published day : Nat) := reached published day
theorem rule_d731baccf2d4_17 (published d later : Nat) (h : check_d731baccf2d4_17 published d) (le : d ≤ later) :
    check_d731baccf2d4_17 published later := reached_later h le
example : ¬ check_d731baccf2d4_17 20240229 20240228 := by
  unfold check_d731baccf2d4_17 reached
  decide
example : check_d731baccf2d4_17 20240229 20240229 ∧ check_d731baccf2d4_17 20240229 20240301 := by
  unfold check_d731baccf2d4_17 reached
  decide

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第四十八条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7dd40b06231_48 := reached 20121101
theorem rule_f7dd40b06231_48 (d : Nat) (h : check_f7dd40b06231_48 d) (later : Nat) (le : d ≤ later) :
    check_f7dd40b06231_48 later := reached_later h le
example : ¬ check_f7dd40b06231_48 20121031 ∧ check_f7dd40b06231_48 20121101 := by
  unfold check_f7dd40b06231_48 reached
  decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第五十条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_178af47c225c_50 := reached 20131101
theorem rule_178af47c225c_50 (d : Nat) (h : check_178af47c225c_50 d) (later : Nat) (le : d ≤ later) :
    check_178af47c225c_50 later := reached_later h le
example : ¬ check_178af47c225c_50 20131031 ∧ check_178af47c225c_50 20131101 := by
  unfold check_178af47c225c_50 reached
  decide

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42084d06dd79_38 (published day : Nat) := reached published day
theorem rule_42084d06dd79_38 (published d later : Nat) (h : check_42084d06dd79_38 published d) (le : d ≤ later) :
    check_42084d06dd79_38 published later := reached_later h le
example : ¬ check_42084d06dd79_38 20240229 20240228 := by
  unfold check_42084d06dd79_38 reached
  decide
example : check_42084d06dd79_38 20240229 20240229 ∧ check_42084d06dd79_38 20240229 20240301 := by
  unfold check_42084d06dd79_38 reached
  decide

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第四十四条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93c79d4d222c_44 := reached 20141201
theorem rule_93c79d4d222c_44 (d : Nat) (h : check_93c79d4d222c_44 d) (later : Nat) (le : d ≤ later) :
    check_93c79d4d222c_44 later := reached_later h le
example : ¬ check_93c79d4d222c_44 20141130 ∧ check_93c79d4d222c_44 20141201 := by
  unfold check_93c79d4d222c_44 reached
  decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第六十五条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_452f45bcf5e9_65 := reached 20131201
theorem rule_452f45bcf5e9_65 (d : Nat) (h : check_452f45bcf5e9_65 d) (later : Nat) (le : d ≤ later) :
    check_452f45bcf5e9_65 later := reached_later h le
example : ¬ check_452f45bcf5e9_65 20131130 ∧ check_452f45bcf5e9_65 20131201 := by
  unfold check_452f45bcf5e9_65 reached
  decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第三十四条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d625ad9909b8_34 := reached 20021101
theorem rule_d625ad9909b8_34 (d : Nat) (h : check_d625ad9909b8_34 d) (later : Nat) (le : d ≤ later) :
    check_d625ad9909b8_34 later := reached_later h le
example : ¬ check_d625ad9909b8_34 20021031 ∧ check_d625ad9909b8_34 20021101 := by
  unfold check_d625ad9909b8_34 reached
  decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第四十八条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d3df403292f_48 := reached 20250501
theorem rule_2d3df403292f_48 (d : Nat) (h : check_2d3df403292f_48 d) (later : Nat) (le : d ≤ later) :
    check_2d3df403292f_48 later := reached_later h le
example : ¬ check_2d3df403292f_48 20250430 ∧ check_2d3df403292f_48 20250501 := by
  unfold check_2d3df403292f_48 reached
  decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十八条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cc259167bfe_58 (published day : Nat) := reached published day
theorem rule_8cc259167bfe_58 (published d later : Nat) (h : check_8cc259167bfe_58 published d) (le : d ≤ later) :
    check_8cc259167bfe_58 published later := reached_later h le
example : ¬ check_8cc259167bfe_58 20240229 20240228 := by
  unfold check_8cc259167bfe_58 reached
  decide
example : check_8cc259167bfe_58 20240229 20240229 ∧ check_8cc259167bfe_58 20240229 20240301 := by
  unfold check_8cc259167bfe_58 reached
  decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第五十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6cd6b81ec9d7_55 (published day : Nat) := reached published day
theorem rule_6cd6b81ec9d7_55 (published d later : Nat) (h : check_6cd6b81ec9d7_55 published d) (le : d ≤ later) :
    check_6cd6b81ec9d7_55 published later := reached_later h le
example : ¬ check_6cd6b81ec9d7_55 20240229 20240228 := by
  unfold check_6cd6b81ec9d7_55 reached
  decide
example : check_6cd6b81ec9d7_55 20240229 20240229 ∧ check_6cd6b81ec9d7_55 20240229 20240301 := by
  unfold check_6cd6b81ec9d7_55 reached
  decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第六十二条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7403c2f65118_62 := reached 20170101
theorem rule_7403c2f65118_62 (d : Nat) (h : check_7403c2f65118_62 d) (later : Nat) (le : d ≤ later) :
    check_7403c2f65118_62 later := reached_later h le
example : ¬ check_7403c2f65118_62 20161231 ∧ check_7403c2f65118_62 20170101 := by
  unfold check_7403c2f65118_62 reached
  decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十六条（节选）　本条例自1997年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a64179e8574b_36 := reached 19970501
theorem rule_a64179e8574b_36 (d : Nat) (h : check_a64179e8574b_36 d) (later : Nat) (le : d ≤ later) :
    check_a64179e8574b_36 later := reached_later h le
example : ¬ check_a64179e8574b_36 19970430 ∧ check_a64179e8574b_36 19970501 := by
  unfold check_a64179e8574b_36 reached
  decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第七十二条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9283ed4b6456_72 := reached 20221201
theorem rule_9283ed4b6456_72 (d : Nat) (h : check_9283ed4b6456_72 d) (later : Nat) (le : d ≤ later) :
    check_9283ed4b6456_72 later := reached_later h le
example : ¬ check_9283ed4b6456_72 20221130 ∧ check_9283ed4b6456_72 20221201 := by
  unfold check_9283ed4b6456_72 reached
  decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第六十五条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_205d0eab00a0_65 := reached 20150301
theorem rule_205d0eab00a0_65 (d : Nat) (h : check_205d0eab00a0_65 d) (later : Nat) (le : d ≤ later) :
    check_205d0eab00a0_65 later := reached_later h le
example : ¬ check_205d0eab00a0_65 20150228 ∧ check_205d0eab00a0_65 20150301 := by
  unfold check_205d0eab00a0_65 reached
  decide

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_595d2e57a812_36 (published day : Nat) := reached published day
theorem rule_595d2e57a812_36 (published d later : Nat) (h : check_595d2e57a812_36 published d) (le : d ≤ later) :
    check_595d2e57a812_36 published later := reached_later h le
example : ¬ check_595d2e57a812_36 20240229 20240228 := by
  unfold check_595d2e57a812_36 reached
  decide
example : check_595d2e57a812_36 20240229 20240229 ∧ check_595d2e57a812_36 20240229 20240301 := by
  unfold check_595d2e57a812_36 reached
  decide

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第五十三条（节选）　本条例自2026年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0deee9a156b_53 := reached 20261001
theorem rule_d0deee9a156b_53 (d : Nat) (h : check_d0deee9a156b_53 d) (later : Nat) (le : d ≤ later) :
    check_d0deee9a156b_53 later := reached_later h le
example : ¬ check_d0deee9a156b_53 20260930 ∧ check_d0deee9a156b_53 20261001 := by
  unfold check_d0deee9a156b_53 reached
  decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第七十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81c1a6dd6b79_79 := reached 20220101
theorem rule_81c1a6dd6b79_79 (d : Nat) (h : check_81c1a6dd6b79_79 d) (later : Nat) (le : d ≤ later) :
    check_81c1a6dd6b79_79 later := reached_later h le
example : ¬ check_81c1a6dd6b79_79 20211231 ∧ check_81c1a6dd6b79_79 20220101 := by
  unfold check_81c1a6dd6b79_79 reached
  decide

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5979f53dbc01_18 (published day : Nat) := reached published day
theorem rule_5979f53dbc01_18 (published d later : Nat) (h : check_5979f53dbc01_18 published d) (le : d ≤ later) :
    check_5979f53dbc01_18 published later := reached_later h le
example : ¬ check_5979f53dbc01_18 20240229 20240228 := by
  unfold check_5979f53dbc01_18 reached
  decide
example : check_5979f53dbc01_18 20240229 20240229 ∧ check_5979f53dbc01_18 20240229 20240301 := by
  unfold check_5979f53dbc01_18 reached
  decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第五十三条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_128de23a49b2_53 := reached 20181101
theorem rule_128de23a49b2_53 (d : Nat) (h : check_128de23a49b2_53 d) (later : Nat) (le : d ≤ later) :
    check_128de23a49b2_53 later := reached_later h le
example : ¬ check_128de23a49b2_53 20181031 ∧ check_128de23a49b2_53 20181101 := by
  unfold check_128de23a49b2_53 reached
  decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九十五条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acb76ce5812d_95 := reached 20180901
theorem rule_acb76ce5812d_95 (d : Nat) (h : check_acb76ce5812d_95 d) (later : Nat) (le : d ≤ later) :
    check_acb76ce5812d_95 later := reached_later h le
example : ¬ check_acb76ce5812d_95 20180831 ∧ check_acb76ce5812d_95 20180901 := by
  unfold check_acb76ce5812d_95 reached
  decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第四十五条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f664a7cd69b_45 := reached 20070701
theorem rule_7f664a7cd69b_45 (d : Nat) (h : check_7f664a7cd69b_45 d) (later : Nat) (le : d ≤ later) :
    check_7f664a7cd69b_45 later := reached_later h le
example : ¬ check_7f664a7cd69b_45 20070630 ∧ check_7f664a7cd69b_45 20070701 := by
  unfold check_7f664a7cd69b_45 reached
  decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第二十七条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3371e1abf57_27 := reached 20061101
theorem rule_a3371e1abf57_27 (d : Nat) (h : check_a3371e1abf57_27 d) (later : Nat) (le : d ≤ later) :
    check_a3371e1abf57_27 later := reached_later h le
example : ¬ check_a3371e1abf57_27 20061031 ∧ check_a3371e1abf57_27 20061101 := by
  unfold check_a3371e1abf57_27 reached
  decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edd9a7f1d50c_53 (published day : Nat) := reached published day
theorem rule_edd9a7f1d50c_53 (published d later : Nat) (h : check_edd9a7f1d50c_53 published d) (le : d ≤ later) :
    check_edd9a7f1d50c_53 published later := reached_later h le
example : ¬ check_edd9a7f1d50c_53 20240229 20240228 := by
  unfold check_edd9a7f1d50c_53 reached
  decide
example : check_edd9a7f1d50c_53 20240229 20240229 ∧ check_edd9a7f1d50c_53 20240229 20240301 := by
  unfold check_edd9a7f1d50c_53 reached
  decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第二十条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55fbc00c655a_20 := reached 20071101
theorem rule_55fbc00c655a_20 (d : Nat) (h : check_55fbc00c655a_20 d) (later : Nat) (le : d ≤ later) :
    check_55fbc00c655a_20 later := reached_later h le
example : ¬ check_55fbc00c655a_20 20071031 ∧ check_55fbc00c655a_20 20071101 := by
  unfold check_55fbc00c655a_20 reached
  decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第六十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b9a2175b1ed_67 := reached 20210101
theorem rule_8b9a2175b1ed_67 (d : Nat) (h : check_8b9a2175b1ed_67 d) (later : Nat) (le : d ≤ later) :
    check_8b9a2175b1ed_67 later := reached_later h le
example : ¬ check_8b9a2175b1ed_67 20201231 ∧ check_8b9a2175b1ed_67 20210101 := by
  unfold check_8b9a2175b1ed_67 reached
  decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0713ee63705a_87 := reached 20120101
theorem rule_0713ee63705a_87 (d : Nat) (h : check_0713ee63705a_87 d) (later : Nat) (le : d ≤ later) :
    check_0713ee63705a_87 later := reached_later h le
example : ¬ check_0713ee63705a_87 20111231 ∧ check_0713ee63705a_87 20120101 := by
  unfold check_0713ee63705a_87 reached
  decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第五十九条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18369956bb4f_59 := reached 20150901
theorem rule_18369956bb4f_59 (d : Nat) (h : check_18369956bb4f_59 d) (later : Nat) (le : d ≤ later) :
    check_18369956bb4f_59 later := reached_later h le
example : ¬ check_18369956bb4f_59 20150831 ∧ check_18369956bb4f_59 20150901 := by
  unfold check_18369956bb4f_59 reached
  decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第五十一条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_204ded70c591_51 := reached 20090101
theorem rule_204ded70c591_51 (d : Nat) (h : check_204ded70c591_51 d) (later : Nat) (le : d ≤ later) :
    check_204ded70c591_51 later := reached_later h le
example : ¬ check_204ded70c591_51 20081231 ∧ check_204ded70c591_51 20090101 := by
  unfold check_204ded70c591_51 reached
  decide

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第三十条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_701435618c7e_30 := reached 20040101
theorem rule_701435618c7e_30 (d : Nat) (h : check_701435618c7e_30 d) (later : Nat) (le : d ≤ later) :
    check_701435618c7e_30 later := reached_later h le
example : ¬ check_701435618c7e_30 20031231 ∧ check_701435618c7e_30 20040101 := by
  unfold check_701435618c7e_30 reached
  decide

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第七十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8c1c5396bf2_71 := reached 20210101
theorem rule_e8c1c5396bf2_71 (d : Nat) (h : check_e8c1c5396bf2_71 d) (later : Nat) (le : d ≤ later) :
    check_e8c1c5396bf2_71 later := reached_later h le
example : ¬ check_e8c1c5396bf2_71 20201231 ∧ check_e8c1c5396bf2_71 20210101 := by
  unfold check_e8c1c5396bf2_71 reached
  decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第七十五条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72943cdb3206_75 := reached 20160301
theorem rule_72943cdb3206_75 (d : Nat) (h : check_72943cdb3206_75 d) (later : Nat) (le : d ≤ later) :
    check_72943cdb3206_75 later := reached_later h le
example : ¬ check_72943cdb3206_75 20160229 ∧ check_72943cdb3206_75 20160301 := by
  unfold check_72943cdb3206_75 reached
  decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第四十二条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98777e5c8912_42 := reached 20150101
theorem rule_98777e5c8912_42 (d : Nat) (h : check_98777e5c8912_42 d) (later : Nat) (le : d ≤ later) :
    check_98777e5c8912_42 later := reached_later h le
example : ¬ check_98777e5c8912_42 20141231 ∧ check_98777e5c8912_42 20150101 := by
  unfold check_98777e5c8912_42 reached
  decide

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第五十二条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efb3addc320f_52 := reached 20170901
theorem rule_efb3addc320f_52 (d : Nat) (h : check_efb3addc320f_52 d) (later : Nat) (le : d ≤ later) :
    check_efb3addc320f_52 later := reached_later h le
example : ¬ check_efb3addc320f_52 20170831 ∧ check_efb3addc320f_52 20170901 := by
  unfold check_efb3addc320f_52 reached
  decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第七十二条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e731cc5329d4_72 := reached 20191201
theorem rule_e731cc5329d4_72 (d : Nat) (h : check_e731cc5329d4_72 d) (later : Nat) (le : d ≤ later) :
    check_e731cc5329d4_72 later := reached_later h le
example : ¬ check_e731cc5329d4_72 20191130 ∧ check_e731cc5329d4_72 20191201 := by
  unfold check_e731cc5329d4_72 reached
  decide

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第六十三条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9114d1f9da8_63 := reached 20100101
theorem rule_f9114d1f9da8_63 (d : Nat) (h : check_f9114d1f9da8_63 d) (later : Nat) (le : d ≤ later) :
    check_f9114d1f9da8_63 later := reached_later h le
example : ¬ check_f9114d1f9da8_63 20091231 ∧ check_f9114d1f9da8_63 20100101 := by
  unfold check_f9114d1f9da8_63 reached
  decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_028a31227bda_33 (published day : Nat) := reached published day
theorem rule_028a31227bda_33 (published d later : Nat) (h : check_028a31227bda_33 published d) (le : d ≤ later) :
    check_028a31227bda_33 published later := reached_later h le
example : ¬ check_028a31227bda_33 20240229 20240228 := by
  unfold check_028a31227bda_33 reached
  decide
example : check_028a31227bda_33 20240229 20240229 ∧ check_028a31227bda_33 20240229 20240301 := by
  unfold check_028a31227bda_33 reached
  decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第七十五条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d5e0ad5b425_75 := reached 20110101
theorem rule_8d5e0ad5b425_75 (d : Nat) (h : check_8d5e0ad5b425_75 d) (later : Nat) (le : d ≤ later) :
    check_8d5e0ad5b425_75 later := reached_later h le
example : ¬ check_8d5e0ad5b425_75 20101231 ∧ check_8d5e0ad5b425_75 20110101 := by
  unfold check_8d5e0ad5b425_75 reached
  decide

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十六条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8c2bda906c2_26 := reached 20080101
theorem rule_e8c2bda906c2_26 (d : Nat) (h : check_e8c2bda906c2_26 d) (later : Nat) (le : d ≤ later) :
    check_e8c2bda906c2_26 later := reached_later h le
example : ¬ check_e8c2bda906c2_26 20071231 ∧ check_e8c2bda906c2_26 20080101 := by
  unfold check_e8c2bda906c2_26 reached
  decide

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2f8cfbacd3c_26 (published day : Nat) := reached published day
theorem rule_a2f8cfbacd3c_26 (published d later : Nat) (h : check_a2f8cfbacd3c_26 published d) (le : d ≤ later) :
    check_a2f8cfbacd3c_26 published later := reached_later h le
example : ¬ check_a2f8cfbacd3c_26 20240229 20240228 := by
  unfold check_a2f8cfbacd3c_26 reached
  decide
example : check_a2f8cfbacd3c_26 20240229 20240229 ∧ check_a2f8cfbacd3c_26 20240229 20240301 := by
  unfold check_a2f8cfbacd3c_26 reached
  decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第五十三条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72cbf271705b_53 := reached 20100101
theorem rule_72cbf271705b_53 (d : Nat) (h : check_72cbf271705b_53 d) (later : Nat) (le : d ≤ later) :
    check_72cbf271705b_53 later := reached_later h le
example : ¬ check_72cbf271705b_53 20091231 ∧ check_72cbf271705b_53 20100101 := by
  unfold check_72cbf271705b_53 reached
  decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f2a07c0d2c5_27 (published day : Nat) := reached published day
theorem rule_5f2a07c0d2c5_27 (published d later : Nat) (h : check_5f2a07c0d2c5_27 published d) (le : d ≤ later) :
    check_5f2a07c0d2c5_27 published later := reached_later h le
example : ¬ check_5f2a07c0d2c5_27 20240229 20240228 := by
  unfold check_5f2a07c0d2c5_27 reached
  decide
example : check_5f2a07c0d2c5_27 20240229 20240229 ∧ check_5f2a07c0d2c5_27 20240229 20240301 := by
  unfold check_5f2a07c0d2c5_27 reached
  decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第五十一条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8362e02d1fea_51 := reached 20020101
theorem rule_8362e02d1fea_51 (d : Nat) (h : check_8362e02d1fea_51 d) (later : Nat) (le : d ≤ later) :
    check_8362e02d1fea_51 later := reached_later h le
example : ¬ check_8362e02d1fea_51 20011231 ∧ check_8362e02d1fea_51 20020101 := by
  unfold check_8362e02d1fea_51 reached
  decide

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第四十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63b1c111e238_45 (published day : Nat) := reached published day
theorem rule_63b1c111e238_45 (published d later : Nat) (h : check_63b1c111e238_45 published d) (le : d ≤ later) :
    check_63b1c111e238_45 published later := reached_later h le
example : ¬ check_63b1c111e238_45 20240229 20240228 := by
  unfold check_63b1c111e238_45 reached
  decide
example : check_63b1c111e238_45 20240229 20240229 ∧ check_63b1c111e238_45 20240229 20240301 := by
  unfold check_63b1c111e238_45 reached
  decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第五十三条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2b559d2d279_53 := reached 20071001
theorem rule_b2b559d2d279_53 (d : Nat) (h : check_b2b559d2d279_53 d) (later : Nat) (le : d ≤ later) :
    check_b2b559d2d279_53 later := reached_later h le
example : ¬ check_b2b559d2d279_53 20070930 ∧ check_b2b559d2d279_53 20071001 := by
  unfold check_b2b559d2d279_53 reached
  decide

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第二十四条（节选）　本办法自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63a381afcc3f_24 := reached 20111101
theorem rule_63a381afcc3f_24 (d : Nat) (h : check_63a381afcc3f_24 d) (later : Nat) (le : d ≤ later) :
    check_63a381afcc3f_24 later := reached_later h le
example : ¬ check_63a381afcc3f_24 20111031 ∧ check_63a381afcc3f_24 20111101 := by
  unfold check_63a381afcc3f_24 reached
  decide

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第七十四条（节选）　本办法自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfdf99c13294_74 := reached 20110701
theorem rule_cfdf99c13294_74 (d : Nat) (h : check_cfdf99c13294_74 d) (later : Nat) (le : d ≤ later) :
    check_cfdf99c13294_74 later := reached_later h le
example : ¬ check_cfdf99c13294_74 20110630 ∧ check_cfdf99c13294_74 20110701 := by
  unfold check_cfdf99c13294_74 reached
  decide

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第三十七条（节选）　本规定自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5756c71ddf44_37 := reached 20071101
theorem rule_5756c71ddf44_37 (d : Nat) (h : check_5756c71ddf44_37 d) (later : Nat) (le : d ≤ later) :
    check_5756c71ddf44_37 later := reached_later h le
example : ¬ check_5756c71ddf44_37 20071031 ∧ check_5756c71ddf44_37 20071101 := by
  unfold check_5756c71ddf44_37 reached
  decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第二十八条（节选）　本办法自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39d6bb55eb58_28 := reached 20020901
theorem rule_39d6bb55eb58_28 (d : Nat) (h : check_39d6bb55eb58_28 d) (later : Nat) (le : d ≤ later) :
    check_39d6bb55eb58_28 later := reached_later h le
example : ¬ check_39d6bb55eb58_28 20020831 ∧ check_39d6bb55eb58_28 20020901 := by
  unfold check_39d6bb55eb58_28 reached
  decide

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第六十条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68cbbe0d7045_60 := reached 20110101
theorem rule_68cbbe0d7045_60 (d : Nat) (h : check_68cbbe0d7045_60 d) (later : Nat) (le : d ≤ later) :
    check_68cbbe0d7045_60 later := reached_later h le
example : ¬ check_68cbbe0d7045_60 20101231 ∧ check_68cbbe0d7045_60 20110101 := by
  unfold check_68cbbe0d7045_60 reached
  decide

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c27ae4528192_28 (published day : Nat) := reached published day
theorem rule_c27ae4528192_28 (published d later : Nat) (h : check_c27ae4528192_28 published d) (le : d ≤ later) :
    check_c27ae4528192_28 published later := reached_later h le
example : ¬ check_c27ae4528192_28 20240229 20240228 := by
  unfold check_c27ae4528192_28 reached
  decide
example : check_c27ae4528192_28 20240229 20240229 ∧ check_c27ae4528192_28 20240229 20240301 := by
  unfold check_c27ae4528192_28 reached
  decide

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第二十六条（节选）　本办法自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a338067dce67_26 := reached 20180901
theorem rule_a338067dce67_26 (d : Nat) (h : check_a338067dce67_26 d) (later : Nat) (le : d ≤ later) :
    check_a338067dce67_26 later := reached_later h le
example : ¬ check_a338067dce67_26 20180831 ∧ check_a338067dce67_26 20180901 := by
  unfold check_a338067dce67_26 reached
  decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第八十三条（节选）　本办法自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50416c5d08e1_83 := reached 20070301
theorem rule_50416c5d08e1_83 (d : Nat) (h : check_50416c5d08e1_83 d) (later : Nat) (le : d ≤ later) :
    check_50416c5d08e1_83 later := reached_later h le
example : ¬ check_50416c5d08e1_83 20070228 ∧ check_50416c5d08e1_83 20070301 := by
  unfold check_50416c5d08e1_83 reached
  decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第二十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_899137d7a792_22 (published day : Nat) := reached published day
theorem rule_899137d7a792_22 (published d later : Nat) (h : check_899137d7a792_22 published d) (le : d ≤ later) :
    check_899137d7a792_22 published later := reached_later h le
example : ¬ check_899137d7a792_22 20240229 20240228 := by
  unfold check_899137d7a792_22 reached
  decide
example : check_899137d7a792_22 20240229 20240229 ∧ check_899137d7a792_22 20240229 20240301 := by
  unfold check_899137d7a792_22 reached
  decide

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第二十五条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9a14071480b_25 := reached 20041201
theorem rule_d9a14071480b_25 (d : Nat) (h : check_d9a14071480b_25 d) (later : Nat) (le : d ≤ later) :
    check_d9a14071480b_25 later := reached_later h le
example : ¬ check_d9a14071480b_25 20041130 ∧ check_d9a14071480b_25 20041201 := by
  unfold check_d9a14071480b_25 reached
  decide

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第三十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a5cec0e75f6_30 := reached 20170101
theorem rule_4a5cec0e75f6_30 (d : Nat) (h : check_4a5cec0e75f6_30 d) (later : Nat) (le : d ≤ later) :
    check_4a5cec0e75f6_30 later := reached_later h le
example : ¬ check_4a5cec0e75f6_30 20161231 ∧ check_4a5cec0e75f6_30 20170101 := by
  unfold check_4a5cec0e75f6_30 reached
  decide

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第六十条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64f30e7d3c81_60 := reached 20241101
theorem rule_64f30e7d3c81_60 (d : Nat) (h : check_64f30e7d3c81_60 d) (later : Nat) (le : d ≤ later) :
    check_64f30e7d3c81_60 later := reached_later h le
example : ¬ check_64f30e7d3c81_60 20241031 ∧ check_64f30e7d3c81_60 20241101 := by
  unfold check_64f30e7d3c81_60 reached
  decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十七条（节选）　本条例自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71241f330ea1_67 := reached 20040801
theorem rule_71241f330ea1_67 (d : Nat) (h : check_71241f330ea1_67 d) (later : Nat) (le : d ≤ later) :
    check_71241f330ea1_67 later := reached_later h le
example : ¬ check_71241f330ea1_67 20040731 ∧ check_71241f330ea1_67 20040801 := by
  unfold check_71241f330ea1_67 reached
  decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第五十五条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc4e25ffa328_55 := reached 20171201
theorem rule_bc4e25ffa328_55 (d : Nat) (h : check_bc4e25ffa328_55 d) (later : Nat) (le : d ≤ later) :
    check_bc4e25ffa328_55 later := reached_later h le
example : ¬ check_bc4e25ffa328_55 20171130 ∧ check_bc4e25ffa328_55 20171201 := by
  unfold check_bc4e25ffa328_55 reached
  decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第五十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e0768fe959d_50 := reached 20170301
theorem rule_7e0768fe959d_50 (d : Nat) (h : check_7e0768fe959d_50 d) (later : Nat) (le : d ≤ later) :
    check_7e0768fe959d_50 later := reached_later h le
example : ¬ check_7e0768fe959d_50 20170228 ∧ check_7e0768fe959d_50 20170301 := by
  unfold check_7e0768fe959d_50 reached
  decide

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第三十四条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3ca36c8df5f_34 := reached 20130101
theorem rule_e3ca36c8df5f_34 (d : Nat) (h : check_e3ca36c8df5f_34 d) (later : Nat) (le : d ≤ later) :
    check_e3ca36c8df5f_34 later := reached_later h le
example : ¬ check_e3ca36c8df5f_34 20121231 ∧ check_e3ca36c8df5f_34 20130101 := by
  unfold check_e3ca36c8df5f_34 reached
  decide

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e02e09e1c7c2_26 (published day : Nat) := reached published day
theorem rule_e02e09e1c7c2_26 (published d later : Nat) (h : check_e02e09e1c7c2_26 published d) (le : d ≤ later) :
    check_e02e09e1c7c2_26 published later := reached_later h le
example : ¬ check_e02e09e1c7c2_26 20240229 20240228 := by
  unfold check_e02e09e1c7c2_26 reached
  decide
example : check_e02e09e1c7c2_26 20240229 20240229 ∧ check_e02e09e1c7c2_26 20240229 20240301 := by
  unfold check_e02e09e1c7c2_26 reached
  decide

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第四十一条（节选）　本条例自1991年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a2385d78f22_41 := reached 19911001
theorem rule_3a2385d78f22_41 (d : Nat) (h : check_3a2385d78f22_41 d) (later : Nat) (le : d ≤ later) :
    check_3a2385d78f22_41 later := reached_later h le
example : ¬ check_3a2385d78f22_41 19910930 ∧ check_3a2385d78f22_41 19911001 := by
  unfold check_3a2385d78f22_41 reached
  decide

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第五十四条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5f07b27a876_54 := reached 20231101
theorem rule_d5f07b27a876_54 (d : Nat) (h : check_d5f07b27a876_54 d) (later : Nat) (le : d ≤ later) :
    check_d5f07b27a876_54 later := reached_later h le
example : ¬ check_d5f07b27a876_54 20231031 ∧ check_d5f07b27a876_54 20231101 := by
  unfold check_d5f07b27a876_54 reached
  decide

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十六条（节选）　本条例自1996年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a75f6250797_46 := reached 19961101
theorem rule_8a75f6250797_46 (d : Nat) (h : check_8a75f6250797_46 d) (later : Nat) (le : d ≤ later) :
    check_8a75f6250797_46 later := reached_later h le
example : ¬ check_8a75f6250797_46 19961031 ∧ check_8a75f6250797_46 19961101 := by
  unfold check_8a75f6250797_46 reached
  decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第五十六条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2d6edecef1c_56 := reached 20160501
theorem rule_a2d6edecef1c_56 (d : Nat) (h : check_a2d6edecef1c_56 d) (later : Nat) (le : d ≤ later) :
    check_a2d6edecef1c_56 later := reached_later h le
example : ¬ check_a2d6edecef1c_56 20160430 ∧ check_a2d6edecef1c_56 20160501 := by
  unfold check_a2d6edecef1c_56 reached
  decide

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十九条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a72f1bb9e6b2_49 := reached 20200501
theorem rule_a72f1bb9e6b2_49 (d : Nat) (h : check_a72f1bb9e6b2_49 d) (later : Nat) (le : d ≤ later) :
    check_a72f1bb9e6b2_49 later := reached_later h le
example : ¬ check_a72f1bb9e6b2_49 20200430 ∧ check_a72f1bb9e6b2_49 20200501 := by
  unfold check_a72f1bb9e6b2_49 reached
  decide

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9248bd9d7f8_16 (published day : Nat) := reached published day
theorem rule_d9248bd9d7f8_16 (published d later : Nat) (h : check_d9248bd9d7f8_16 published d) (le : d ≤ later) :
    check_d9248bd9d7f8_16 published later := reached_later h le
example : ¬ check_d9248bd9d7f8_16 20240229 20240228 := by
  unfold check_d9248bd9d7f8_16 reached
  decide
example : check_d9248bd9d7f8_16 20240229 20240229 ∧ check_d9248bd9d7f8_16 20240229 20240301 := by
  unfold check_d9248bd9d7f8_16 reached
  decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十八条（节选）　本办法自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_861609c9625e_48 := reached 20111101
theorem rule_861609c9625e_48 (d : Nat) (h : check_861609c9625e_48 d) (later : Nat) (le : d ≤ later) :
    check_861609c9625e_48 later := reached_later h le
example : ¬ check_861609c9625e_48 20111031 ∧ check_861609c9625e_48 20111101 := by
  unfold check_861609c9625e_48 reached
  decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十八条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59bcded3f42a_48 := reached 19970101
theorem rule_59bcded3f42a_48 (d : Nat) (h : check_59bcded3f42a_48 d) (later : Nat) (le : d ≤ later) :
    check_59bcded3f42a_48 later := reached_later h le
example : ¬ check_59bcded3f42a_48 19961231 ∧ check_59bcded3f42a_48 19970101 := by
  unfold check_59bcded3f42a_48 reached
  decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第六十二条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eba6ccc7c2d7_62 := reached 20241001
theorem rule_eba6ccc7c2d7_62 (d : Nat) (h : check_eba6ccc7c2d7_62 d) (later : Nat) (le : d ≤ later) :
    check_eba6ccc7c2d7_62 later := reached_later h le
example : ¬ check_eba6ccc7c2d7_62 20240930 ∧ check_eba6ccc7c2d7_62 20241001 := by
  unfold check_eba6ccc7c2d7_62 reached
  decide

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78aeaaba71f9_47 (published day : Nat) := reached published day
theorem rule_78aeaaba71f9_47 (published d later : Nat) (h : check_78aeaaba71f9_47 published d) (le : d ≤ later) :
    check_78aeaaba71f9_47 published later := reached_later h le
example : ¬ check_78aeaaba71f9_47 20240229 20240228 := by
  unfold check_78aeaaba71f9_47 reached
  decide
example : check_78aeaaba71f9_47 20240229 20240229 ∧ check_78aeaaba71f9_47 20240229 20240301 := by
  unfold check_78aeaaba71f9_47 reached
  decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b8bcce6671f_44 (published day : Nat) := reached published day
theorem rule_7b8bcce6671f_44 (published d later : Nat) (h : check_7b8bcce6671f_44 published d) (le : d ≤ later) :
    check_7b8bcce6671f_44 published later := reached_later h le
example : ¬ check_7b8bcce6671f_44 20240229 20240228 := by
  unfold check_7b8bcce6671f_44 reached
  decide
example : check_7b8bcce6671f_44 20240229 20240229 ∧ check_7b8bcce6671f_44 20240229 20240301 := by
  unfold check_7b8bcce6671f_44 reached
  decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第五十三条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8f215997880_53 := reached 20091001
theorem rule_b8f215997880_53 (d : Nat) (h : check_b8f215997880_53 d) (later : Nat) (le : d ≤ later) :
    check_b8f215997880_53 later := reached_later h le
example : ¬ check_b8f215997880_53 20090930 ∧ check_b8f215997880_53 20091001 := by
  unfold check_b8f215997880_53 reached
  decide

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第三十八条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bae668b900a5_38 := reached 20161001
theorem rule_bae668b900a5_38 (d : Nat) (h : check_bae668b900a5_38 d) (later : Nat) (le : d ≤ later) :
    check_bae668b900a5_38 later := reached_later h le
example : ¬ check_bae668b900a5_38 20160930 ∧ check_bae668b900a5_38 20161001 := by
  unfold check_bae668b900a5_38 reached
  decide

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第四十七条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f4e48859405_47 := reached 20130701
theorem rule_4f4e48859405_47 (d : Nat) (h : check_4f4e48859405_47 d) (later : Nat) (le : d ≤ later) :
    check_4f4e48859405_47 later := reached_later h le
example : ¬ check_4f4e48859405_47 20130630 ∧ check_4f4e48859405_47 20130701 := by
  unfold check_4f4e48859405_47 reached
  decide

end LocalLaw.Supplement
