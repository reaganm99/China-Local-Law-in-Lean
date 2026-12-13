import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第四十二条（节选）　国家机关及其工作人员在社区治理工作中，未依法实施监督管理的，未依法及时受理检举、投诉和控告或者未及时处理的，以及有其他玩忽职守、滥用职权、徇私舞弊等行为之一的，由有权机关责令改正、通报批评；
本项后果与明列前提下的责令事项及前提核对
-/
def check_4c18786bd49a_42 : Rule :=
  ⟨"国家机关及其工作人员在社区治理工作中，未依法实施监督管理的，未依法及时受理检举、投诉和控告或者未及时处理的，以及有其他玩忽职守、滥用职权、徇私舞弊等行为之一的", "由有权机关责令改正、通报批评", .rectify⟩
theorem rule_4c18786bd49a_42 (e : Evidence) :
    inspectCase check_4c18786bd49a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c18786bd49a_42.situation = .yes ∧ e.responseScope check_4c18786bd49a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c18786bd49a_42.branch e = .yes ∧
    e.record check_4c18786bd49a_42.branch check_4c18786bd49a_42.response = .yes :=
  documented_iff check_4c18786bd49a_42 e
example : tests check_4c18786bd49a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
