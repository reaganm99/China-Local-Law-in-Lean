import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十一条（节选）　任何单位和个人都有保护风景区资源和环境的义务，
并列主体义务核对
-/
def check_3b54be59c4c1_11 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护风景区资源和环境"⟩
theorem rule_3b54be59c4c1_11 (e : Evidence) (p : Party) :
    review check_3b54be59c4c1_11 e p = .excepted ↔ named check_3b54be59c4c1_11 p ∧
      (e check_3b54be59c4c1_11).scope = .yes ∧ (e check_3b54be59c4c1_11).exception p = .yes :=
  exception_iff check_3b54be59c4c1_11 e p
example : tests check_3b54be59c4c1_11 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
