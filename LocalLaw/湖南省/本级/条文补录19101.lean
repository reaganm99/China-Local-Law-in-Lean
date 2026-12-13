import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_796b1feae33f_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_796b1feae33f_37 (e : Evidence) :
    inspectCase check_796b1feae33f_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_796b1feae33f_37.situation = .yes ∧ e.responseScope check_796b1feae33f_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_796b1feae33f_37.branch e = .yes ∧
    e.record check_796b1feae33f_37.branch check_796b1feae33f_37.response = .yes :=
  documented_iff check_796b1feae33f_37 e
example : tests check_796b1feae33f_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_796b1feae33f_38 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_796b1feae33f_38 (e : Evidence) :
    inspectCase check_796b1feae33f_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_796b1feae33f_38.situation = .yes ∧ e.responseScope check_796b1feae33f_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_796b1feae33f_38.branch e = .yes ∧
    e.record check_796b1feae33f_38.branch check_796b1feae33f_38.response = .yes :=
  documented_iff check_796b1feae33f_38 e
example : tests check_796b1feae33f_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_796b1feae33f_44 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_796b1feae33f_44 (e : Evidence) :
    inspectCase check_796b1feae33f_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_796b1feae33f_44.situation = .yes ∧ e.responseScope check_796b1feae33f_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_796b1feae33f_44.branch e = .yes ∧
    e.record check_796b1feae33f_44.branch check_796b1feae33f_44.response = .yes :=
  documented_iff check_796b1feae33f_44 e
example : tests check_796b1feae33f_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6541e4dba106_18 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6541e4dba106_18 (e : Evidence) :
    inspectCase check_6541e4dba106_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6541e4dba106_18.situation = .yes ∧ e.responseScope check_6541e4dba106_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6541e4dba106_18.branch e = .yes ∧
    e.record check_6541e4dba106_18.branch check_6541e4dba106_18.response = .yes :=
  documented_iff check_6541e4dba106_18 e
example : tests check_6541e4dba106_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0dada6e1046a_29 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0dada6e1046a_29 (e : Evidence) :
    inspectCase check_0dada6e1046a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0dada6e1046a_29.situation = .yes ∧ e.responseScope check_0dada6e1046a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0dada6e1046a_29.branch e = .yes ∧
    e.record check_0dada6e1046a_29.branch check_0dada6e1046a_29.response = .yes :=
  documented_iff check_0dada6e1046a_29 e
example : tests check_0dada6e1046a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
