import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_a52e78b2d8da_24 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a52e78b2d8da_24 (e : Evidence) :
    inspectCase check_a52e78b2d8da_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a52e78b2d8da_24.situation = .yes ∧ e.responseScope check_a52e78b2d8da_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a52e78b2d8da_24.branch e = .yes ∧
    e.record check_a52e78b2d8da_24.branch check_a52e78b2d8da_24.response = .yes :=
  documented_iff check_a52e78b2d8da_24 e
example : tests check_a52e78b2d8da_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十九条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_76896c41a232_29 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_76896c41a232_29 (e : Evidence) :
    inspectCase check_76896c41a232_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76896c41a232_29.situation = .yes ∧ e.responseScope check_76896c41a232_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76896c41a232_29.branch e = .yes ∧
    e.record check_76896c41a232_29.branch check_76896c41a232_29.response = .yes :=
  documented_iff check_76896c41a232_29 e
example : tests check_76896c41a232_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第五十条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_686679d1da66_50 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_686679d1da66_50 (e : Evidence) :
    inspectCase check_686679d1da66_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_686679d1da66_50.situation = .yes ∧ e.responseScope check_686679d1da66_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_686679d1da66_50.branch e = .yes ∧
    e.record check_686679d1da66_50.branch check_686679d1da66_50.response = .yes :=
  documented_iff check_686679d1da66_50 e
example : tests check_686679d1da66_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四十四条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_6d08c8f9923f_44 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_6d08c8f9923f_44 (e : Evidence) :
    inspectCase check_6d08c8f9923f_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d08c8f9923f_44.situation = .yes ∧ e.responseScope check_6d08c8f9923f_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d08c8f9923f_44.branch e = .yes ∧
    e.record check_6d08c8f9923f_44.branch check_6d08c8f9923f_44.response = .yes :=
  documented_iff check_6d08c8f9923f_44 e
example : tests check_6d08c8f9923f_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第五十四条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_4345d502c9a6_54 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_4345d502c9a6_54 (e : Evidence) :
    inspectCase check_4345d502c9a6_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4345d502c9a6_54.situation = .yes ∧ e.responseScope check_4345d502c9a6_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4345d502c9a6_54.branch e = .yes ∧
    e.record check_4345d502c9a6_54.branch check_4345d502c9a6_54.response = .yes :=
  documented_iff check_4345d502c9a6_54 e
example : tests check_4345d502c9a6_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_208942c30fe6_56 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_208942c30fe6_56 (e : Evidence) :
    inspectCase check_208942c30fe6_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_208942c30fe6_56.situation = .yes ∧ e.responseScope check_208942c30fe6_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_208942c30fe6_56.branch e = .yes ∧
    e.record check_208942c30fe6_56.branch check_208942c30fe6_56.response = .yes :=
  documented_iff check_208942c30fe6_56 e
example : tests check_208942c30fe6_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
