import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十八条（节选）　造成损失的，依法承担赔偿责任；
损害赔偿的分支记录
-/
def check_4379b9a28128_48 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_4379b9a28128_48 (e : Evidence) :
    inspectCase check_4379b9a28128_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4379b9a28128_48.situation = .yes ∧ e.responseScope check_4379b9a28128_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4379b9a28128_48.branch e = .yes ∧
    e.record check_4379b9a28128_48.branch check_4379b9a28128_48.response = .yes :=
  documented_iff check_4379b9a28128_48 e
example : tests check_4379b9a28128_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_cb302f924219_28 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cb302f924219_28 (e : Evidence) :
    inspectCase check_cb302f924219_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb302f924219_28.situation = .yes ∧ e.responseScope check_cb302f924219_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb302f924219_28.branch e = .yes ∧
    e.record check_cb302f924219_28.branch check_cb302f924219_28.response = .yes :=
  documented_iff check_cb302f924219_28 e
example : tests check_cb302f924219_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_f4a70640f0d7_14 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f4a70640f0d7_14 (e : Evidence) :
    inspectCase check_f4a70640f0d7_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4a70640f0d7_14.situation = .yes ∧ e.responseScope check_f4a70640f0d7_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4a70640f0d7_14.branch e = .yes ∧
    e.record check_f4a70640f0d7_14.branch check_f4a70640f0d7_14.response = .yes :=
  documented_iff check_f4a70640f0d7_14 e
example : tests check_f4a70640f0d7_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
