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

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第四十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8b6c7fc22d6_40 (published day : Nat) := reached published day
theorem rule_f8b6c7fc22d6_40 (published d later : Nat) (h : check_f8b6c7fc22d6_40 published d) (le : d ≤ later) :
    check_f8b6c7fc22d6_40 published later := reached_later h le
example : ¬ check_f8b6c7fc22d6_40 20240229 20240228 := by
  unfold check_f8b6c7fc22d6_40 reached
  decide
example : check_f8b6c7fc22d6_40 20240229 20240229 ∧ check_f8b6c7fc22d6_40 20240229 20240301 := by
  unfold check_f8b6c7fc22d6_40 reached
  decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1da5582e4105_72 (published day : Nat) := reached published day
theorem rule_1da5582e4105_72 (published d later : Nat) (h : check_1da5582e4105_72 published d) (le : d ≤ later) :
    check_1da5582e4105_72 published later := reached_later h le
example : ¬ check_1da5582e4105_72 20240229 20240228 := by
  unfold check_1da5582e4105_72 reached
  decide
example : check_1da5582e4105_72 20240229 20240229 ∧ check_1da5582e4105_72 20240229 20240301 := by
  unfold check_1da5582e4105_72 reached
  decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第四十七条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a04c9e59538_47 := reached 20050501
theorem rule_6a04c9e59538_47 (d : Nat) (h : check_6a04c9e59538_47 d) (later : Nat) (le : d ≤ later) :
    check_6a04c9e59538_47 later := reached_later h le
example : ¬ check_6a04c9e59538_47 20050430 ∧ check_6a04c9e59538_47 20050501 := by
  unfold check_6a04c9e59538_47 reached
  decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二十九条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e68379f5f17_29 := reached 20020301
theorem rule_3e68379f5f17_29 (d : Nat) (h : check_3e68379f5f17_29 d) (later : Nat) (le : d ≤ later) :
    check_3e68379f5f17_29 later := reached_later h le
example : ¬ check_3e68379f5f17_29 20020228 ∧ check_3e68379f5f17_29 20020301 := by
  unfold check_3e68379f5f17_29 reached
  decide

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d49b7259674_34 (published day : Nat) := reached published day
theorem rule_0d49b7259674_34 (published d later : Nat) (h : check_0d49b7259674_34 published d) (le : d ≤ later) :
    check_0d49b7259674_34 published later := reached_later h le
example : ¬ check_0d49b7259674_34 20240229 20240228 := by
  unfold check_0d49b7259674_34 reached
  decide
example : check_0d49b7259674_34 20240229 20240229 ∧ check_0d49b7259674_34 20240229 20240301 := by
  unfold check_0d49b7259674_34 reached
  decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18b1a9e58074_58 (published day : Nat) := reached published day
theorem rule_18b1a9e58074_58 (published d later : Nat) (h : check_18b1a9e58074_58 published d) (le : d ≤ later) :
    check_18b1a9e58074_58 published later := reached_later h le
example : ¬ check_18b1a9e58074_58 20240229 20240228 := by
  unfold check_18b1a9e58074_58 reached
  decide
example : check_18b1a9e58074_58 20240229 20240229 ∧ check_18b1a9e58074_58 20240229 20240301 := by
  unfold check_18b1a9e58074_58 reached
  decide

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a50c49f72fd_20 (published day : Nat) := reached published day
theorem rule_1a50c49f72fd_20 (published d later : Nat) (h : check_1a50c49f72fd_20 published d) (le : d ≤ later) :
    check_1a50c49f72fd_20 published later := reached_later h le
example : ¬ check_1a50c49f72fd_20 20240229 20240228 := by
  unfold check_1a50c49f72fd_20 reached
  decide
example : check_1a50c49f72fd_20 20240229 20240229 ∧ check_1a50c49f72fd_20 20240229 20240301 := by
  unfold check_1a50c49f72fd_20 reached
  decide

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第十九条（节选）　本办法自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43da844c8fe7_19 := reached 20041101
theorem rule_43da844c8fe7_19 (d : Nat) (h : check_43da844c8fe7_19 d) (later : Nat) (le : d ≤ later) :
    check_43da844c8fe7_19 later := reached_later h le
example : ¬ check_43da844c8fe7_19 20041031 ∧ check_43da844c8fe7_19 20041101 := by
  unfold check_43da844c8fe7_19 reached
  decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第三十二条（节选）　本办法自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ae0a8d58382_32 := reached 20040701
