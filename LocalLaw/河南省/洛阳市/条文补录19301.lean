import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第九条（节选）　造成严重后果构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_2cb6c1df2582_9 : Rule :=
  ⟨"造成严重后果构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2cb6c1df2582_9 (e : Evidence) :
    inspectCase check_2cb6c1df2582_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cb6c1df2582_9.situation = .yes ∧ e.responseScope check_2cb6c1df2582_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cb6c1df2582_9.branch e = .yes ∧
    e.record check_2cb6c1df2582_9.branch check_2cb6c1df2582_9.response = .yes :=
  documented_iff check_2cb6c1df2582_9 e
example : tests check_2cb6c1df2582_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十七条（节选）　造成重大损失或者恶劣社会影响的，依法追究直接负责的主管人员和其他直接责任人员的责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_cbeff2c52096_57 : Rule :=
  ⟨"造成重大损失或者恶劣社会影响的", "依法追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_cbeff2c52096_57 (e : Evidence) :
    inspectCase check_cbeff2c52096_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbeff2c52096_57.situation = .yes ∧ e.responseScope check_cbeff2c52096_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbeff2c52096_57.branch e = .yes ∧
    e.record check_cbeff2c52096_57.branch check_cbeff2c52096_57.response = .yes :=
  documented_iff check_cbeff2c52096_57 e
example : tests check_cbeff2c52096_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十五条（节选）　供热行政主管部门、其他相关行政管理部门及其工作人员，违反本条例规定有下列行为之一的，对其主管人员及其他直接责任人员，应当依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_1a591a385af0_45 : Rule :=
  ⟨"供热行政主管部门、其他相关行政管理部门及其工作人员，违反本条例规定有下列行为之一的", "对其主管人员及其他直接责任人员，应当依法给予处分", .discipline⟩
theorem rule_1a591a385af0_45 (e : Evidence) :
    inspectCase check_1a591a385af0_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a591a385af0_45.situation = .yes ∧ e.responseScope check_1a591a385af0_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a591a385af0_45.branch e = .yes ∧
    e.record check_1a591a385af0_45.branch check_1a591a385af0_45.response = .yes :=
  documented_iff check_1a591a385af0_45 e
example : tests check_1a591a385af0_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
