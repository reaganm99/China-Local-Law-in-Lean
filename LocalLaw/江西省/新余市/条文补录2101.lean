import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三十三条（节选）　孔目江水体受到污染导致社会公共利益受到侵害的，法律规定的机关和有关组织可以依法提起公益诉讼。
许可条件与完整事项
-/
def check_44f06a5d86ea_33 : Rule := ⟨.may, some "孔目江水体受到污染导致社会公共利益受到侵害的", some "法律规定的机关和有关组织", .none, "依法提起公益诉讼"⟩
theorem rule_44f06a5d86ea_33 (e : Evidence) :
    review check_44f06a5d86ea_33 e = .allowed ↔ established check_44f06a5d86ea_33 e :=
  established_iff check_44f06a5d86ea_33 e
example : tests check_44f06a5d86ea_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
