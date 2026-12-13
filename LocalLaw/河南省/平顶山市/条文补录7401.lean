import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十条（节选）　市、县（市）、石龙区交通运输主管部门应当依据城市公共交通专项规划，会同有关部门编制、修改城市公共汽车客运线网规划。
明列依据与办理记录核对
-/
def check_010104d99d63_10 : Rule :=
  ⟨"市、县（市）、石龙区交通运输主管部门", .duty, .plan, "依据城市公共交通专项规划", "会同有关部门编制、修改城市公共汽车客运线网规划"⟩
theorem rule_010104d99d63_10 (e : Evidence) :
    review check_010104d99d63_10 e = .matched ↔ confirmed check_010104d99d63_10 e :=
  matched_iff check_010104d99d63_10 e
example : tests check_010104d99d63_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三十七条（节选）　城市绿化行政主管部门根据城市发展需要，建立城市绿化管理信息系统和信用管理工作机制，
实际情况和需要核对
-/
def check_64d87ce544c6_37 : Rule :=
  ⟨"城市绿化行政主管部门", .record, .need, "根据城市发展需要", "建立城市绿化管理信息系统和信用管理工作机制"⟩
theorem rule_64d87ce544c6_37 (e : Evidence) :
    review check_64d87ce544c6_37 e = .matched ↔ confirmed check_64d87ce544c6_37 e :=
  matched_iff check_64d87ce544c6_37 e
example : tests check_64d87ce544c6_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
