import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第六条（节选）　县级以上人民政府有关行政部门按照各自的职责，依法做好劳动合同制度实施的监督工作。
按分工核对各方职责与具体任务
-/
def check_99e644f36e45_6 : Rule :=
  ⟨"县级以上人民政府有关行政部门", "按照各自的职责，", "依法做好劳动合同制度实施的监督工作", .separate⟩
theorem rule_99e644f36e45_6 (e : Record) :
    confirmed check_99e644f36e45_6 e = true ↔ e.sameCase = true ∧
      e.scope check_99e644f36e45_6.bodies check_99e644f36e45_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_99e644f36e45_6 e a = true :=
  confirmed_iff check_99e644f36e45_6 e
example : tests check_99e644f36e45_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第六条（节选）　县级以上人民政府农业农村、林业和草原部门按照职责分工依法承担植物新品种权的保护及相关工作。
按分工核对各方职责与具体任务
-/
def check_34823ee79c50_6 : Rule :=
  ⟨"县级以上人民政府农业农村、林业和草原部门", "按照职责分工", "依法承担植物新品种权的保护及相关工作", .separate⟩
theorem rule_34823ee79c50_6 (e : Record) :
    confirmed check_34823ee79c50_6 e = true ↔ e.sameCase = true ∧
      e.scope check_34823ee79c50_6.bodies check_34823ee79c50_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_34823ee79c50_6 e a = true :=
  confirmed_iff check_34823ee79c50_6 e
example : tests check_34823ee79c50_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
