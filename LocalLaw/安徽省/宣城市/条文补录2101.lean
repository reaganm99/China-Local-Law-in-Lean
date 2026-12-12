import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第十五条（节选）　经业主大会同意，业主委员会可以聘请执行秘书等专职工作人员。
许可条件与完整事项
-/
def check_dab41733de86_15 : Rule := ⟨.may, some "经业主大会同意", some "业主委员会", .none, "聘请执行秘书等专职工作人员"⟩
theorem rule_dab41733de86_15 (e : Evidence) :
    review check_dab41733de86_15 e = .allowed ↔ established check_dab41733de86_15 e :=
  established_iff check_dab41733de86_15 e
example : tests check_dab41733de86_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第三十九条（节选）　居（村）民委员会可以在乡镇人民政府、街道办事处指导和监督下，与应急物业服务企业签订物业服务合同。
许可条件与完整事项
-/
def check_dab41733de86_39 : Rule := ⟨.may, none, some "居（村）民委员会", .none, "在乡镇人民政府、街道办事处指导和监督下，与应急物业服务企业签订物业服务合同"⟩
theorem rule_dab41733de86_39 (e : Evidence) :
    review check_dab41733de86_39 e = .allowed ↔ established check_dab41733de86_39 e :=
  established_iff check_dab41733de86_39 e
example : tests check_dab41733de86_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十六条（节选）　有关行政主管部门和单位可以在公民中聘请文明行为劝导工作人员，协助做好文明行为促进工作。
许可条件与完整事项
-/
def check_ee2f43aacf4d_36 : Rule := ⟨.may, none, some "有关行政主管部门和单位", .none, "在公民中聘请文明行为劝导工作人员，协助做好文明行为促进工作"⟩
theorem rule_ee2f43aacf4d_36 (e : Evidence) :
    review check_ee2f43aacf4d_36 e = .allowed ↔ established check_ee2f43aacf4d_36 e :=
  established_iff check_ee2f43aacf4d_36 e
example : tests check_ee2f43aacf4d_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
