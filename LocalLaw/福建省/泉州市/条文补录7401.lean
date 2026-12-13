import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十六条（节选）　市、鲤城区人民政府应当根据中山路历史文化街区保护规划，在保持和延续相连街巷传统格局、街巷肌理、空间尺度的基础上，
明列依据与办理记录核对
-/
def check_b690f3e35f83_26 : Rule :=
  ⟨"市、鲤城区人民政府", .duty, .plan, "根据中山路历史文化街区保护规划", "在保持和延续相连街巷传统格局、街巷肌理、空间尺度的基础上"⟩
theorem rule_b690f3e35f83_26 (e : Evidence) :
    review check_b690f3e35f83_26 e = .matched ↔ confirmed check_b690f3e35f83_26 e :=
  matched_iff check_b690f3e35f83_26 e
example : tests check_b690f3e35f83_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第三条（节选）　配建停车场是指依据建筑物停车泊位配建标准建设的供机动车停放的场所。
明列依据与办理记录核对
-/
def check_e27151783690_3 : Rule :=
  ⟨"配建停车场是指", .record, .standard, "依据建筑物停车泊位配建标准", "建设的供机动车停放的场所"⟩
theorem rule_e27151783690_3 (e : Evidence) :
    review check_e27151783690_3 e = .matched ↔ confirmed check_e27151783690_3 e :=
  matched_iff check_e27151783690_3 e
example : tests check_e27151783690_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
