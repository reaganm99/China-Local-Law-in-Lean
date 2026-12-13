import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十七条（节选）　没有造成严重后果，尚不构成犯罪的，对部门或者机构负有责任的主管人员和其他直接责任人员给予降级或者撤职处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_d934c067feff_27 : Rule :=
  ⟨"没有造成严重后果，尚不构成犯罪的", "对部门或者机构负有责任的主管人员和其他直接责任人员给予降级或者撤职处分", .discipline⟩
theorem rule_d934c067feff_27 (e : Evidence) :
    inspectCase check_d934c067feff_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d934c067feff_27.situation = .yes ∧ e.responseScope check_d934c067feff_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d934c067feff_27.branch e = .yes ∧
    e.record check_d934c067feff_27.branch check_d934c067feff_27.response = .yes :=
  documented_iff check_d934c067feff_27 e
example : tests check_d934c067feff_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第十九条（节选）　属本条例第十条行为的，责令改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_bcf33b333e4e_19 : Rule :=
  ⟨"属本条例第十条行为的", "责令改正", .rectify⟩
theorem rule_bcf33b333e4e_19 (e : Evidence) :
    inspectCase check_bcf33b333e4e_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bcf33b333e4e_19.situation = .yes ∧ e.responseScope check_bcf33b333e4e_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bcf33b333e4e_19.branch e = .yes ∧
    e.record check_bcf33b333e4e_19.branch check_bcf33b333e4e_19.response = .yes :=
  documented_iff check_bcf33b333e4e_19 e
example : tests check_bcf33b333e4e_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第六十五条（节选）　公共信用信息管理机构、信用服务机构以及其他企业事业单位等在社会信用信息采集、归集、应用等过程中侵犯信用主体合法权益的，依法承担民事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_8569de9331d4_65 : Rule :=
  ⟨"公共信用信息管理机构、信用服务机构以及其他企业事业单位等在社会信用信息采集、归集、应用等过程中侵犯信用主体合法权益的", "依法承担民事责任", .liability⟩
theorem rule_8569de9331d4_65 (e : Evidence) :
    inspectCase check_8569de9331d4_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8569de9331d4_65.situation = .yes ∧ e.responseScope check_8569de9331d4_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8569de9331d4_65.branch e = .yes ∧
    e.record check_8569de9331d4_65.branch check_8569de9331d4_65.response = .yes :=
  documented_iff check_8569de9331d4_65 e
example : tests check_8569de9331d4_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第五十条（节选）　造成人身、财产或者其他损害的，依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_7331dedaea1a_50 : Rule :=
  ⟨"造成人身、财产或者其他损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_7331dedaea1a_50 (e : Evidence) :
    inspectCase check_7331dedaea1a_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7331dedaea1a_50.situation = .yes ∧ e.responseScope check_7331dedaea1a_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7331dedaea1a_50.branch e = .yes ∧
    e.record check_7331dedaea1a_50.branch check_7331dedaea1a_50.response = .yes :=
  documented_iff check_7331dedaea1a_50 e
example : tests check_7331dedaea1a_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
