import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十六条（节选）　市、县（市、区）人民政府可以邀请人大代表、政协委员、民主党派人士、专家学者、企业经营者、媒体记者、行业协会商会和群众代表担任监督员，对营商环境工作进行监督。
许可条件与完整事项
-/
def check_3c6a2eefc720_46 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "邀请人大代表、政协委员、民主党派人士、专家学者、企业经营者、媒体记者、行业协会商会和群众代表担任监督员，对营商环境工作进行监督"⟩
theorem rule_3c6a2eefc720_46 (e : Evidence) :
    review check_3c6a2eefc720_46 e = .allowed ↔ established check_3c6a2eefc720_46 e :=
  established_iff check_3c6a2eefc720_46 e
example : tests check_3c6a2eefc720_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十五条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为予以劝阻、投诉、举报。
行使条件与完整事项
-/
def check_a05c95beddff_35 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对文明行为促进工作提出意见和建议，对不文明行为予以劝阻、投诉、举报"⟩
theorem rule_a05c95beddff_35 (e : Evidence) :
    review check_a05c95beddff_35 e = .entitled ↔ established check_a05c95beddff_35 e :=
  established_iff check_a05c95beddff_35 e
example : tests check_a05c95beddff_35 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
