import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_d2738782f38e_55 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d2738782f38e_55 (e : Evidence) :
    inspectCase check_d2738782f38e_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2738782f38e_55.situation = .yes ∧ e.responseScope check_d2738782f38e_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2738782f38e_55.branch e = .yes ∧
    e.record check_d2738782f38e_55.branch check_d2738782f38e_55.response = .yes :=
  documented_iff check_d2738782f38e_55 e
example : tests check_d2738782f38e_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第七十二条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_94c68ecf1065_72 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_94c68ecf1065_72 (e : Evidence) :
    inspectCase check_94c68ecf1065_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94c68ecf1065_72.situation = .yes ∧ e.responseScope check_94c68ecf1065_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94c68ecf1065_72.branch e = .yes ∧
    e.record check_94c68ecf1065_72.branch check_94c68ecf1065_72.response = .yes :=
  documented_iff check_94c68ecf1065_72 e
example : tests check_94c68ecf1065_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_49d6357abb60_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_49d6357abb60_37 (e : Evidence) :
    inspectCase check_49d6357abb60_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_49d6357abb60_37.situation = .yes ∧ e.responseScope check_49d6357abb60_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_49d6357abb60_37.branch e = .yes ∧
    e.record check_49d6357abb60_37.branch check_49d6357abb60_37.response = .yes :=
  documented_iff check_49d6357abb60_37 e
example : tests check_49d6357abb60_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_56fc0a052800_26 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_56fc0a052800_26 (e : Evidence) :
    inspectCase check_56fc0a052800_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56fc0a052800_26.situation = .yes ∧ e.responseScope check_56fc0a052800_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56fc0a052800_26.branch e = .yes ∧
    e.record check_56fc0a052800_26.branch check_56fc0a052800_26.response = .yes :=
  documented_iff check_56fc0a052800_26 e
example : tests check_56fc0a052800_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_56fc0a052800_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_56fc0a052800_27 (e : Evidence) :
    inspectCase check_56fc0a052800_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56fc0a052800_27.situation = .yes ∧ e.responseScope check_56fc0a052800_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56fc0a052800_27.branch e = .yes ∧
    e.record check_56fc0a052800_27.branch check_56fc0a052800_27.response = .yes :=
  documented_iff check_56fc0a052800_27 e
example : tests check_56fc0a052800_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_56fc0a052800_28 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_56fc0a052800_28 (e : Evidence) :
    inspectCase check_56fc0a052800_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56fc0a052800_28.situation = .yes ∧ e.responseScope check_56fc0a052800_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56fc0a052800_28.branch e = .yes ∧
    e.record check_56fc0a052800_28.branch check_56fc0a052800_28.response = .yes :=
  documented_iff check_56fc0a052800_28 e
example : tests check_56fc0a052800_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
