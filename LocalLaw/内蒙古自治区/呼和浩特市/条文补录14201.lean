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

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_271db2382d6f_45 (published day : Nat) := reached published day
theorem rule_271db2382d6f_45 (published d later : Nat) (h : check_271db2382d6f_45 published d) (le : d ≤ later) :
    check_271db2382d6f_45 published later := reached_later h le
example : ¬ check_271db2382d6f_45 20240229 20240228 := by
  unfold check_271db2382d6f_45 reached
  decide
example : check_271db2382d6f_45 20240229 20240229 ∧ check_271db2382d6f_45 20240229 20240301 := by
  unfold check_271db2382d6f_45 reached
  decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d9f1df4566d_68 (published day : Nat) := reached published day
theorem rule_6d9f1df4566d_68 (published d later : Nat) (h : check_6d9f1df4566d_68 published d) (le : d ≤ later) :
    check_6d9f1df4566d_68 published later := reached_later h le
example : ¬ check_6d9f1df4566d_68 20240229 20240228 := by
  unfold check_6d9f1df4566d_68 reached
  decide
example : check_6d9f1df4566d_68 20240229 20240229 ∧ check_6d9f1df4566d_68 20240229 20240301 := by
  unfold check_6d9f1df4566d_68 reached
  decide

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e6d29cf4ee6_57 (published day : Nat) := reached published day
theorem rule_1e6d29cf4ee6_57 (published d later : Nat) (h : check_1e6d29cf4ee6_57 published d) (le : d ≤ later) :
    check_1e6d29cf4ee6_57 published later := reached_later h le
example : ¬ check_1e6d29cf4ee6_57 20240229 20240228 := by
  unfold check_1e6d29cf4ee6_57 reached
  decide
example : check_1e6d29cf4ee6_57 20240229 20240229 ∧ check_1e6d29cf4ee6_57 20240229 20240301 := by
  unfold check_1e6d29cf4ee6_57 reached
  decide

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第十五条（节选）　本规定自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae071b282b93_15 := reached 20040501
theorem rule_ae071b282b93_15 (d : Nat) (h : check_ae071b282b93_15 d) (later : Nat) (le : d ≤ later) :
    check_ae071b282b93_15 later := reached_later h le
example : ¬ check_ae071b282b93_15 20040430 ∧ check_ae071b282b93_15 20040501 := by
  unfold check_ae071b282b93_15 reached
  decide

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_225dcff0277c_39 (published day : Nat) := reached published day
theorem rule_225dcff0277c_39 (published d later : Nat) (h : check_225dcff0277c_39 published d) (le : d ≤ later) :
    check_225dcff0277c_39 published later := reached_later h le
example : ¬ check_225dcff0277c_39 20240229 20240228 := by
  unfold check_225dcff0277c_39 reached
  decide
example : check_225dcff0277c_39 20240229 20240229 ∧ check_225dcff0277c_39 20240229 20240301 := by
  unfold check_225dcff0277c_39 reached
  decide

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第二十三条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b889ea7ac66_23 := reached 20040301
theorem rule_8b889ea7ac66_23 (d : Nat) (h : check_8b889ea7ac66_23 d) (later : Nat) (le : d ≤ later) :
    check_8b889ea7ac66_23 later := reached_later h le
example : ¬ check_8b889ea7ac66_23 20040229 ∧ check_8b889ea7ac66_23 20040301 := by
  unfold check_8b889ea7ac66_23 reached
  decide

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36fb88c595ba_28 (published day : Nat) := reached published day
theorem rule_36fb88c595ba_28 (published d later : Nat) (h : check_36fb88c595ba_28 published d) (le : d ≤ later) :
    check_36fb88c595ba_28 published later := reached_later h le
example : ¬ check_36fb88c595ba_28 20240229 20240228 := by
  unfold check_36fb88c595ba_28 reached
  decide
example : check_36fb88c595ba_28 20240229 20240229 ∧ check_36fb88c595ba_28 20240229 20240301 := by
  unfold check_36fb88c595ba_28 reached
  decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第三十一条（节选）　本规定自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56534298c201_31 := reached 20050901
theorem rule_56534298c201_31 (d : Nat) (h : check_56534298c201_31 d) (later : Nat) (le : d ≤ later) :
    check_56534298c201_31 later := reached_later h le
example : ¬ check_56534298c201_31 20050831 ∧ check_56534298c201_31 20050901 := by
  unfold check_56534298c201_31 reached
  decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第二十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f939f8f6d0f4_27 := reached 20200101
theorem rule_f939f8f6d0f4_27 (d : Nat) (h : check_f939f8f6d0f4_27 d) (later : Nat) (le : d ≤ later) :
    check_f939f8f6d0f4_27 later := reached_later h le
