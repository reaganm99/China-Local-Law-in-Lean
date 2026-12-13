import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十七条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_3bca8d2c5830_37 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_3bca8d2c5830_37 (e : Evidence) :
    inspectCase check_3bca8d2c5830_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bca8d2c5830_37.situation = .yes ∧ e.responseScope check_3bca8d2c5830_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bca8d2c5830_37.branch e = .yes ∧
    e.record check_3bca8d2c5830_37.branch check_3bca8d2c5830_37.response = .yes :=
  documented_iff check_3bca8d2c5830_37 e
example : tests check_3bca8d2c5830_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十四条（节选）　尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分条件和处分记录
-/
def check_df810be7c986_44 : Rule :=
  ⟨"尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_df810be7c986_44 (e : Evidence) :
    inspectCase check_df810be7c986_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df810be7c986_44.situation = .yes ∧ e.responseScope check_df810be7c986_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df810be7c986_44.branch e = .yes ∧
    e.record check_df810be7c986_44.branch check_df810be7c986_44.response = .yes :=
  documented_iff check_df810be7c986_44 e
example : tests check_df810be7c986_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十八条（节选）　尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分条件和处分记录
-/
def check_75e862d2e613_28 : Rule :=
  ⟨"尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_75e862d2e613_28 (e : Evidence) :
    inspectCase check_75e862d2e613_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75e862d2e613_28.situation = .yes ∧ e.responseScope check_75e862d2e613_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75e862d2e613_28.branch e = .yes ∧
    e.record check_75e862d2e613_28.branch check_75e862d2e613_28.response = .yes :=
  documented_iff check_75e862d2e613_28 e
example : tests check_75e862d2e613_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第三十三条（节选）　尚不构成犯罪的，依法给予行政处分。
处分条件和处分记录
-/
def check_f284913e1242_33 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_f284913e1242_33 (e : Evidence) :
    inspectCase check_f284913e1242_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f284913e1242_33.situation = .yes ∧ e.responseScope check_f284913e1242_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f284913e1242_33.branch e = .yes ∧
    e.record check_f284913e1242_33.branch check_f284913e1242_33.response = .yes :=
  documented_iff check_f284913e1242_33 e
example : tests check_f284913e1242_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第四十五条（节选）　尚不构成犯罪的，依法给予处分。
处分条件和处分记录
-/
def check_a05095de9da9_45 : Rule :=
  ⟨"尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_a05095de9da9_45 (e : Evidence) :
    inspectCase check_a05095de9da9_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a05095de9da9_45.situation = .yes ∧ e.responseScope check_a05095de9da9_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a05095de9da9_45.branch e = .yes ∧
    e.record check_a05095de9da9_45.branch check_a05095de9da9_45.response = .yes :=
  documented_iff check_a05095de9da9_45 e
example : tests check_a05095de9da9_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
