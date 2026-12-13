import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第七条（节选）　街道办事处（乡镇人民政府）履行下列物业监督管理职责：（一）组织和指导成立业主大会、选举业主委员会，组建物业管理委员会，组织和指导业主委员会换届改选，负责业主委员会备案；（二）指导和监督业主大会、业主委员会依法履行职责；（三）指导和监督物业服务人依法履行义务，对物业服务实施情况开展监督检查；（四）建立物业管理矛盾投诉调解机制，协调处理物业管理纠纷；（五）负责物业档案管理，协助开展辖区内物业服务企业及其项目经理信用信息采集和核查工作；（六）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_56d1cfab6dd6_7 : Rule :=
  ⟨"街道办事处（乡镇人民政府）履行下列物业监督管理职责：", .role, ["组织和指导成立业主大会、选举业主委员会，组建物业管理委员会，组织和指导业主委员会换届改选，负责业主委员会备案", "指导和监督业主大会、业主委员会依法履行职责", "指导和监督物业服务人依法履行义务，对物业服务实施情况开展监督检查", "建立物业管理矛盾投诉调解机制，协调处理物业管理纠纷", "负责物业档案管理，协助开展辖区内物业服务企业及其项目经理信用信息采集和核查工作", "法律、法规规定的其他职责"]⟩
theorem rule_56d1cfab6dd6_7 (e : Evidence) :
    confirmed check_56d1cfab6dd6_7 e = true ↔ e.sameCase = true ∧ e.common check_56d1cfab6dd6_7.head = .yes ∧
      (∃ s ∈ check_56d1cfab6dd6_7.items, matched check_56d1cfab6dd6_7 e s = true) ∧
      (requiresAll check_56d1cfab6dd6_7.mode = true → ∀ s ∈ check_56d1cfab6dd6_7.items, accounted check_56d1cfab6dd6_7 e s = true) :=
  confirmed_iff check_56d1cfab6dd6_7 e
set_option maxRecDepth 4096 in
example : tests check_56d1cfab6dd6_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
