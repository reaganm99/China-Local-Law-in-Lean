import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第十一条（节选）　矿山企业、新建矿山应当按照国家和自治区绿色矿山建设标准，在矿产资源开发过程中严格执行矿产资源开采、初步设计、矿区生态修复、环境保护、水土保持、植被恢复、安全生产等方案设计，
明列依据与办理记录核对
-/
def check_57ba10c74ad3_11 : Rule :=
  ⟨"矿山企业、新建矿山", .duty, .standard, "按照国家和自治区绿色矿山建设标准", "在矿产资源开发过程中严格执行矿产资源开采、初步设计、矿区生态修复、环境保护、水土保持、植被恢复、安全生产等方案设计"⟩
theorem rule_57ba10c74ad3_11 (e : Evidence) :
    review check_57ba10c74ad3_11 e = .matched ↔ confirmed check_57ba10c74ad3_11 e :=
  matched_iff check_57ba10c74ad3_11 e
example : tests check_57ba10c74ad3_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
