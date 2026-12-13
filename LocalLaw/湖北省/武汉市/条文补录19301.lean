import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十五条（节选）　公积金管理中心有本条例第三十四条规定的情形之一的，责令限期改正，并可以对直接负责的主管人员和其他直接责任人员依法给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_e181b4e11718_45 : Rule :=
  ⟨"公积金管理中心有本条例第三十四条规定的情形之一的", "责令限期改正，并可以对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_e181b4e11718_45 (e : Evidence) :
    inspectCase check_e181b4e11718_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e181b4e11718_45.situation = .yes ∧ e.responseScope check_e181b4e11718_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e181b4e11718_45.branch e = .yes ∧
    e.record check_e181b4e11718_45.branch check_e181b4e11718_45.response = .yes :=
  documented_iff check_e181b4e11718_45 e
example : tests check_e181b4e11718_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第五十条（节选）　有关部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_c6901a439bd2_50 : Rule :=
  ⟨"有关部门及其工作人员有下列情形之一的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_c6901a439bd2_50 (e : Evidence) :
    inspectCase check_c6901a439bd2_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6901a439bd2_50.situation = .yes ∧ e.responseScope check_c6901a439bd2_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6901a439bd2_50.branch e = .yes ∧
    e.record check_c6901a439bd2_50.branch check_c6901a439bd2_50.response = .yes :=
  documented_iff check_c6901a439bd2_50 e
example : tests check_c6901a439bd2_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十八条（节选）　情节特别严重的，吊销其执业证书。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_61745e5b11f8_48 : Rule :=
  ⟨"情节特别严重的", "吊销其执业证书", .impose⟩
theorem rule_61745e5b11f8_48 (e : Evidence) :
    inspectCase check_61745e5b11f8_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61745e5b11f8_48.situation = .yes ∧ e.responseScope check_61745e5b11f8_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61745e5b11f8_48.branch e = .yes ∧
    e.record check_61745e5b11f8_48.branch check_61745e5b11f8_48.response = .yes :=
  documented_iff check_61745e5b11f8_48 e
example : tests check_61745e5b11f8_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
