import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第六条（节选）　根据需要，可以邀请市人民政府法制工作机构和有关部门参与起草。
许可条件与完整事项
-/
def check_a743fc9b5b9e_6 : Rule := ⟨.may, some "根据需要", none, .none, "邀请市人民政府法制工作机构和有关部门参与起草"⟩
theorem rule_a743fc9b5b9e_6 (e : Evidence) :
    review check_a743fc9b5b9e_6 e = .allowed ↔ established check_a743fc9b5b9e_6 e :=
  established_iff check_a743fc9b5b9e_6 e
example : tests check_a743fc9b5b9e_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
