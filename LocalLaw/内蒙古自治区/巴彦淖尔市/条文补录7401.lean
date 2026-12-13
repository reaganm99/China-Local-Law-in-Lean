import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第六条（节选）　灌区管理单位按照职责权限承担灌区管理范围内的工程管护、灌排管理、测流量水、水费计收和供水收费公开等工作，
明列依据与办理记录核对
-/
def check_9230279037de_6 : Rule :=
  ⟨"灌区管理单位", .record, .division, "按照职责权限", "承担灌区管理范围内的工程管护、灌排管理、测流量水、水费计收和供水收费公开等工作"⟩
theorem rule_9230279037de_6 (e : Evidence) :
    review check_9230279037de_6 e = .matched ↔ confirmed check_9230279037de_6 e :=
  matched_iff check_9230279037de_6 e
example : tests check_9230279037de_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
