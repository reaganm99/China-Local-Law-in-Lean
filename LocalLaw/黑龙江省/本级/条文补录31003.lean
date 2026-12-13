import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第四十四条（节选）　尚不构成犯罪的，给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_d2e42380659c_44 : Rule :=
  ⟨"尚不构成犯罪的", "给予行政处分", .discipline⟩
theorem rule_d2e42380659c_44 (e : Evidence) :
    inspectCase check_d2e42380659c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2e42380659c_44.situation = .yes ∧ e.responseScope check_d2e42380659c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2e42380659c_44.branch e = .yes ∧
    e.record check_d2e42380659c_44.branch check_d2e42380659c_44.response = .yes :=
  documented_iff check_d2e42380659c_44 e
example : tests check_d2e42380659c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
