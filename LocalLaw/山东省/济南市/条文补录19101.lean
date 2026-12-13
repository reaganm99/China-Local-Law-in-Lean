import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_50cc0b53432a_15 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_50cc0b53432a_15 (e : Evidence) :
    inspectCase check_50cc0b53432a_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50cc0b53432a_15.situation = .yes ∧ e.responseScope check_50cc0b53432a_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50cc0b53432a_15.branch e = .yes ∧
    e.record check_50cc0b53432a_15.branch check_50cc0b53432a_15.response = .yes :=
  documented_iff check_50cc0b53432a_15 e
example : tests check_50cc0b53432a_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_ea6bed7598ef_62 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ea6bed7598ef_62 (e : Evidence) :
    inspectCase check_ea6bed7598ef_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea6bed7598ef_62.situation = .yes ∧ e.responseScope check_ea6bed7598ef_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea6bed7598ef_62.branch e = .yes ∧
    e.record check_ea6bed7598ef_62.branch check_ea6bed7598ef_62.response = .yes :=
  documented_iff check_ea6bed7598ef_62 e
example : tests check_ea6bed7598ef_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_a73b39daba73_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a73b39daba73_32 (e : Evidence) :
    inspectCase check_a73b39daba73_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a73b39daba73_32.situation = .yes ∧ e.responseScope check_a73b39daba73_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a73b39daba73_32.branch e = .yes ∧
    e.record check_a73b39daba73_32.branch check_a73b39daba73_32.response = .yes :=
  documented_iff check_a73b39daba73_32 e
example : tests check_a73b39daba73_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_284707f7a9b2_39 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_284707f7a9b2_39 (e : Evidence) :
    inspectCase check_284707f7a9b2_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_284707f7a9b2_39.situation = .yes ∧ e.responseScope check_284707f7a9b2_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_284707f7a9b2_39.branch e = .yes ∧
    e.record check_284707f7a9b2_39.branch check_284707f7a9b2_39.response = .yes :=
  documented_iff check_284707f7a9b2_39 e
example : tests check_284707f7a9b2_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
