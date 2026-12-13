import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十二条（节选）　违反本条例规定，有下列情形之一的，由水行政主管部门、林业和草原主管部门、自然资源主管部门按照职责分工责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，有违法所得的，没收违法所得；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bb2e60a752e5_32 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由水行政主管部门、林业和草原主管部门、自然资源主管部门按照职责分工责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，有违法所得的", "没收违法所得", .impose⟩
theorem rule_bb2e60a752e5_32 (e : Evidence) :
    inspectCase check_bb2e60a752e5_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb2e60a752e5_32.situation = .yes ∧ e.responseScope check_bb2e60a752e5_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb2e60a752e5_32.branch e = .yes ∧
    e.record check_bb2e60a752e5_32.branch check_bb2e60a752e5_32.response = .yes :=
  documented_iff check_bb2e60a752e5_32 e
example : tests check_bb2e60a752e5_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
