import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_6db6170ec30e_40 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6db6170ec30e_40 (e : Evidence) :
    inspectCase check_6db6170ec30e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6db6170ec30e_40.situation = .yes ∧ e.responseScope check_6db6170ec30e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6db6170ec30e_40.branch e = .yes ∧
    e.record check_6db6170ec30e_40.branch check_6db6170ec30e_40.response = .yes :=
  documented_iff check_6db6170ec30e_40 e
example : tests check_6db6170ec30e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_02613bc8e383_52 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_02613bc8e383_52 (e : Evidence) :
    inspectCase check_02613bc8e383_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02613bc8e383_52.situation = .yes ∧ e.responseScope check_02613bc8e383_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02613bc8e383_52.branch e = .yes ∧
    e.record check_02613bc8e383_52.branch check_02613bc8e383_52.response = .yes :=
  documented_iff check_02613bc8e383_52 e
example : tests check_02613bc8e383_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_0d1e46b165a9_48 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0d1e46b165a9_48 (e : Evidence) :
    inspectCase check_0d1e46b165a9_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d1e46b165a9_48.situation = .yes ∧ e.responseScope check_0d1e46b165a9_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d1e46b165a9_48.branch e = .yes ∧
    e.record check_0d1e46b165a9_48.branch check_0d1e46b165a9_48.response = .yes :=
  documented_iff check_0d1e46b165a9_48 e
example : tests check_0d1e46b165a9_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_dad72953b103_46 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_dad72953b103_46 (e : Evidence) :
    inspectCase check_dad72953b103_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dad72953b103_46.situation = .yes ∧ e.responseScope check_dad72953b103_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dad72953b103_46.branch e = .yes ∧
    e.record check_dad72953b103_46.branch check_dad72953b103_46.response = .yes :=
  documented_iff check_dad72953b103_46 e
example : tests check_dad72953b103_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
