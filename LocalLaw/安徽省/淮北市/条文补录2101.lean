import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第九条（节选）　起草小组可以由市人民代表大会有关专门委员会和常务委员会工作机构、立法项目建议部门、其他相关国家机关、社会团体等组成。
许可条件与完整事项
-/
def check_fd452a2f425b_9 : Rule := ⟨.may, none, some "起草小组", .none, "由市人民代表大会有关专门委员会和常务委员会工作机构、立法项目建议部门、其他相关国家机关、社会团体等组成"⟩
theorem rule_fd452a2f425b_9 (e : Evidence) :
    review check_fd452a2f425b_9 e = .allowed ↔ established check_fd452a2f425b_9 e :=
  established_iff check_fd452a2f425b_9 e
example : tests check_fd452a2f425b_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十三条（节选）　物业服务人可以根据业主大会授权，按照规定利用公共停车位建设相对集中的公共充电基础设施并提供充电服务。
许可条件与完整事项
-/
def check_edf1389b5a53_33 : Rule := ⟨.may, none, some "物业服务人", .none, "根据业主大会授权，按照规定利用公共停车位建设相对集中的公共充电基础设施并提供充电服务"⟩
theorem rule_edf1389b5a53_33 (e : Evidence) :
    review check_edf1389b5a53_33 e = .allowed ↔ established check_edf1389b5a53_33 e :=
  established_iff check_edf1389b5a53_33 e
example : tests check_edf1389b5a53_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
