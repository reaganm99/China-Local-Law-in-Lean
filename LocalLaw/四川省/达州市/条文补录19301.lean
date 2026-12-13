import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第三十二条（节选）　逾期不改正的，处一千元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f239a5ad7142_32 : Rule :=
  ⟨"逾期不改正的", "处一千元罚款", .impose⟩
theorem rule_f239a5ad7142_32 (e : Evidence) :
    inspectCase check_f239a5ad7142_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f239a5ad7142_32.situation = .yes ∧ e.responseScope check_f239a5ad7142_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f239a5ad7142_32.branch e = .yes ∧
    e.record check_f239a5ad7142_32.branch check_f239a5ad7142_32.response = .yes :=
  documented_iff check_f239a5ad7142_32 e
example : tests check_f239a5ad7142_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
