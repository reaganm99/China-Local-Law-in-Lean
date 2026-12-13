import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十三条（节选）　百谷遗址、高岭坡遗址、那赖遗址和布兵盆地洞穴遗址群等全国重点文物保护单位和自治区级文物保护单位的保护范围和建设控制地带根据自治区人民政府公布的范围确定。
明示办理依据和办理记录
-/
def check_751e73347d25_13 : Rule :=
  ⟨"百谷遗址、高岭坡遗址、那赖遗址和布兵盆地洞穴遗址群等全国重点文物保护单位和自治区级文物保护单位的保护范围和建设控制地带", .standard, "根据自治区人民政府公布的范围", "确定"⟩
theorem rule_751e73347d25_13 (e : Evidence) :
    review check_751e73347d25_13 e = .recorded ↔ e.scope check_751e73347d25_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_751e73347d25_13 e = .yes ∧ e.record check_751e73347d25_13.action = .yes ∧
      e.follows check_751e73347d25_13.basis check_751e73347d25_13.action = .yes :=
  recorded_iff check_751e73347d25_13 e
example : tests check_751e73347d25_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十四条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规的解释草案表决稿。
所据情况和办理记录
-/
def check_a34a827487c2_64 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规的解释草案表决稿"⟩
theorem rule_a34a827487c2_64 (e : Evidence) :
    review check_a34a827487c2_64 e = .recorded ↔ e.scope check_a34a827487c2_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a34a827487c2_64 e = .yes ∧ e.record check_a34a827487c2_64.action = .yes ∧
      e.follows check_a34a827487c2_64.basis check_a34a827487c2_64.action = .yes :=
  recorded_iff check_a34a827487c2_64 e
example : tests check_a34a827487c2_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
