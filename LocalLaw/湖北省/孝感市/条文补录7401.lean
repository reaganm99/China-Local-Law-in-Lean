import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第七条（节选）　市、县（市）城乡规划主管部门负责本行政区域内的城乡规划管理工作，其他有关部门按照各自职责做好城乡规划管理的相关工作。
明列依据与办理记录核对
-/
def check_1e8de67a4b4a_7 : Rule :=
  ⟨"市、县（市）城乡规划主管部门负责本行政区域内的城乡规划管理工作，其他有关部门", .record, .division, "按照各自职责", "做好城乡规划管理的相关工作"⟩
theorem rule_1e8de67a4b4a_7 (e : Evidence) :
    review check_1e8de67a4b4a_7 e = .matched ↔ confirmed check_1e8de67a4b4a_7 e :=
  matched_iff check_1e8de67a4b4a_7 e
example : tests check_1e8de67a4b4a_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第十三条（节选）　对市中心城区范围内的府澴河、澴河、老澴河和王母湖、野潴湖等河湖、湿地，按照海绵城市建设要求实施生态保护和修复。
明列依据与办理记录核对
-/
def check_f565945dc484_13 : Rule :=
  ⟨"对市中心城区范围内的府澴河、澴河、老澴河和王母湖、野潴湖等河湖、湿地，", .record, .requirement, "按照海绵城市建设要求", "实施生态保护和修复"⟩
theorem rule_f565945dc484_13 (e : Evidence) :
    review check_f565945dc484_13 e = .matched ↔ confirmed check_f565945dc484_13 e :=
  matched_iff check_f565945dc484_13 e
example : tests check_f565945dc484_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
