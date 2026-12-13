import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第二十二条（节选）　本条例未作出具体处罚规定的其他违法行为，依据有关法律、法规处罚。
本项后果与明列前提下的处理依据转引核对
-/
def check_09a088c37066_22 : Rule :=
  ⟨"本条例未作出具体处罚规定的其他违法行为", "依据有关法律、法规处罚", .refer⟩
theorem rule_09a088c37066_22 (e : Evidence) :
    inspectCase check_09a088c37066_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_09a088c37066_22.situation = .yes ∧ e.responseScope check_09a088c37066_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_09a088c37066_22.branch e = .yes ∧
    e.record check_09a088c37066_22.branch check_09a088c37066_22.response = .yes :=
  documented_iff check_09a088c37066_22 e
example : tests check_09a088c37066_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
