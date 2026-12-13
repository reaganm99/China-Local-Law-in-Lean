import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第二十二条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
治安管理处罚转引记录
-/
def check_f869bbc21598_22 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_f869bbc21598_22 (e : Evidence) :
    inspectCase check_f869bbc21598_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f869bbc21598_22.situation = .yes ∧ e.responseScope check_f869bbc21598_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f869bbc21598_22.branch e = .yes ∧
    e.record check_f869bbc21598_22.branch check_f869bbc21598_22.response = .yes :=
  documented_iff check_f869bbc21598_22 e
example : tests check_f869bbc21598_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
