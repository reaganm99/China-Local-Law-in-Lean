import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第二十六条（节选）　城镇桥梁安全保护区域由城市管理部门会同城乡建设、自然资源和规划、交通运输、水行政等主管部门，根据桥梁设施的种类、规模、结构、地质环境等情况划定，并设置保护标识，向社会公布。
所据情况和办理记录
-/
def check_dc034aa30139_26 : Rule :=
  ⟨"城镇桥梁安全保护区域由城市管理部门会同城乡建设、自然资源和规划、交通运输、水行政等主管部门，", .circumstance, "根据桥梁设施的种类、规模、结构、地质环境等情况", "划定，并设置保护标识，向社会公布"⟩
theorem rule_dc034aa30139_26 (e : Evidence) :
    review check_dc034aa30139_26 e = .recorded ↔ e.scope check_dc034aa30139_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dc034aa30139_26 e = .yes ∧ e.record check_dc034aa30139_26.action = .yes ∧
      e.follows check_dc034aa30139_26.basis check_dc034aa30139_26.action = .yes :=
  recorded_iff check_dc034aa30139_26 e
example : tests check_dc034aa30139_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
