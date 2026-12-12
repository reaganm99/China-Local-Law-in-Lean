import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十四条（节选）　任何单位和个人有义务配合历史文化名城、名镇、名村保护对象的普查、申报、确定以及预保护等工作。
并列主体义务核对
-/
def check_3fcc33cad437_24 : Rule := ⟨"任何单位和个人有义务", .unit, .duty, "配合历史文化名城、名镇、名村保护对象的普查、申报、确定以及预保护等工作"⟩
theorem rule_3fcc33cad437_24 (e : Evidence) (p : Party) :
    review check_3fcc33cad437_24 e p = .excepted ↔ named check_3fcc33cad437_24 p ∧
      (e check_3fcc33cad437_24).scope = .yes ∧ (e check_3fcc33cad437_24).exception p = .yes :=
  exception_iff check_3fcc33cad437_24 e p
example : tests check_3fcc33cad437_24 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
