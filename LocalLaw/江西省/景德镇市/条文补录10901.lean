import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四十六条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_f5c889cb55a4_46 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_f5c889cb55a4_46 (e : Evidence) :
    review check_f5c889cb55a4_46 e = .recorded ↔ e.scope check_f5c889cb55a4_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f5c889cb55a4_46 e = .yes ∧ e.record check_f5c889cb55a4_46.action = .yes ∧
      e.follows check_f5c889cb55a4_46.basis check_f5c889cb55a4_46.action = .yes :=
  recorded_iff check_f5c889cb55a4_46 e
example : tests check_f5c889cb55a4_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第五十二条（节选）　风景名胜区内与御窑厂遗址相关的遗产要素的保护管理，按照《景德镇市御窑厂遗址保护管理条例》执行。
明示办理依据和办理记录
-/
def check_c261f9d6802e_52 : Rule :=
  ⟨"风景名胜区内与御窑厂遗址相关的遗产要素的保护管理，", .standard, "按照《景德镇市御窑厂遗址保护管理条例》", "执行"⟩
theorem rule_c261f9d6802e_52 (e : Evidence) :
    review check_c261f9d6802e_52 e = .recorded ↔ e.scope check_c261f9d6802e_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c261f9d6802e_52 e = .yes ∧ e.record check_c261f9d6802e_52.action = .yes ∧
      e.follows check_c261f9d6802e_52.basis check_c261f9d6802e_52.action = .yes :=
  recorded_iff check_c261f9d6802e_52 e
example : tests check_c261f9d6802e_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
