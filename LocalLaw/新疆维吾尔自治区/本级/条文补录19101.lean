import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十二条（节选）　给他人造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_671a464ead47_22 : Rule :=
  ⟨"给他人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_671a464ead47_22 (e : Evidence) :
    inspectCase check_671a464ead47_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_671a464ead47_22.situation = .yes ∧ e.responseScope check_671a464ead47_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_671a464ead47_22.branch e = .yes ∧
    e.record check_671a464ead47_22.branch check_671a464ead47_22.response = .yes :=
  documented_iff check_671a464ead47_22 e
example : tests check_671a464ead47_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_262cd64c1084_46 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_262cd64c1084_46 (e : Evidence) :
    inspectCase check_262cd64c1084_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_262cd64c1084_46.situation = .yes ∧ e.responseScope check_262cd64c1084_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_262cd64c1084_46.branch e = .yes ∧
    e.record check_262cd64c1084_46.branch check_262cd64c1084_46.response = .yes :=
  documented_iff check_262cd64c1084_46 e
example : tests check_262cd64c1084_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_ff72401dd178_52 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ff72401dd178_52 (e : Evidence) :
    inspectCase check_ff72401dd178_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff72401dd178_52.situation = .yes ∧ e.responseScope check_ff72401dd178_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff72401dd178_52.branch e = .yes ∧
    e.record check_ff72401dd178_52.branch check_ff72401dd178_52.response = .yes :=
  documented_iff check_ff72401dd178_52 e
example : tests check_ff72401dd178_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第五十三条（节选）　造成损失的，依法承担民事赔偿责任；
损害赔偿的分支记录
-/
def check_ff72401dd178_53 : Rule :=
  ⟨"造成损失的", "依法承担民事赔偿责任", .compensate⟩
theorem rule_ff72401dd178_53 (e : Evidence) :
    inspectCase check_ff72401dd178_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff72401dd178_53.situation = .yes ∧ e.responseScope check_ff72401dd178_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff72401dd178_53.branch e = .yes ∧
    e.record check_ff72401dd178_53.branch check_ff72401dd178_53.response = .yes :=
  documented_iff check_ff72401dd178_53 e
example : tests check_ff72401dd178_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
