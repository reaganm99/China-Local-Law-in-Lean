import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第二十条（节选）　造成损失的，依法承担赔偿责任。
损害赔偿的分支记录
-/
def check_da81aaf6bfe0_20 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_da81aaf6bfe0_20 (e : Evidence) :
    inspectCase check_da81aaf6bfe0_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da81aaf6bfe0_20.situation = .yes ∧ e.responseScope check_da81aaf6bfe0_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da81aaf6bfe0_20.branch e = .yes ∧
    e.record check_da81aaf6bfe0_20.branch check_da81aaf6bfe0_20.response = .yes :=
  documented_iff check_da81aaf6bfe0_20 e
example : tests check_da81aaf6bfe0_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
