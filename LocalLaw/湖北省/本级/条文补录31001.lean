import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第三十三条（节选）　违反本办法第十四条第四款、第六款规定，在崩塌滑坡危险区和泥石流易发区取土、挖沙、采石的，在二十五度以上陡坡地开垦种植农作物的，依照《中华人民共和国水土保持法》的规定给予处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b04108c9d107_33 : Rule :=
  ⟨"违反本办法第十四条第四款、第六款规定，在崩塌滑坡危险区和泥石流易发区取土、挖沙、采石的，在二十五度以上陡坡地开垦种植农作物的", "依照《中华人民共和国水土保持法》的规定给予处罚", .impose⟩
theorem rule_b04108c9d107_33 (e : Evidence) :
    inspectCase check_b04108c9d107_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b04108c9d107_33.situation = .yes ∧ e.responseScope check_b04108c9d107_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b04108c9d107_33.branch e = .yes ∧
    e.record check_b04108c9d107_33.branch check_b04108c9d107_33.response = .yes :=
  documented_iff check_b04108c9d107_33 e
example : tests check_b04108c9d107_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_b04108c9d107_36 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b04108c9d107_36 (e : Evidence) :
    inspectCase check_b04108c9d107_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b04108c9d107_36.situation = .yes ∧ e.responseScope check_b04108c9d107_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b04108c9d107_36.branch e = .yes ∧
    e.record check_b04108c9d107_36.branch check_b04108c9d107_36.response = .yes :=
  documented_iff check_b04108c9d107_36 e
example : tests check_b04108c9d107_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
