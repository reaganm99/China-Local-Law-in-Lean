import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十六条（节选）　市地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出市地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_75f8636c416e_46 : Rule :=
  ⟨"市地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出市地方性法规解释草案表决稿"⟩
theorem rule_75f8636c416e_46 (e : Evidence) :
    review check_75f8636c416e_46 e = .recorded ↔ e.scope check_75f8636c416e_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75f8636c416e_46 e = .yes ∧ e.record check_75f8636c416e_46.action = .yes ∧
      e.follows check_75f8636c416e_46.basis check_75f8636c416e_46.action = .yes :=
  recorded_iff check_75f8636c416e_46 e
example : tests check_75f8636c416e_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第七条（节选）　本市行政区域内各级河长按照河长制相关规定，负责河道（河段）水资源保护、水污染防治、水环境改善、水岸线管护、水生态修复、执法监管等工作的组织领导、综合协调和监督检查。
明示办理依据和办理记录
-/
def check_a8855950f0cf_7 : Rule :=
  ⟨"本市行政区域内各级河长", .standard, "按照河长制相关规定", "负责河道（河段）水资源保护、水污染防治、水环境改善、水岸线管护、水生态修复、执法监管等工作的组织领导、综合协调和监督检查"⟩
theorem rule_a8855950f0cf_7 (e : Evidence) :
    review check_a8855950f0cf_7 e = .recorded ↔ e.scope check_a8855950f0cf_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8855950f0cf_7 e = .yes ∧ e.record check_a8855950f0cf_7.action = .yes ∧
      e.follows check_a8855950f0cf_7.basis check_a8855950f0cf_7.action = .yes :=
  recorded_iff check_a8855950f0cf_7 e
example : tests check_a8855950f0cf_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
