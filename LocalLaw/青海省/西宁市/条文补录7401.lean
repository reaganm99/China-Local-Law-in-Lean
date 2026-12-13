import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十四条（节选）　对单位和个人从事技术转让、技术开发业务和与之相关的技术咨询、技术服务业务取得的收入，按照国家有关税收规定，享受税收优惠政策。
明列依据与办理记录核对
-/
def check_c66e1fa99fdb_24 : Rule :=
  ⟨"对单位和个人从事技术转让、技术开发业务和与之相关的技术咨询、技术服务业务取得的收入，", .record, .rule, "按照国家有关税收规定", "享受税收优惠政策"⟩
theorem rule_c66e1fa99fdb_24 (e : Evidence) :
    review check_c66e1fa99fdb_24 e = .matched ↔ confirmed check_c66e1fa99fdb_24 e :=
  matched_iff check_c66e1fa99fdb_24 e
example : tests check_c66e1fa99fdb_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十八条（节选）　生活垃圾处理单位应当按照分类标准接收生活垃圾，
明列依据与办理记录核对
-/
def check_31c67b253720_38 : Rule :=
  ⟨"生活垃圾处理单位", .duty, .standard, "按照分类标准", "接收生活垃圾"⟩
theorem rule_31c67b253720_38 (e : Evidence) :
    review check_31c67b253720_38 e = .matched ↔ confirmed check_31c67b253720_38 e :=
  matched_iff check_31c67b253720_38 e
example : tests check_31c67b253720_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
