import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十一条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_3fd52927ae36_61 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_3fd52927ae36_61 (e : Evidence) :
    review check_3fd52927ae36_61 e = .recorded ↔ e.scope check_3fd52927ae36_61.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3fd52927ae36_61 e = .yes ∧ e.record check_3fd52927ae36_61.action = .yes ∧
      e.follows check_3fd52927ae36_61.basis check_3fd52927ae36_61.action = .yes :=
  recorded_iff check_3fd52927ae36_61 e
example : tests check_3fd52927ae36_61 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第十条（节选）　（四）监督施工单位建立扬尘污染防治制度，按照合同落实各项扬尘污染防治措施。
明示办理依据和办理记录
-/
def check_03891d383d89_10 : Rule :=
  ⟨"（四）监督施工单位建立扬尘污染防治制度，", .standard, "按照合同", "落实各项扬尘污染防治措施"⟩
theorem rule_03891d383d89_10 (e : Evidence) :
    review check_03891d383d89_10 e = .recorded ↔ e.scope check_03891d383d89_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_03891d383d89_10 e = .yes ∧ e.record check_03891d383d89_10.action = .yes ∧
      e.follows check_03891d383d89_10.basis check_03891d383d89_10.action = .yes :=
  recorded_iff check_03891d383d89_10 e
example : tests check_03891d383d89_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十九条（节选）　对分散于农户中种植新会柑、生产新会陈皮的，鼓励新会陈皮行业组织和农业合作社按照有关行业标准、企业标准进行生产指导和技术服务。
明示办理依据和办理记录
-/
def check_ff05701a1763_29 : Rule :=
  ⟨"对分散于农户中种植新会柑、生产新会陈皮的，鼓励新会陈皮行业组织和农业合作社", .standard, "按照有关行业标准、企业标准", "进行生产指导和技术服务"⟩
theorem rule_ff05701a1763_29 (e : Evidence) :
    review check_ff05701a1763_29 e = .recorded ↔ e.scope check_ff05701a1763_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff05701a1763_29 e = .yes ∧ e.record check_ff05701a1763_29.action = .yes ∧
      e.follows check_ff05701a1763_29.basis check_ff05701a1763_29.action = .yes :=
  recorded_iff check_ff05701a1763_29 e
example : tests check_ff05701a1763_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
