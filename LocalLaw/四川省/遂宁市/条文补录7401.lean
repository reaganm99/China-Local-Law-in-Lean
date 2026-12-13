import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十五条（节选）　市人民代表大会常务委员会法制工作机构按照常务委员会的要求，督促年度立法计划的落实。
明列依据与办理记录核对
-/
def check_2b25cd94db11_15 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促年度立法计划的落实"⟩
theorem rule_2b25cd94db11_15 (e : Evidence) :
    review check_2b25cd94db11_15 e = .matched ↔ confirmed check_2b25cd94db11_15 e :=
  matched_iff check_2b25cd94db11_15 e
example : tests check_2b25cd94db11_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第十三条（节选）　其他场所根据需要，合理设置生活垃圾收集容器。
实际情况和需要核对
-/
def check_b6a3b6533ec8_13 : Rule :=
  ⟨"其他场所", .record, .need, "根据需要", "合理设置生活垃圾收集容器"⟩
theorem rule_b6a3b6533ec8_13 (e : Evidence) :
    review check_b6a3b6533ec8_13 e = .matched ↔ confirmed check_b6a3b6533ec8_13 e :=
  matched_iff check_b6a3b6533ec8_13 e
example : tests check_b6a3b6533ec8_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
