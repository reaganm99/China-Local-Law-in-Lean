import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第二十四条（节选）　洛阳市尸乡沟商城遗址保护，依照本条例执行。
明示办理依据和办理记录
-/
def check_025ef944d995_24 : Rule :=
  ⟨"洛阳市尸乡沟商城遗址保护，", .standard, "依照本条例", "执行"⟩
theorem rule_025ef944d995_24 (e : Evidence) :
    review check_025ef944d995_24 e = .recorded ↔ e.scope check_025ef944d995_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_025ef944d995_24 e = .yes ∧ e.record check_025ef944d995_24.action = .yes ∧
      e.follows check_025ef944d995_24.basis check_025ef944d995_24.action = .yes :=
  recorded_iff check_025ef944d995_24 e
example : tests check_025ef944d995_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第四十九条（节选）　吉利区按照县（市）权限负责辖区内燃气管理工作。
授权范围和办理记录
-/
def check_615ac503356b_49 : Rule :=
  ⟨"吉利区", .authorization, "按照县（市）权限", "负责辖区内燃气管理工作"⟩
theorem rule_615ac503356b_49 (e : Evidence) :
    review check_615ac503356b_49 e = .recorded ↔ e.scope check_615ac503356b_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_615ac503356b_49 e = .yes ∧ e.record check_615ac503356b_49.action = .yes ∧
      e.follows check_615ac503356b_49.basis check_615ac503356b_49.action = .yes :=
  recorded_iff check_615ac503356b_49 e
example : tests check_615ac503356b_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十六条（节选）　市人民政府根据本市经济社会可持续发展、产业布局等需要，确立高新技术开发区等科技创新的先行先试区，支持其建立科学管理体制和高效灵活的创新机制，在股权激励、股份报价转让等政策方面先行先试，推动其加快实现创新驱动发展。
所据情况和办理记录
-/
def check_9bd25fc7e989_16 : Rule :=
  ⟨"市人民政府", .circumstance, "根据本市经济社会可持续发展、产业布局等需要", "确立高新技术开发区等科技创新的先行先试区，支持其建立科学管理体制和高效灵活的创新机制，在股权激励、股份报价转让等政策方面先行先试，推动其加快实现创新驱动发展"⟩
theorem rule_9bd25fc7e989_16 (e : Evidence) :
    review check_9bd25fc7e989_16 e = .recorded ↔ e.scope check_9bd25fc7e989_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9bd25fc7e989_16 e = .yes ∧ e.record check_9bd25fc7e989_16.action = .yes ∧
      e.follows check_9bd25fc7e989_16.basis check_9bd25fc7e989_16.action = .yes :=
  recorded_iff check_9bd25fc7e989_16 e
example : tests check_9bd25fc7e989_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
