import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第六条（节选）　任何单位和个人都有依法利用水资源的权利和节约、保护水资源的义务。
并列主体义务核对
-/
def check_05eb593f5e0d_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法利用水资源的权利和节约、保护水资源"⟩
theorem rule_05eb593f5e0d_6 (e : Evidence) (p : Party) :
    review check_05eb593f5e0d_6 e p = .excepted ↔ named check_05eb593f5e0d_6 p ∧
      (e check_05eb593f5e0d_6).scope = .yes ∧ (e check_05eb593f5e0d_6).exception p = .yes :=
  exception_iff check_05eb593f5e0d_6 e p
example : tests check_05eb593f5e0d_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
