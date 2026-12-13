import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七十六条（节选）　对地方性法规、自治条例、单行条例和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_a43a4efdddf9_76 : Rule :=
  ⟨"对地方性法规、自治条例、单行条例和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_a43a4efdddf9_76 (e : Evidence) :
    review check_a43a4efdddf9_76 e = .recorded ↔ e.scope check_a43a4efdddf9_76.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a43a4efdddf9_76 e = .yes ∧ e.record check_a43a4efdddf9_76.action = .yes ∧
      e.follows check_a43a4efdddf9_76.basis check_a43a4efdddf9_76.action = .yes :=
  recorded_iff check_a43a4efdddf9_76 e
example : tests check_a43a4efdddf9_76 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十六条（节选）　秘书处根据需要设立若干工作机构。
所据情况和办理记录
-/
def check_f8fbae7d799a_16 : Rule :=
  ⟨"秘书处", .circumstance, "根据需要", "设立若干工作机构"⟩
theorem rule_f8fbae7d799a_16 (e : Evidence) :
    review check_f8fbae7d799a_16 e = .recorded ↔ e.scope check_f8fbae7d799a_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f8fbae7d799a_16 e = .yes ∧ e.record check_f8fbae7d799a_16.action = .yes ∧
      e.follows check_f8fbae7d799a_16.basis check_f8fbae7d799a_16.action = .yes :=
  recorded_iff check_f8fbae7d799a_16 e
example : tests check_f8fbae7d799a_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十二条（节选）　开发区管委会按照精简高效的原则，设立相应的职能部门，建立行为规范、运转协调、公正透明、廉洁高效的管理机制。
明示办理依据和办理记录
-/
def check_8dbf4e1cf7ea_12 : Rule :=
  ⟨"开发区管委会", .standard, "按照精简高效的原则", "设立相应的职能部门，建立行为规范、运转协调、公正透明、廉洁高效的管理机制"⟩
theorem rule_8dbf4e1cf7ea_12 (e : Evidence) :
    review check_8dbf4e1cf7ea_12 e = .recorded ↔ e.scope check_8dbf4e1cf7ea_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8dbf4e1cf7ea_12 e = .yes ∧ e.record check_8dbf4e1cf7ea_12.action = .yes ∧
      e.follows check_8dbf4e1cf7ea_12.basis check_8dbf4e1cf7ea_12.action = .yes :=
  recorded_iff check_8dbf4e1cf7ea_12 e
example : tests check_8dbf4e1cf7ea_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十一条（节选）　开发区内的农用地转用、土地征收、国有土地使用权出让、不动产登记，开发区管委会依照法律法规规定的权限办理。
授权范围和办理记录
-/
def check_8dbf4e1cf7ea_21 : Rule :=
  ⟨"开发区内的农用地转用、土地征收、国有土地使用权出让、不动产登记，开发区管委会", .authorization, "依照法律法规规定的权限", "办理"⟩
theorem rule_8dbf4e1cf7ea_21 (e : Evidence) :
    review check_8dbf4e1cf7ea_21 e = .recorded ↔ e.scope check_8dbf4e1cf7ea_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8dbf4e1cf7ea_21 e = .yes ∧ e.record check_8dbf4e1cf7ea_21.action = .yes ∧
      e.follows check_8dbf4e1cf7ea_21.basis check_8dbf4e1cf7ea_21.action = .yes :=
  recorded_iff check_8dbf4e1cf7ea_21 e
example : tests check_8dbf4e1cf7ea_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
