import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据立法法关于设区的市立法的规定制定设区的市的地方性法规。
按明文援引核对办理
-/
def check_1da5582e4105_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "根据", "立法法关于设区的市立法的规定", "制定设区的市的地方性法规", .direct⟩
theorem rule_1da5582e4105_5 (e : Evidence) :
    review check_1da5582e4105_5 e = success check_1da5582e4105_5.mode ↔
    e.scope check_1da5582e4105_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1da5582e4105_5.authority = .yes ∧ e.version check_1da5582e4105_5.authority = .yes ∧
    route check_1da5582e4105_5 e = .yes ∧ e.performed check_1da5582e4105_5.act = .yes ∧
    e.conformity check_1da5582e4105_5.authority check_1da5582e4105_5.act = .yes :=
  success_iff check_1da5582e4105_5 e
example : tests check_1da5582e4105_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十三条（节选）　日常专项维修资金由业主按照规定缴纳，存入专项维修资金专户。
按明文援引核对办理
-/
def check_19c266686d9d_33 : Rule :=
  ⟨"日常专项维修资金由业主", "按照", "规定", "缴纳，存入专项维修资金专户", .direct⟩
theorem rule_19c266686d9d_33 (e : Evidence) :
    review check_19c266686d9d_33 e = success check_19c266686d9d_33.mode ↔
    e.scope check_19c266686d9d_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_19c266686d9d_33.authority = .yes ∧ e.version check_19c266686d9d_33.authority = .yes ∧
    route check_19c266686d9d_33 e = .yes ∧ e.performed check_19c266686d9d_33.act = .yes ∧
    e.conformity check_19c266686d9d_33.authority check_19c266686d9d_33.act = .yes :=
  success_iff check_19c266686d9d_33 e
example : tests check_19c266686d9d_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十八条（节选）　整体开发建设的区域，已经由政府或者区域开发管理机构组织开展区域综合评估的，区域规划包含的建设项目的生态环境影响评价按照有关规定办理。
按明文援引核对办理
-/
def check_993539fdd7ec_28 : Rule :=
  ⟨"整体开发建设的区域，已经由政府或者区域开发管理机构组织开展区域综合评估的，区域规划包含的建设项目的生态环境影响评价", "按照", "有关规定", "办理", .direct⟩
theorem rule_993539fdd7ec_28 (e : Evidence) :
    review check_993539fdd7ec_28 e = success check_993539fdd7ec_28.mode ↔
    e.scope check_993539fdd7ec_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_993539fdd7ec_28.authority = .yes ∧ e.version check_993539fdd7ec_28.authority = .yes ∧
    route check_993539fdd7ec_28 e = .yes ∧ e.performed check_993539fdd7ec_28.act = .yes ∧
    e.conformity check_993539fdd7ec_28.authority check_993539fdd7ec_28.act = .yes :=
  success_iff check_993539fdd7ec_28 e
example : tests check_993539fdd7ec_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十六条（节选）　商务主管部门依照规定对获得厦门老字号称号的商事主体进行监督检查。
按明文援引核对办理
-/
def check_43d34c56fa59_26 : Rule :=
  ⟨"商务主管部门", "依照", "规定", "对获得厦门老字号称号的商事主体进行监督检查", .direct⟩
theorem rule_43d34c56fa59_26 (e : Evidence) :
    review check_43d34c56fa59_26 e = success check_43d34c56fa59_26.mode ↔
    e.scope check_43d34c56fa59_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43d34c56fa59_26.authority = .yes ∧ e.version check_43d34c56fa59_26.authority = .yes ∧
    route check_43d34c56fa59_26 e = .yes ∧ e.performed check_43d34c56fa59_26.act = .yes ∧
    e.conformity check_43d34c56fa59_26.authority check_43d34c56fa59_26.act = .yes :=
  success_iff check_43d34c56fa59_26 e
example : tests check_43d34c56fa59_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
