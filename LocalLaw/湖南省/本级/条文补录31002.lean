import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第二十五条（节选）　对防震减灾中的违法行为，按照《中华人民共和国防震减灾法》和有关法律、法规给予处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_119536dbe657_25 : Rule :=
  ⟨"对防震减灾中的违法行为", "按照《中华人民共和国防震减灾法》和有关法律、法规给予处罚", .impose⟩
theorem rule_119536dbe657_25 (e : Evidence) :
    inspectCase check_119536dbe657_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_119536dbe657_25.situation = .yes ∧ e.responseScope check_119536dbe657_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_119536dbe657_25.branch e = .yes ∧
    e.record check_119536dbe657_25.branch check_119536dbe657_25.response = .yes :=
  documented_iff check_119536dbe657_25 e
example : tests check_119536dbe657_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
