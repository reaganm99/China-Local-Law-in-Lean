import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十二条（节选）　常务委员会根据实际需要设立基层立法联系点，建立联系和指导工作机制，深入听取基层群众和有关方面对法规草案和立法工作的意见建议。
所据情况和办理记录
-/
def check_0230585ca992_52 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，建立联系和指导工作机制，深入听取基层群众和有关方面对法规草案和立法工作的意见建议"⟩
theorem rule_0230585ca992_52 (e : Evidence) :
    review check_0230585ca992_52 e = .recorded ↔ e.scope check_0230585ca992_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0230585ca992_52 e = .yes ∧ e.record check_0230585ca992_52.action = .yes ∧
      e.follows check_0230585ca992_52.basis check_0230585ca992_52.action = .yes :=
  recorded_iff check_0230585ca992_52 e
example : tests check_0230585ca992_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十条（节选）　市、县（区）人民政府确定的城市公园行政主管部门按照法定程序和要求，组织对城市公园建设项目进行验收。
明示办理依据和办理记录
-/
def check_216f9cbd1eb5_10 : Rule :=
  ⟨"市、县（区）人民政府确定的城市公园行政主管部门", .standard, "按照法定程序和要求", "组织对城市公园建设项目进行验收"⟩
theorem rule_216f9cbd1eb5_10 (e : Evidence) :
    review check_216f9cbd1eb5_10 e = .recorded ↔ e.scope check_216f9cbd1eb5_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_216f9cbd1eb5_10 e = .yes ∧ e.record check_216f9cbd1eb5_10.action = .yes ∧
      e.follows check_216f9cbd1eb5_10.basis check_216f9cbd1eb5_10.action = .yes :=
  recorded_iff check_216f9cbd1eb5_10 e
example : tests check_216f9cbd1eb5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
