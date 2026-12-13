import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十八条（节选）　负有防沙治沙管理职责的行政机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由本单位、监察机关或者上级主管部门依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_dfe7bd8f41df_38 : Rule :=
  ⟨"负有防沙治沙管理职责的行政机关有下列行为之一的", "对直接负责的主管人员和其他直接责任人员，由本单位、监察机关或者上级主管部门依法给予处分", .discipline⟩
theorem rule_dfe7bd8f41df_38 (e : Evidence) :
    inspectCase check_dfe7bd8f41df_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfe7bd8f41df_38.situation = .yes ∧ e.responseScope check_dfe7bd8f41df_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfe7bd8f41df_38.branch e = .yes ∧
    e.record check_dfe7bd8f41df_38.branch check_dfe7bd8f41df_38.response = .yes :=
  documented_iff check_dfe7bd8f41df_38 e
example : tests check_dfe7bd8f41df_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_752bd0e5a611_37 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_752bd0e5a611_37 (e : Evidence) :
    inspectCase check_752bd0e5a611_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_752bd0e5a611_37.situation = .yes ∧ e.responseScope check_752bd0e5a611_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_752bd0e5a611_37.branch e = .yes ∧
    e.record check_752bd0e5a611_37.branch check_752bd0e5a611_37.response = .yes :=
  documented_iff check_752bd0e5a611_37 e
example : tests check_752bd0e5a611_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_314815dd714e_47 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_314815dd714e_47 (e : Evidence) :
    inspectCase check_314815dd714e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314815dd714e_47.situation = .yes ∧ e.responseScope check_314815dd714e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314815dd714e_47.branch e = .yes ∧
    e.record check_314815dd714e_47.branch check_314815dd714e_47.response = .yes :=
  documented_iff check_314815dd714e_47 e
example : tests check_314815dd714e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十八条（节选）　违反本办法规定，编造、散布地震谣言扰乱社会治安秩序的，依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_314815dd714e_48 : Rule :=
  ⟨"违反本办法规定，编造、散布地震谣言扰乱社会治安秩序的", "依照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_314815dd714e_48 (e : Evidence) :
    inspectCase check_314815dd714e_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314815dd714e_48.situation = .yes ∧ e.responseScope check_314815dd714e_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314815dd714e_48.branch e = .yes ∧
    e.record check_314815dd714e_48.branch check_314815dd714e_48.response = .yes :=
  documented_iff check_314815dd714e_48 e
example : tests check_314815dd714e_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十九条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规的规定予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_314815dd714e_49 : Rule :=
  ⟨"违反本办法规定", "应当承担法律责任的其他行为，依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_314815dd714e_49 (e : Evidence) :
    inspectCase check_314815dd714e_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314815dd714e_49.situation = .yes ∧ e.responseScope check_314815dd714e_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314815dd714e_49.branch e = .yes ∧
    e.record check_314815dd714e_49.branch check_314815dd714e_49.response = .yes :=
  documented_iff check_314815dd714e_49 e
example : tests check_314815dd714e_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
