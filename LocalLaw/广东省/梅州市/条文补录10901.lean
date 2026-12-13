import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第八条（节选）　市、县（市、区）人民政府定期对有关部门实施优化要素配置促进创新创业工作开展评估，根据评估结果督促有关部门调整各项支持措施的具体条件、标准、期限等，并向社会公布。
所据情况和办理记录
-/
def check_ca920355f6b8_8 : Rule :=
  ⟨"市、县（市、区）人民政府定期对有关部门实施优化要素配置促进创新创业工作开展评估，", .circumstance, "根据评估结果", "督促有关部门调整各项支持措施的具体条件、标准、期限等，并向社会公布"⟩
theorem rule_ca920355f6b8_8 (e : Evidence) :
    review check_ca920355f6b8_8 e = .recorded ↔ e.scope check_ca920355f6b8_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ca920355f6b8_8 e = .yes ∧ e.record check_ca920355f6b8_8.action = .yes ∧
      e.follows check_ca920355f6b8_8.basis check_ca920355f6b8_8.action = .yes :=
  recorded_iff check_ca920355f6b8_8 e
example : tests check_ca920355f6b8_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十三条（节选）　新建区域的海绵城市建设，按照海绵城市专项规划要求进行连片建设和全过程管控，将海绵城市建设理念落实到城市规划建设管理全过程。
明示办理依据和办理记录
-/
def check_28e0f18d3994_13 : Rule :=
  ⟨"新建区域的海绵城市建设，", .standard, "按照海绵城市专项规划要求", "进行连片建设和全过程管控，将海绵城市建设理念落实到城市规划建设管理全过程"⟩
theorem rule_28e0f18d3994_13 (e : Evidence) :
    review check_28e0f18d3994_13 e = .recorded ↔ e.scope check_28e0f18d3994_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_28e0f18d3994_13 e = .yes ∧ e.record check_28e0f18d3994_13.action = .yes ∧
      e.follows check_28e0f18d3994_13.basis check_28e0f18d3994_13.action = .yes :=
  recorded_iff check_28e0f18d3994_13 e
example : tests check_28e0f18d3994_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
