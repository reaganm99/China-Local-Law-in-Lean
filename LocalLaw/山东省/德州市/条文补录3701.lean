import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十八条（节选）　既有住宅小区申请供热的，应当符合本条例第二十七条的供热条件，供用热设施满足集中供热标准。
条件履责分支核对
-/
def check_43aa2e61ea56_28 : Rule := ⟨"既有住宅小区申请供热的", .caseFact, "", .duty, "符合本条例第二十七条的供热条件，供用热设施满足集中供热标准"⟩
theorem rule_43aa2e61ea56_28 (e : Evidence) :
    favorable (review check_43aa2e61ea56_28 e) ↔ supported check_43aa2e61ea56_28 e :=
  review_iff check_43aa2e61ea56_28 e
example : tests check_43aa2e61ea56_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十一条（节选）　对新建的城镇居住区配套社区养老服务设施，房地产开发项目建设条件意见书确定养老服务设施权属归政府的，建设单位应当按照约定的移交方式，自竣工验收合格之日起三个月内将设施以及有关建设资料全部无偿移交所在地县（市、区）民政部门，用于开展非营利性养老服务。
条件履责分支核对
-/
def check_ea2533851d58_11 : Rule := ⟨"对新建的城镇居住区配套社区养老服务设施，房地产开发项目建设条件意见书确定养老服务设施权属归政府的", .caseFact, "建设单位", .duty, "按照约定的移交方式，自竣工验收合格之日起三个月内将设施以及有关建设资料全部无偿移交所在地县（市、区）民政部门，用于开展非营利性养老服务"⟩
theorem rule_ea2533851d58_11 (e : Evidence) :
    favorable (review check_ea2533851d58_11 e) ↔ supported check_ea2533851d58_11 e :=
  review_iff check_ea2533851d58_11 e
example : tests check_ea2533851d58_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_36473c9b213a_44 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_36473c9b213a_44 (e : Evidence) :
    favorable (review check_36473c9b213a_44 e) ↔ supported check_36473c9b213a_44 e :=
  review_iff check_36473c9b213a_44 e
example : tests check_36473c9b213a_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
