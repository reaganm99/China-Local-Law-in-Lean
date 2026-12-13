import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十七条（节选）　对本市地方性法规、政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_ae10cae5e257_67 : Rule :=
  ⟨"对本市地方性法规、政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_ae10cae5e257_67 (e : Evidence) :
    review check_ae10cae5e257_67 e = .recorded ↔ e.scope check_ae10cae5e257_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ae10cae5e257_67 e = .yes ∧ e.record check_ae10cae5e257_67.action = .yes ∧
      e.follows check_ae10cae5e257_67.basis check_ae10cae5e257_67.action = .yes :=
  recorded_iff check_ae10cae5e257_67 e
example : tests check_ae10cae5e257_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第五十二条（节选）　储备地块和待建地块分别由土地储备管理机构和土地权属单位依照本条例进行管理。
明示办理依据和办理记录
-/
def check_873902405857_52 : Rule :=
  ⟨"储备地块和待建地块分别由土地储备管理机构和土地权属单位", .standard, "依照本条例", "进行管理"⟩
theorem rule_873902405857_52 (e : Evidence) :
    review check_873902405857_52 e = .recorded ↔ e.scope check_873902405857_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_873902405857_52 e = .yes ∧ e.record check_873902405857_52.action = .yes ∧
      e.follows check_873902405857_52.basis check_873902405857_52.action = .yes :=
  recorded_iff check_873902405857_52 e
example : tests check_873902405857_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
