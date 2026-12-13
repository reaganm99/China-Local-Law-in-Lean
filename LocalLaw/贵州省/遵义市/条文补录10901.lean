import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十八条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_125278d274f5_58 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_125278d274f5_58 (e : Evidence) :
    review check_125278d274f5_58 e = .recorded ↔ e.scope check_125278d274f5_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_125278d274f5_58 e = .yes ∧ e.record check_125278d274f5_58.action = .yes ∧
      e.follows check_125278d274f5_58.basis check_125278d274f5_58.action = .yes :=
  recorded_iff check_125278d274f5_58 e
example : tests check_125278d274f5_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第六十条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_125278d274f5_60 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_125278d274f5_60 (e : Evidence) :
    review check_125278d274f5_60 e = .recorded ↔ e.scope check_125278d274f5_60.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_125278d274f5_60 e = .yes ∧ e.record check_125278d274f5_60.action = .yes ∧
      e.follows check_125278d274f5_60.basis check_125278d274f5_60.action = .yes :=
  recorded_iff check_125278d274f5_60 e
example : tests check_125278d274f5_60 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第三十七条（节选）　新蒲新区管委会及其相关部门按照市辖区人民政府及其相关部门工作职责负责本辖区集中式饮用水水源保护工作。
授权范围和办理记录
-/
def check_45ea263bbe27_37 : Rule :=
  ⟨"新蒲新区管委会及其相关部门", .authorization, "按照市辖区人民政府及其相关部门工作职责", "负责本辖区集中式饮用水水源保护工作"⟩
theorem rule_45ea263bbe27_37 (e : Evidence) :
    review check_45ea263bbe27_37 e = .recorded ↔ e.scope check_45ea263bbe27_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45ea263bbe27_37 e = .yes ∧ e.record check_45ea263bbe27_37.action = .yes ∧
      e.follows check_45ea263bbe27_37.basis check_45ea263bbe27_37.action = .yes :=
  recorded_iff check_45ea263bbe27_37 e
example : tests check_45ea263bbe27_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