example : ¬ check_f939f8f6d0f4_27 20191231 ∧ check_f939f8f6d0f4_27 20200101 := by
  unfold check_f939f8f6d0f4_27 reached
  decide

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第二十九条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f193815e908_29 := reached 20180601
theorem rule_0f193815e908_29 (d : Nat) (h : check_0f193815e908_29 d) (later : Nat) (le : d ≤ later) :
    check_0f193815e908_29 later := reached_later h le
example : ¬ check_0f193815e908_29 20180531 ∧ check_0f193815e908_29 20180601 := by
  unfold check_0f193815e908_29 reached
  decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第三十七条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9eac690d36ba_37 := reached 20120601
theorem rule_9eac690d36ba_37 (d : Nat) (h : check_9eac690d36ba_37 d) (later : Nat) (le : d ≤ later) :
    check_9eac690d36ba_37 later := reached_later h le
example : ¬ check_9eac690d36ba_37 20120531 ∧ check_9eac690d36ba_37 20120601 := by
  unfold check_9eac690d36ba_37 reached
  decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七十六条（节选）　本条例自2010年6月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24cb41f81f3e_76 := reached 20100601
theorem rule_24cb41f81f3e_76 (d : Nat) (h : check_24cb41f81f3e_76 d) (later : Nat) (le : d ≤ later) :
    check_24cb41f81f3e_76 later := reached_later h le
example : ¬ check_24cb41f81f3e_76 20100531 ∧ check_24cb41f81f3e_76 20100601 := by
  unfold check_24cb41f81f3e_76 reached
  decide

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二十五条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2c3829f3f39_25 := reached 20070101
theorem rule_c2c3829f3f39_25 (d : Nat) (h : check_c2c3829f3f39_25 d) (later : Nat) (le : d ≤ later) :
    check_c2c3829f3f39_25 later := reached_later h le
example : ¬ check_c2c3829f3f39_25 20061231 ∧ check_c2c3829f3f39_25 20070101 := by
  unfold check_c2c3829f3f39_25 reached
  decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第六十九条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3d531296679_69 := reached 20160301
theorem rule_b3d531296679_69 (d : Nat) (h : check_b3d531296679_69 d) (later : Nat) (le : d ≤ later) :
    check_b3d531296679_69 later := reached_later h le
example : ¬ check_b3d531296679_69 20160229 ∧ check_b3d531296679_69 20160301 := by
  unfold check_b3d531296679_69 reached
  decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第五十一条（节选）　本条例自2006年10月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56ef24c27cfe_51 := reached 20061015
theorem rule_56ef24c27cfe_51 (d : Nat) (h : check_56ef24c27cfe_51 d) (later : Nat) (le : d ≤ later) :
    check_56ef24c27cfe_51 later := reached_later h le
example : ¬ check_56ef24c27cfe_51 20061014 ∧ check_56ef24c27cfe_51 20061015 := by
  unfold check_56ef24c27cfe_51 reached
  decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第三十八条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_207b63113ee8_38 := reached 20080301
theorem rule_207b63113ee8_38 (d : Nat) (h : check_207b63113ee8_38 d) (later : Nat) (le : d ≤ later) :
    check_207b63113ee8_38 later := reached_later h le
example : ¬ check_207b63113ee8_38 20080229 ∧ check_207b63113ee8_38 20080301 := by
  unfold check_207b63113ee8_38 reached
  decide

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十九条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b736f9ce5ff_29 := reached 20050101
theorem rule_8b736f9ce5ff_29 (d : Nat) (h : check_8b736f9ce5ff_29 d) (later : Nat) (le : d ≤ later) :
    check_8b736f9ce5ff_29 later := reached_later h le
example : ¬ check_8b736f9ce5ff_29 20041231 ∧ check_8b736f9ce5ff_29 20050101 := by
  unfold check_8b736f9ce5ff_29 reached
  decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第六十条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4c762e9c138_60 := reached 20131201
theorem rule_e4c762e9c138_60 (d : Nat) (h : check_e4c762e9c138_60 d) (later : Nat) (le : d ≤ later) :
    check_e4c762e9c138_60 later := reached_later h le
example : ¬ check_e4c762e9c138_60 20131130 ∧ check_e4c762e9c138_60 20131201 := by
  unfold check_e4c762e9c138_60 reached
  decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第四十三条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_096d2dc21377_43 := reached 20060601
theorem rule_096d2dc21377_43 (d : Nat) (h : check_096d2dc21377_43 d) (later : Nat) (le : d ≤ later) :
    check_096d2dc21377_43 later := reached_later h le
