import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第五十一条（节选）　对道路交通安全违法行为，依照有关法律、法规、规章和本条例的规定处罚；
本项后果与明列前提下的处理依据转引核对
-/
def check_1310f342a142_51 : Rule :=
  ⟨"对道路交通安全违法行为", "依照有关法律、法规、规章和本条例的规定处罚", .refer⟩
theorem rule_1310f342a142_51 (e : Evidence) :
    inspectCase check_1310f342a142_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1310f342a142_51.situation = .yes ∧ e.responseScope check_1310f342a142_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1310f342a142_51.branch e = .yes ∧
    e.record check_1310f342a142_51.branch check_1310f342a142_51.response = .yes :=
  documented_iff check_1310f342a142_51 e
example : tests check_1310f342a142_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
