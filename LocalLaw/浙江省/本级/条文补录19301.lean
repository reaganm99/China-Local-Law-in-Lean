import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四十三条（节选）　行政机关、综合行政服务机构及其工作人员有下列行为之一的，由有权机关按照法定职权责令改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_75335300d542_43 : Rule :=
  ⟨"行政机关、综合行政服务机构及其工作人员有下列行为之一的", "由有权机关按照法定职权责令改正", .rectify⟩
theorem rule_75335300d542_43 (e : Evidence) :
    inspectCase check_75335300d542_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75335300d542_43.situation = .yes ∧ e.responseScope check_75335300d542_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75335300d542_43.branch e = .yes ∧
    e.record check_75335300d542_43.branch check_75335300d542_43.response = .yes :=
  documented_iff check_75335300d542_43 e
example : tests check_75335300d542_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
