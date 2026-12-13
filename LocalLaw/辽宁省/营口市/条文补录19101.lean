import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十七条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_f29c50d73e8b_37 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_f29c50d73e8b_37 (e : Evidence) :
    inspectCase check_f29c50d73e8b_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f29c50d73e8b_37.situation = .yes ∧ e.responseScope check_f29c50d73e8b_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f29c50d73e8b_37.branch e = .yes ∧
    e.record check_f29c50d73e8b_37.branch check_f29c50d73e8b_37.response = .yes :=
  documented_iff check_f29c50d73e8b_37 e
example : tests check_f29c50d73e8b_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
