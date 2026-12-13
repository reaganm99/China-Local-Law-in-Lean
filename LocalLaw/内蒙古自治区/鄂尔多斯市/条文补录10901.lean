import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五十八条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿。
所据情况和办理记录
-/
def check_9a8ce6c14dde_58 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出解释草案表决稿"⟩
theorem rule_9a8ce6c14dde_58 (e : Evidence) :
    review check_9a8ce6c14dde_58 e = .recorded ↔ e.scope check_9a8ce6c14dde_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9a8ce6c14dde_58 e = .yes ∧ e.record check_9a8ce6c14dde_58.action = .yes ∧
      e.follows check_9a8ce6c14dde_58.basis check_9a8ce6c14dde_58.action = .yes :=
  recorded_iff check_9a8ce6c14dde_58 e
example : tests check_9a8ce6c14dde_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十六条（节选）　市、旗区人民政府市场监督管理、生态环境、商务主管部门依据各自职责加强对汽油、柴油产品质量的监督管理，对流通领域的油库、加油站实行常态化双随机抽样检查。
授权范围和办理记录
-/
def check_b092dfed780c_36 : Rule :=
  ⟨"市、旗区人民政府市场监督管理、生态环境、商务主管部门", .authorization, "依据各自职责", "加强对汽油、柴油产品质量的监督管理，对流通领域的油库、加油站实行常态化双随机抽样检查"⟩
theorem rule_b092dfed780c_36 (e : Evidence) :
    review check_b092dfed780c_36 e = .recorded ↔ e.scope check_b092dfed780c_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b092dfed780c_36 e = .yes ∧ e.record check_b092dfed780c_36.action = .yes ∧
      e.follows check_b092dfed780c_36.basis check_b092dfed780c_36.action = .yes :=
  recorded_iff check_b092dfed780c_36 e
example : tests check_b092dfed780c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
