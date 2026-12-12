import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十八条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fa1053320658_18 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fa1053320658_18 (e : Evidence) :
    review check_fa1053320658_18 e = .allowed ↔ established check_fa1053320658_18 e :=
  established_iff check_fa1053320658_18 e
example : tests check_fa1053320658_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三十三条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_fa1053320658_33 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_fa1053320658_33 (e : Evidence) :
    review check_fa1053320658_33 e = .allowed ↔ established check_fa1053320658_33 e :=
  established_iff check_fa1053320658_33 e
example : tests check_fa1053320658_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十二条（节选）　经同级人民政府同意，政务服务机构可以将其政务服务事项依法委托进驻政务服务中心的其他政务服务机构代为受理、办理。
许可条件与完整事项
-/
def check_f181d0377f91_12 : Rule := ⟨.may, some "经同级人民政府同意", some "政务服务机构", .none, "将其政务服务事项依法委托进驻政务服务中心的其他政务服务机构代为受理、办理"⟩
theorem rule_f181d0377f91_12 (e : Evidence) :
    review check_f181d0377f91_12 e = .allowed ↔ established check_f181d0377f91_12 e :=
  established_iff check_f181d0377f91_12 e
example : tests check_f181d0377f91_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十三条（节选）　经依法批准，集中许可政务服务机构可以按照法定程序和要求集中行使其他政务服务机构的行政许可权。
许可条件与完整事项
-/
def check_f181d0377f91_23 : Rule := ⟨.may, some "经依法批准", some "集中许可政务服务机构", .none, "按照法定程序和要求集中行使其他政务服务机构的行政许可权"⟩
theorem rule_f181d0377f91_23 (e : Evidence) :
    review check_f181d0377f91_23 e = .allowed ↔ established check_f181d0377f91_23 e :=
  established_iff check_f181d0377f91_23 e
example : tests check_f181d0377f91_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十八条（节选）　市精神文明建设工作机构可以根据文明行为促进工作需要，依法确定需要重点治理的其他不文明行为，并向社会公布。
许可条件与依据
-/
def check_21bfd8a7fbb4_18 : Rule := ⟨.may, none, some "市精神文明建设工作机构", .basis "根据文明行为促进工作需要", "依法确定需要重点治理的其他不文明行为，并向社会公布"⟩
theorem rule_21bfd8a7fbb4_18 (e : Evidence) :
    review check_21bfd8a7fbb4_18 e = .allowed ↔ established check_21bfd8a7fbb4_18 e :=
  established_iff check_21bfd8a7fbb4_18 e
example : tests check_21bfd8a7fbb4_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十三条（节选）　在执行全国公共信用信息基础目录和本省公共信用信息补充目录的同时，市人民政府可以依据本市地方性法规，制定适用于本行政区域内的公共信用信息补充目录，并根据全国和省的公共信用信息目录更新情况和工作需要适时更新。
许可条件与完整事项
-/
def check_14e16e130e0d_13 : Rule := ⟨.may, some "在执行全国公共信用信息基础目录和本省公共信用信息补充目录的同时", some "市人民政府", .none, "依据本市地方性法规，制定适用于本行政区域内的公共信用信息补充目录，并根据全国和省的公共信用信息目录更新情况和工作需要适时更新"⟩
theorem rule_14e16e130e0d_13 (e : Evidence) :
    review check_14e16e130e0d_13 e = .allowed ↔ established check_14e16e130e0d_13 e :=
  established_iff check_14e16e130e0d_13 e
example : tests check_14e16e130e0d_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十八条（节选）　市、县级社会信用主管部门、公共信用信息提供单位可以依法依约与市场信用信息提供单位开展信用信息合作，建立公共信用信息和市场信用信息的互通机制。
许可条件与完整事项
-/
def check_14e16e130e0d_18 : Rule := ⟨.may, none, some "市、县级社会信用主管部门、公共信用信息提供单位", .none, "依法依约与市场信用信息提供单位开展信用信息合作，建立公共信用信息和市场信用信息的互通机制"⟩
theorem rule_14e16e130e0d_18 (e : Evidence) :
    review check_14e16e130e0d_18 e = .allowed ↔ established check_14e16e130e0d_18 e :=
  established_iff check_14e16e130e0d_18 e
example : tests check_14e16e130e0d_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第八条（节选）　市和相关县级人民政府可以对邢窑文化资源相对集中、特色鲜明、保存完整的历史文化街区、名镇名村和传统村落、特色产业集聚区等特定区域，实行区域性整体保护，制定专项保护规划，在资金投入、基础设施建设等方面给予支持和保障。
许可条件与完整事项
-/
def check_fe77a4f81f68_8 : Rule := ⟨.may, none, some "市和相关县级人民政府", .none, "对邢窑文化资源相对集中、特色鲜明、保存完整的历史文化街区、名镇名村和传统村落、特色产业集聚区等特定区域，实行区域性整体保护，制定专项保护规划，在资金投入、基础设施建设等方面给予支持和保障"⟩
theorem rule_fe77a4f81f68_8 (e : Evidence) :
    review check_fe77a4f81f68_8 e = .allowed ↔ established check_fe77a4f81f68_8 e :=
  established_iff check_fe77a4f81f68_8 e
example : tests check_fe77a4f81f68_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第二十三条（节选）　市和相关县级人民政府可以通过财政注资、鼓励捐赠等方式设立专项基金，专门用于邢窑文化保护传承利用工作，发挥财政资金带动社会投资、支持创新创业、促进中小企业成长等作用。
许可条件与完整事项
-/
def check_fe77a4f81f68_23 : Rule := ⟨.may, none, some "市和相关县级人民政府", .none, "通过财政注资、鼓励捐赠等方式设立专项基金，专门用于邢窑文化保护传承利用工作，发挥财政资金带动社会投资、支持创新创业、促进中小企业成长等作用"⟩
theorem rule_fe77a4f81f68_23 (e : Evidence) :
    review check_fe77a4f81f68_23 e = .allowed ↔ established check_fe77a4f81f68_23 e :=
  established_iff check_fe77a4f81f68_23 e
example : tests check_fe77a4f81f68_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
