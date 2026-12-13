import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十四条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_fdd75db03942_54 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行修改，提出地方性法规解释草案表决稿"⟩
theorem rule_fdd75db03942_54 (e : Evidence) :
    review check_fdd75db03942_54 e = .recorded ↔ e.scope check_fdd75db03942_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fdd75db03942_54 e = .yes ∧ e.record check_fdd75db03942_54.action = .yes ∧
      e.follows check_fdd75db03942_54.basis check_fdd75db03942_54.action = .yes :=
  recorded_iff check_fdd75db03942_54 e
example : tests check_fdd75db03942_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第六条（节选）　市人民政府设立的青狮潭水库库区管理机构承担青狮潭水库饮用水水源保护和管理的综合协调和日常管理工作，依照法律法规建立健全饮用水水源保护管理的具体制度，履行本规定规定的职责和市、灵川县人民政府相关行政主管部门委托的其他职责。
明示办理依据和办理记录
-/
def check_d6a1c16629ae_6 : Rule :=
  ⟨"市人民政府设立的青狮潭水库库区管理机构承担青狮潭水库饮用水水源保护和管理的综合协调和日常管理工作，", .standard, "依照法律法规建立健全饮用水水源保护管理的具体制度", "履行本规定规定的职责和市、灵川县人民政府相关行政主管部门委托的其他职责"⟩
theorem rule_d6a1c16629ae_6 (e : Evidence) :
    review check_d6a1c16629ae_6 e = .recorded ↔ e.scope check_d6a1c16629ae_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d6a1c16629ae_6 e = .yes ∧ e.record check_d6a1c16629ae_6.action = .yes ∧
      e.follows check_d6a1c16629ae_6.basis check_d6a1c16629ae_6.action = .yes :=
  recorded_iff check_d6a1c16629ae_6 e
example : tests check_d6a1c16629ae_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