example : ¬ check_096d2dc21377_43 20060531 ∧ check_096d2dc21377_43 20060601 := by
  unfold check_096d2dc21377_43 reached
  decide

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第三十一条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e87c20c9ba9e_31 := reached 20100101
theorem rule_e87c20c9ba9e_31 (d : Nat) (h : check_e87c20c9ba9e_31 d) (later : Nat) (le : d ≤ later) :
    check_e87c20c9ba9e_31 later := reached_later h le
example : ¬ check_e87c20c9ba9e_31 20091231 ∧ check_e87c20c9ba9e_31 20100101 := by
  unfold check_e87c20c9ba9e_31 reached
  decide

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第四十二条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27e40f54ab2c_42 := reached 20250101
theorem rule_27e40f54ab2c_42 (d : Nat) (h : check_27e40f54ab2c_42 d) (later : Nat) (le : d ≤ later) :
    check_27e40f54ab2c_42 later := reached_later h le
example : ¬ check_27e40f54ab2c_42 20241231 ∧ check_27e40f54ab2c_42 20250101 := by
  unfold check_27e40f54ab2c_42 reached
  decide

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第三十一条（节选）　本条例自2019年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccca55c5d98f_31 := reached 20190401
theorem rule_ccca55c5d98f_31 (d : Nat) (h : check_ccca55c5d98f_31 d) (later : Nat) (le : d ≤ later) :
    check_ccca55c5d98f_31 later := reached_later h le
example : ¬ check_ccca55c5d98f_31 20190331 ∧ check_ccca55c5d98f_31 20190401 := by
  unfold check_ccca55c5d98f_31 reached
  decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第三十二条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2fa5d33bf04_32 := reached 20230601
theorem rule_e2fa5d33bf04_32 (d : Nat) (h : check_e2fa5d33bf04_32 d) (later : Nat) (le : d ≤ later) :
    check_e2fa5d33bf04_32 later := reached_later h le
example : ¬ check_e2fa5d33bf04_32 20230531 ∧ check_e2fa5d33bf04_32 20230601 := by
  unfold check_e2fa5d33bf04_32 reached
  decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第五十条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36f1bc958b6e_50 := reached 20110601
theorem rule_36f1bc958b6e_50 (d : Nat) (h : check_36f1bc958b6e_50 d) (later : Nat) (le : d ≤ later) :
    check_36f1bc958b6e_50 later := reached_later h le
example : ¬ check_36f1bc958b6e_50 20110531 ∧ check_36f1bc958b6e_50 20110601 := by
  unfold check_36f1bc958b6e_50 reached
  decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文节选
第十五条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cea6d59afd3e_15 := reached 20070301
theorem rule_cea6d59afd3e_15 (d : Nat) (h : check_cea6d59afd3e_15 d) (later : Nat) (le : d ≤ later) :
    check_cea6d59afd3e_15 later := reached_later h le
example : ¬ check_cea6d59afd3e_15 20070228 ∧ check_cea6d59afd3e_15 20070301 := by
  unfold check_cea6d59afd3e_15 reached
  decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第五十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6254c05db57_50 := reached 20190101
theorem rule_c6254c05db57_50 (d : Nat) (h : check_c6254c05db57_50 d) (later : Nat) (le : d ≤ later) :
    check_c6254c05db57_50 later := reached_later h le
example : ¬ check_c6254c05db57_50 20181231 ∧ check_c6254c05db57_50 20190101 := by
  unfold check_c6254c05db57_50 reached
  decide

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31938b23826a_37 := reached 20230101
theorem rule_31938b23826a_37 (d : Nat) (h : check_31938b23826a_37 d) (later : Nat) (le : d ≤ later) :
    check_31938b23826a_37 later := reached_later h le
example : ¬ check_31938b23826a_37 20221231 ∧ check_31938b23826a_37 20230101 := by
  unfold check_31938b23826a_37 reached
  decide

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三十六条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_693b3424b1c4_36 := reached 20210301
theorem rule_693b3424b1c4_36 (d : Nat) (h : check_693b3424b1c4_36 d) (later : Nat) (le : d ≤ later) :
    check_693b3424b1c4_36 later := reached_later h le
example : ¬ check_693b3424b1c4_36 20210228 ∧ check_693b3424b1c4_36 20210301 := by
  unfold check_693b3424b1c4_36 reached
  decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第四十三条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_664afed4335e_43 := reached 20050101
theorem rule_664afed4335e_43 (d : Nat) (h : check_664afed4335e_43 d) (later : Nat) (le : d ≤ later) :
    check_664afed4335e_43 later := reached_later h le
example : ¬ check_664afed4335e_43 20041231 ∧ check_664afed4335e_43 20050101 := by
  unfold check_664afed4335e_43 reached
  decide

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5da3b8f500b4_41 (published day : Nat) := reached published day
theorem rule_5da3b8f500b4_41 (published d later : Nat) (h : check_5da3b8f500b4_41 published d) (le : d ≤ later) :
    check_5da3b8f500b4_41 published later := reached_later h le
