import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十八条（节选）　逾期不改正的，处附属绿化工程合同价款百分之二以上百分之四以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_5ac078019551_38 : Rule :=
  ⟨"逾期不改正的", "处附属绿化工程合同价款百分之二以上百分之四以下的罚款", .impose⟩
theorem rule_5ac078019551_38 (e : Evidence) :
    inspectCase check_5ac078019551_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ac078019551_38.situation = .yes ∧ e.responseScope check_5ac078019551_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ac078019551_38.branch e = .yes ∧
    e.record check_5ac078019551_38.branch check_5ac078019551_38.response = .yes :=
  documented_iff check_5ac078019551_38 e
example : tests check_5ac078019551_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
