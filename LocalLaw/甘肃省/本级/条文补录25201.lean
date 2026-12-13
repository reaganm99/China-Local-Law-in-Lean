import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第九条（节选）　突发事件应对工作实行行政领导负责制和责任追究制，纳入政府绩效评估。
制度实行的事项与前提
-/
def check_3d2631f4608e_9 : Rule :=
  ⟨"突发事件应对工作", ["实行"], "行政领导负责制和责任追究制"⟩
theorem rule_3d2631f4608e_9 (e : Evidence) (f : String → Fact) :
    ((review check_3d2631f4608e_9 e).1 = .recorded ↔
      check_3d2631f4608e_9.verbs ≠ [] ∧ e.scope check_3d2631f4608e_9.context = .yes ∧
      e.sameSubject check_3d2631f4608e_9.subject = .yes ∧
      ∀ v ∈ check_3d2631f4608e_9.verbs, e.measure v check_3d2631f4608e_9.subject = .yes) ∧
    review check_3d2631f4608e_9 {e with outcome := f} = ((review check_3d2631f4608e_9 e).1, f check_3d2631f4608e_9.subject) :=
  ⟨recorded_iff check_3d2631f4608e_9 e, outcome_independent check_3d2631f4608e_9 e f⟩
example : tests check_3d2631f4608e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十二条（节选）　企业、事业单位、社会组织所属分公司、分厂、车间、分支机构、代表机构等建立职工代表大会制度，班组（科、室）、工段及商业网点等建立民主管理委员会或者小组，对本单位权限范围内的事务行使民主管理权力。
制度建立的事项与责任范围
-/
def check_90463e8bf2b2_22 : Rule :=
  ⟨"企业、事业单位、社会组织所属分公司、分厂、车间、分支机构、代表机构等", ["建立"], "职工代表大会制度"⟩
theorem rule_90463e8bf2b2_22 (e : Evidence) (f : String → Fact) :
    ((review check_90463e8bf2b2_22 e).1 = .recorded ↔
      check_90463e8bf2b2_22.verbs ≠ [] ∧ e.scope check_90463e8bf2b2_22.context = .yes ∧
      e.sameSubject check_90463e8bf2b2_22.subject = .yes ∧
      ∀ v ∈ check_90463e8bf2b2_22.verbs, e.measure v check_90463e8bf2b2_22.subject = .yes) ∧
    review check_90463e8bf2b2_22 {e with outcome := f} = ((review check_90463e8bf2b2_22 e).1, f check_90463e8bf2b2_22.subject) :=
  ⟨recorded_iff check_90463e8bf2b2_22 e, outcome_independent check_90463e8bf2b2_22 e f⟩
example : tests check_90463e8bf2b2_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
