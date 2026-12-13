import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十七条（节选）　安全生产监督管理部门或者其他负有安全生产监督管理职责的部门的工作人员，有下列情形之一的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_4731334622b0_37 : Rule :=
  ⟨"安全生产监督管理部门或者其他负有安全生产监督管理职责的部门的工作人员，有下列情形之一的", "依法给予行政处分", .discipline⟩
theorem rule_4731334622b0_37 (e : Evidence) :
    inspectCase check_4731334622b0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4731334622b0_37.situation = .yes ∧ e.responseScope check_4731334622b0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4731334622b0_37.branch e = .yes ∧
    e.record check_4731334622b0_37.branch check_4731334622b0_37.response = .yes :=
  documented_iff check_4731334622b0_37 e
example : tests check_4731334622b0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四十二条（节选）　违反本条例第二十二条规定，生产经营单位有下列行为之一的，责令限期改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_4731334622b0_42 : Rule :=
  ⟨"违反本条例第二十二条规定，生产经营单位有下列行为之一的", "责令限期改正", .rectify⟩
theorem rule_4731334622b0_42 (e : Evidence) :
    inspectCase check_4731334622b0_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4731334622b0_42.situation = .yes ∧ e.responseScope check_4731334622b0_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4731334622b0_42.branch e = .yes ∧
    e.record check_4731334622b0_42.branch check_4731334622b0_42.response = .yes :=
  documented_iff check_4731334622b0_42 e
example : tests check_4731334622b0_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
