import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第五十八条（节选）　造成损失的，依法予以赔偿；
损害赔偿的分支记录
-/
def check_84990a8038d7_58 : Rule :=
  ⟨"造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_84990a8038d7_58 (e : Evidence) :
    inspectCase check_84990a8038d7_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84990a8038d7_58.situation = .yes ∧ e.responseScope check_84990a8038d7_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84990a8038d7_58.branch e = .yes ∧
    e.record check_84990a8038d7_58.branch check_84990a8038d7_58.response = .yes :=
  documented_iff check_84990a8038d7_58 e
example : tests check_84990a8038d7_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十一条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_362e5db5185c_41 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_362e5db5185c_41 (e : Evidence) :
    inspectCase check_362e5db5185c_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_362e5db5185c_41.situation = .yes ∧ e.responseScope check_362e5db5185c_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_362e5db5185c_41.branch e = .yes ∧
    e.record check_362e5db5185c_41.branch check_362e5db5185c_41.response = .yes :=
  documented_iff check_362e5db5185c_41 e
example : tests check_362e5db5185c_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
