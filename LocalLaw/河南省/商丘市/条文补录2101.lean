import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十二条（节选）　农村中小学校、幼儿园建设用地经县（市）、区人民政府依法批准，可以使用集体建设用地，并办理相关手续。
许可条件与完整事项
-/
def check_66a9bb86ca12_22 : Rule := ⟨.may, some "农村中小学校、幼儿园建设用地经县（市）、区人民政府依法批准", none, .none, "使用集体建设用地，并办理相关手续"⟩
theorem rule_66a9bb86ca12_22 (e : Evidence) :
    review check_66a9bb86ca12_22 e = .allowed ↔ established check_66a9bb86ca12_22 e :=
  established_iff check_66a9bb86ca12_22 e
example : tests check_66a9bb86ca12_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十八条（节选）　监察机关可以结合专项工作报告，向本级人民代表大会常务委员会报告优化营商环境工作，依法接受监督。
许可条件与完整事项
-/
def check_fb1d9cc573bc_28 : Rule := ⟨.may, none, some "监察机关", .none, "结合专项工作报告，向本级人民代表大会常务委员会报告优化营商环境工作，依法接受监督"⟩
theorem rule_fb1d9cc573bc_28 (e : Evidence) :
    review check_fb1d9cc573bc_28 e = .allowed ↔ established check_fb1d9cc573bc_28 e :=
  established_iff check_fb1d9cc573bc_28 e
example : tests check_fb1d9cc573bc_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
