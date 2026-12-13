import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第九条（节选）　任何单位和个人有保护地质环境、地质灾害防治工程设施设备的义务，
并列主体义务核对
-/
def check_370b732889c7_9 : Rule := ⟨"任何单位和个人有", .unit, .duty, "保护地质环境、地质灾害防治工程设施设备"⟩
theorem rule_370b732889c7_9 (e : Evidence) (p : Party) :
    review check_370b732889c7_9 e p = .excepted ↔ named check_370b732889c7_9 p ∧
      (e check_370b732889c7_9).scope = .yes ∧ (e check_370b732889c7_9).exception p = .yes :=
  exception_iff check_370b732889c7_9 e p
example : tests check_370b732889c7_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
