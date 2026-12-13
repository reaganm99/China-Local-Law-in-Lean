import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第八十四条（节选）　参与城市治理的企业、事业单位、社会组织，不履行或者不正确履行与政府、城市管理相关部门合同约定的义务的，应当承担法律责任；损害国家利益或者社会公共利益的，政府及其城市管理相关部门应当依法变更或者解除合同。
两处明示条件及对应事项核对
-/
def check_d8a6dd6de064_84 : Rule :=
  ⟨"参与城市治理的企业、事业单位、社会组织，不履行或者不正确履行与政府、城市管理相关部门合同约定的义务的", "应当承担法律责任", "损害国家利益或者社会公共利益的", "政府及其城市管理相关部门应当依法变更或者解除合同", .independent⟩
theorem rule_d8a6dd6de064_84 (e : Evidence) :
    ((review check_d8a6dd6de064_84 e).1 = .refer check_d8a6dd6de064_84.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d8a6dd6de064_84.first = .yes) ∧
    ((review check_d8a6dd6de064_84 e).2 = .refer check_d8a6dd6de064_84.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d8a6dd6de064_84.second = .yes ∧ additional check_d8a6dd6de064_84 e = .yes) :=
  review_iff check_d8a6dd6de064_84 e
set_option maxRecDepth 4096 in
example : tests check_d8a6dd6de064_84 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