example : ¬ check_5da3b8f500b4_41 20240229 20240228 := by
  unfold check_5da3b8f500b4_41 reached
  decide
example : check_5da3b8f500b4_41 20240229 20240229 ∧ check_5da3b8f500b4_41 20240229 20240301 := by
  unfold check_5da3b8f500b4_41 reached
  decide

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第三十一条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0f34160bb11_31 := reached 20100301
theorem rule_b0f34160bb11_31 (d : Nat) (h : check_b0f34160bb11_31 d) (later : Nat) (le : d ≤ later) :
    check_b0f34160bb11_31 later := reached_later h le
example : ¬ check_b0f34160bb11_31 20100228 ∧ check_b0f34160bb11_31 20100301 := by
  unfold check_b0f34160bb11_31 reached
  decide

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十九条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b71e1d3bd4a_29 := reached 20110501
theorem rule_0b71e1d3bd4a_29 (d : Nat) (h : check_0b71e1d3bd4a_29 d) (later : Nat) (le : d ≤ later) :
    check_0b71e1d3bd4a_29 later := reached_later h le
example : ¬ check_0b71e1d3bd4a_29 20110430 ∧ check_0b71e1d3bd4a_29 20110501 := by
  unfold check_0b71e1d3bd4a_29 reached
  decide

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第三十条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15edd20c3e19_30 := reached 20140301
theorem rule_15edd20c3e19_30 (d : Nat) (h : check_15edd20c3e19_30 d) (later : Nat) (le : d ≤ later) :
    check_15edd20c3e19_30 later := reached_later h le
example : ¬ check_15edd20c3e19_30 20140228 ∧ check_15edd20c3e19_30 20140301 := by
  unfold check_15edd20c3e19_30 reached
  decide

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第二十四条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73999f8dd6fe_24 := reached 20211001
theorem rule_73999f8dd6fe_24 (d : Nat) (h : check_73999f8dd6fe_24 d) (later : Nat) (le : d ≤ later) :
    check_73999f8dd6fe_24 later := reached_later h le
example : ¬ check_73999f8dd6fe_24 20210930 ∧ check_73999f8dd6fe_24 20211001 := by
  unfold check_73999f8dd6fe_24 reached
  decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88d370355f8e_59 := reached 20170101
theorem rule_88d370355f8e_59 (d : Nat) (h : check_88d370355f8e_59 d) (later : Nat) (le : d ≤ later) :
    check_88d370355f8e_59 later := reached_later h le
example : ¬ check_88d370355f8e_59 20161231 ∧ check_88d370355f8e_59 20170101 := by
  unfold check_88d370355f8e_59 reached
  decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第四十七条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0efe65f382f1_47 := reached 20160101
theorem rule_0efe65f382f1_47 (d : Nat) (h : check_0efe65f382f1_47 d) (later : Nat) (le : d ≤ later) :
    check_0efe65f382f1_47 later := reached_later h le
example : ¬ check_0efe65f382f1_47 20151231 ∧ check_0efe65f382f1_47 20160101 := by
  unfold check_0efe65f382f1_47 reached
  decide

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第三十一条（节选）　本条例自2014年10月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adc4bb2b4d44_31 := reached 20141010
theorem rule_adc4bb2b4d44_31 (d : Nat) (h : check_adc4bb2b4d44_31 d) (later : Nat) (le : d ≤ later) :
    check_adc4bb2b4d44_31 later := reached_later h le
example : ¬ check_adc4bb2b4d44_31 20141009 ∧ check_adc4bb2b4d44_31 20141010 := by
  unfold check_adc4bb2b4d44_31 reached
  decide

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第二十八条（节选）　本办法自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_869544b9b7d2_28 := reached 20200901
theorem rule_869544b9b7d2_28 (d : Nat) (h : check_869544b9b7d2_28 d) (later : Nat) (le : d ≤ later) :
    check_869544b9b7d2_28 later := reached_later h le
example : ¬ check_869544b9b7d2_28 20200831 ∧ check_869544b9b7d2_28 20200901 := by
  unfold check_869544b9b7d2_28 reached
  decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第四十条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1a076bad943_40 := reached 20030701
theorem rule_f1a076bad943_40 (d : Nat) (h : check_f1a076bad943_40 d) (later : Nat) (le : d ≤ later) :
    check_f1a076bad943_40 later := reached_later h le
example : ¬ check_f1a076bad943_40 20030630 ∧ check_f1a076bad943_40 20030701 := by
  unfold check_f1a076bad943_40 reached
  decide

end LocalLaw.Supplement
