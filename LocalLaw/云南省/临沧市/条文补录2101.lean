import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域内实施。
许可条件与完整事项
-/
def check_fa6f03e0910b_54 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域内实施"⟩
theorem rule_fa6f03e0910b_54 (e : Evidence) :
    review check_fa6f03e0910b_54 e = .allowed ↔ established check_fa6f03e0910b_54 e :=
  established_iff check_fa6f03e0910b_54 e
example : tests check_fa6f03e0910b_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第十二条（节选）　县（区）人民政府根据生态环境保护的需要，可以结合实际，采用集约化、规模化、规范化统一开采管理模式实施河道采砂。
许可条件与完整事项
-/
def check_6d735a5fd9fc_12 : Rule := ⟨.may, some "县（区）人民政府根据生态环境保护的需要", none, .none, "结合实际，采用集约化、规模化、规范化统一开采管理模式实施河道采砂"⟩
theorem rule_6d735a5fd9fc_12 (e : Evidence) :
    review check_6d735a5fd9fc_12 e = .allowed ↔ established check_6d735a5fd9fc_12 e :=
  established_iff check_6d735a5fd9fc_12 e
example : tests check_6d735a5fd9fc_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
