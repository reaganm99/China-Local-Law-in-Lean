import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第六条（节选）　其他有关部门依据各自职责，做好相关保护和监督管理工作。
明列依据与办理记录核对
-/
def check_9134ee6f3886_6 : Rule :=
  ⟨"其他有关部门", .record, .division, "依据各自职责", "做好相关保护和监督管理工作"⟩
theorem rule_9134ee6f3886_6 (e : Evidence) :
    review check_9134ee6f3886_6 e = .matched ↔ confirmed check_9134ee6f3886_6 e :=
  matched_iff check_9134ee6f3886_6 e
example : tests check_9134ee6f3886_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第十五条（节选）　不适宜放生的，按照相关程序进行无害化处理。
明列依据与办理记录核对
-/
def check_c07b507d3d43_15 : Rule :=
  ⟨"不适宜放生的，", .record, .process, "按照相关程序", "进行无害化处理"⟩
theorem rule_c07b507d3d43_15 (e : Evidence) :
    review check_c07b507d3d43_15 e = .matched ↔ confirmed check_c07b507d3d43_15 e :=
  matched_iff check_c07b507d3d43_15 e
example : tests check_c07b507d3d43_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
