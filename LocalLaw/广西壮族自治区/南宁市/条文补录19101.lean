import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十六条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_19822b9404c3_36 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_19822b9404c3_36 (e : Evidence) :
    inspectCase check_19822b9404c3_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19822b9404c3_36.situation = .yes ∧ e.responseScope check_19822b9404c3_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19822b9404c3_36.branch e = .yes ∧
    e.record check_19822b9404c3_36.branch check_19822b9404c3_36.response = .yes :=
  documented_iff check_19822b9404c3_36 e
example : tests check_19822b9404c3_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
