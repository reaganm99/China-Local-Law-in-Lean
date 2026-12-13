import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二十三条（节选）　任何单位和个人都有权依法制止和举报损害岩溶泉域水资源保护的行为和破坏岩溶泉域水资源监测、保护标志、提示标识等设施的行为。
并列主体权利核对
-/
def check_d0f08edf5771_23 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "依法制止和举报损害岩溶泉域水资源保护的行为和破坏岩溶泉域水资源监测、保护标志、提示标识等设施的行为"⟩
theorem rule_d0f08edf5771_23 (e : Evidence) (p : Party) :
    review check_d0f08edf5771_23 e p = .excepted ↔ named check_d0f08edf5771_23 p ∧
      (e check_d0f08edf5771_23).scope = .yes ∧ (e check_d0f08edf5771_23).exception p = .yes :=
  exception_iff check_d0f08edf5771_23 e p
example : tests check_d0f08edf5771_23 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
