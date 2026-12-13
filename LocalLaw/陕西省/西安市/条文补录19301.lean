import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十条（节选）　违反本条例第八条规定，电动自行车、残疾人机动轮椅车未办理登记手续上道路行驶，或者未悬挂非机动车号牌的，残疾人机动轮椅车驾驶人未随车携带残疾人证的，处警告或者五十元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_7a974c3dd5b4_50 : Rule :=
  ⟨"违反本条例第八条规定，电动自行车、残疾人机动轮椅车未办理登记手续上道路行驶，或者未悬挂非机动车号牌的，残疾人机动轮椅车驾驶人未随车携带残疾人证的", "处警告或者五十元罚款", .impose⟩
theorem rule_7a974c3dd5b4_50 (e : Evidence) :
    inspectCase check_7a974c3dd5b4_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a974c3dd5b4_50.situation = .yes ∧ e.responseScope check_7a974c3dd5b4_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a974c3dd5b4_50.branch e = .yes ∧
    e.record check_7a974c3dd5b4_50.branch check_7a974c3dd5b4_50.response = .yes :=
  documented_iff check_7a974c3dd5b4_50 e
example : tests check_7a974c3dd5b4_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
