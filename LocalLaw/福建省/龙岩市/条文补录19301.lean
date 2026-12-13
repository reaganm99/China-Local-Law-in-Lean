import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第二十五条（节选）　违反本条例规定，不履行或者不正确履行职责，有下列情形之一，对林长、副林长、森林警长以及林长制成员单位、林长制工作机构直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_76674ea6bbe2_25 : Rule :=
  ⟨"违反本条例规定，不履行或者不正确履行职责，有下列情形之一", "对林长、副林长、森林警长以及林长制成员单位、林长制工作机构直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_76674ea6bbe2_25 (e : Evidence) :
    inspectCase check_76674ea6bbe2_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76674ea6bbe2_25.situation = .yes ∧ e.responseScope check_76674ea6bbe2_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76674ea6bbe2_25.branch e = .yes ∧
    e.record check_76674ea6bbe2_25.branch check_76674ea6bbe2_25.response = .yes :=
  documented_iff check_76674ea6bbe2_25 e
example : tests check_76674ea6bbe2_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