theorem rule_1ae0a8d58382_32 (d : Nat) (h : check_1ae0a8d58382_32 d) (later : Nat) (le : d ≤ later) :
    check_1ae0a8d58382_32 later := reached_later h le
example : ¬ check_1ae0a8d58382_32 20040630 ∧ check_1ae0a8d58382_32 20040701 := by
  unfold check_1ae0a8d58382_32 reached
  decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第六十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_476dde04e2fc_61 := reached 20180301
theorem rule_476dde04e2fc_61 (d : Nat) (h : check_476dde04e2fc_61 d) (later : Nat) (le : d ≤ later) :
    check_476dde04e2fc_61 later := reached_later h le
example : ¬ check_476dde04e2fc_61 20180228 ∧ check_476dde04e2fc_61 20180301 := by
  unfold check_476dde04e2fc_61 reached
  decide

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2cb1e6fbf80_29 (published day : Nat) := reached published day
theorem rule_f2cb1e6fbf80_29 (published d later : Nat) (h : check_f2cb1e6fbf80_29 published d) (le : d ≤ later) :
    check_f2cb1e6fbf80_29 published later := reached_later h le
example : ¬ check_f2cb1e6fbf80_29 20240229 20240228 := by
  unfold check_f2cb1e6fbf80_29 reached
  decide
example : check_f2cb1e6fbf80_29 20240229 20240229 ∧ check_f2cb1e6fbf80_29 20240229 20240301 := by
  unfold check_f2cb1e6fbf80_29 reached
  decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第五十三条（节选）　本规定自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19c266686d9d_53 := reached 20110601
theorem rule_19c266686d9d_53 (d : Nat) (h : check_19c266686d9d_53 d) (later : Nat) (le : d ≤ later) :
    check_19c266686d9d_53 later := reached_later h le
example : ¬ check_19c266686d9d_53 20110531 ∧ check_19c266686d9d_53 20110601 := by
  unfold check_19c266686d9d_53 reached
  decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第六十二条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_993539fdd7ec_62 := reached 20210701
theorem rule_993539fdd7ec_62 (d : Nat) (h : check_993539fdd7ec_62 d) (later : Nat) (le : d ≤ later) :
    check_993539fdd7ec_62 later := reached_later h le
example : ¬ check_993539fdd7ec_62 20210630 ∧ check_993539fdd7ec_62 20210701 := by
  unfold check_993539fdd7ec_62 reached
  decide

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第二十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec0c86a69adf_25 (published day : Nat) := reached published day
theorem rule_ec0c86a69adf_25 (published d later : Nat) (h : check_ec0c86a69adf_25 published d) (le : d ≤ later) :
    check_ec0c86a69adf_25 published later := reached_later h le
example : ¬ check_ec0c86a69adf_25 20240229 20240228 := by
  unfold check_ec0c86a69adf_25 reached
  decide
example : check_ec0c86a69adf_25 20240229 20240229 ∧ check_ec0c86a69adf_25 20240229 20240301 := by
  unfold check_ec0c86a69adf_25 reached
  decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第五十三条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8714938a5e45_53 := reached 20090601
theorem rule_8714938a5e45_53 (d : Nat) (h : check_8714938a5e45_53 d) (later : Nat) (le : d ≤ later) :
    check_8714938a5e45_53 later := reached_later h le
example : ¬ check_8714938a5e45_53 20090531 ∧ check_8714938a5e45_53 20090601 := by
  unfold check_8714938a5e45_53 reached
  decide

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f80dd1bf002_31 (published day : Nat) := reached published day
theorem rule_7f80dd1bf002_31 (published d later : Nat) (h : check_7f80dd1bf002_31 published d) (le : d ≤ later) :
    check_7f80dd1bf002_31 published later := reached_later h le
example : ¬ check_7f80dd1bf002_31 20240229 20240228 := by
  unfold check_7f80dd1bf002_31 reached
  decide
example : check_7f80dd1bf002_31 20240229 20240229 ∧ check_7f80dd1bf002_31 20240229 20240301 := by
  unfold check_7f80dd1bf002_31 reached
  decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第三十条（节选）　本办法自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43d34c56fa59_30 := reached 20170501
theorem rule_43d34c56fa59_30 (d : Nat) (h : check_43d34c56fa59_30 d) (later : Nat) (le : d ≤ later) :
    check_43d34c56fa59_30 later := reached_later h le
example : ¬ check_43d34c56fa59_30 20170430 ∧ check_43d34c56fa59_30 20170501 := by
  unfold check_43d34c56fa59_30 reached
  decide

end LocalLaw.Supplement
