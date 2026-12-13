import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第二十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_a743fc9b5b9e_28 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行统一审议，提出法规解释草案表决稿"⟩
theorem rule_a743fc9b5b9e_28 (e : Evidence) :
    review check_a743fc9b5b9e_28 e = .recorded ↔ e.scope check_a743fc9b5b9e_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a743fc9b5b9e_28 e = .yes ∧ e.record check_a743fc9b5b9e_28.action = .yes ∧
      e.follows check_a743fc9b5b9e_28.basis check_a743fc9b5b9e_28.action = .yes :=
  recorded_iff check_a743fc9b5b9e_28 e
example : tests check_a743fc9b5b9e_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文节选
第三条（节选）　市、县（区）爱国卫生运动委员会在本级人民政府领导下，指导、协调和监督有关部门按照本条例规定开展控制吸烟工作。
明示办理依据和办理记录
-/
def check_e0afbd5dfaa8_3 : Rule :=
  ⟨"市、县（区）爱国卫生运动委员会在本级人民政府领导下，指导、协调和监督有关部门", .standard, "按照本条例规定", "开展控制吸烟工作"⟩
theorem rule_e0afbd5dfaa8_3 (e : Evidence) :
    review check_e0afbd5dfaa8_3 e = .recorded ↔ e.scope check_e0afbd5dfaa8_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e0afbd5dfaa8_3 e = .yes ∧ e.record check_e0afbd5dfaa8_3.action = .yes ∧
      e.follows check_e0afbd5dfaa8_3.basis check_e0afbd5dfaa8_3.action = .yes :=
  recorded_iff check_e0afbd5dfaa8_3 e
example : tests check_e0afbd5dfaa8_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
