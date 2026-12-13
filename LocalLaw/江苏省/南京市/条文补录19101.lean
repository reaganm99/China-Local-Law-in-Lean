import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十四条（节选）　违反治安管理规定的，依法给予治安管理处罚；
治安管理处罚转引记录
-/
def check_64ce80d6b047_34 : Rule :=
  ⟨"违反治安管理规定的", "依法给予治安管理处罚", .impose⟩
theorem rule_64ce80d6b047_34 (e : Evidence) :
    inspectCase check_64ce80d6b047_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ce80d6b047_34.situation = .yes ∧ e.responseScope check_64ce80d6b047_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ce80d6b047_34.branch e = .yes ∧
    e.record check_64ce80d6b047_34.branch check_64ce80d6b047_34.response = .yes :=
  documented_iff check_64ce80d6b047_34 e
example : tests check_64ce80d6b047_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
