import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十一条（节选）　村（社区）人民调解委员会和企（事）业单位人民调解委员会根据需要，可以在自然村、牧民定居点、小区、楼院和车间等设立人民调解小组。
许可条件与完整事项
-/
def check_9d83558788e6_11 : Rule := ⟨.may, some "村（社区）人民调解委员会和企（事）业单位人民调解委员会根据需要", none, .none, "在自然村、牧民定居点、小区、楼院和车间等设立人民调解小组"⟩
theorem rule_9d83558788e6_11 (e : Evidence) :
    review check_9d83558788e6_11 e = .allowed ↔ established check_9d83558788e6_11 e :=
  established_iff check_9d83558788e6_11 e
example : tests check_9d83558788e6_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十四条（节选）　符合市场竞争和创新发展的需要，可以由市场主体制定的，一般不制定地方标准。
许可条件与完整事项
-/
def check_6faa9a96f8e2_24 : Rule := ⟨.may, some "符合市场竞争和创新发展的需要", none, .none, "由市场主体制定的，一般不制定地方标准"⟩
theorem rule_6faa9a96f8e2_24 (e : Evidence) :
    review check_6faa9a96f8e2_24 e = .allowed ↔ established check_6faa9a96f8e2_24 e :=
  established_iff check_6faa9a96f8e2_24 e
example : tests check_6faa9a96f8e2_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
