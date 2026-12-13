import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十四条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_8504fb5c92d5_64 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_8504fb5c92d5_64 (e : Evidence) :
    inspectCase check_8504fb5c92d5_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8504fb5c92d5_64.situation = .yes ∧ e.responseScope check_8504fb5c92d5_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8504fb5c92d5_64.branch e = .yes ∧
    e.record check_8504fb5c92d5_64.branch check_8504fb5c92d5_64.response = .yes :=
  documented_iff check_8504fb5c92d5_64 e
example : tests check_8504fb5c92d5_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十五条（节选）　构成违反治安管理行为的，依法给予治安管理处罚；
治安管理处罚转引记录
-/
def check_8504fb5c92d5_65 : Rule :=
  ⟨"构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_8504fb5c92d5_65 (e : Evidence) :
    inspectCase check_8504fb5c92d5_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8504fb5c92d5_65.situation = .yes ∧ e.responseScope check_8504fb5c92d5_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8504fb5c92d5_65.branch e = .yes ∧
    e.record check_8504fb5c92d5_65.branch check_8504fb5c92d5_65.response = .yes :=
  documented_iff check_8504fb5c92d5_65 e
example : tests check_8504fb5c92d5_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
