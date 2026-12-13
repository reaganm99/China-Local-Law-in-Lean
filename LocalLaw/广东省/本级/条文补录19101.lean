import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第六十一条（节选）　违反治安管理规定的，依法给予治安管理处罚；
治安管理处罚转引记录
-/
def check_de57a38d7235_61 : Rule :=
  ⟨"违反治安管理规定的", "依法给予治安管理处罚", .impose⟩
theorem rule_de57a38d7235_61 (e : Evidence) :
    inspectCase check_de57a38d7235_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de57a38d7235_61.situation = .yes ∧ e.responseScope check_de57a38d7235_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de57a38d7235_61.branch e = .yes ∧
    e.record check_de57a38d7235_61.branch check_de57a38d7235_61.response = .yes :=
  documented_iff check_de57a38d7235_61 e
example : tests check_de57a38d7235_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第五十条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_376e2d9f083a_50 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_376e2d9f083a_50 (e : Evidence) :
    inspectCase check_376e2d9f083a_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_376e2d9f083a_50.situation = .yes ∧ e.responseScope check_376e2d9f083a_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_376e2d9f083a_50.branch e = .yes ∧
    e.record check_376e2d9f083a_50.branch check_376e2d9f083a_50.response = .yes :=
  documented_iff check_376e2d9f083a_50 e
example : tests check_376e2d9f083a_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6476eff2df5f_27 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6476eff2df5f_27 (e : Evidence) :
    inspectCase check_6476eff2df5f_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6476eff2df5f_27.situation = .yes ∧ e.responseScope check_6476eff2df5f_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6476eff2df5f_27.branch e = .yes ∧
    e.record check_6476eff2df5f_27.branch check_6476eff2df5f_27.response = .yes :=
  documented_iff check_6476eff2df5f_27 e
example : tests check_6476eff2df5f_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_a1b48d54ba55_33 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a1b48d54ba55_33 (e : Evidence) :
    inspectCase check_a1b48d54ba55_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1b48d54ba55_33.situation = .yes ∧ e.responseScope check_a1b48d54ba55_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1b48d54ba55_33.branch e = .yes ∧
    e.record check_a1b48d54ba55_33.branch check_a1b48d54ba55_33.response = .yes :=
  documented_iff check_a1b48d54ba55_33 e
example : tests check_a1b48d54ba55_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
