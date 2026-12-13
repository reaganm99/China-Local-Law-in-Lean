import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十条（节选）　任何单位和个人都有保护古梨树的义务。
并列主体义务核对
-/
def check_452a65d7b3fd_10 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古梨树"⟩
theorem rule_452a65d7b3fd_10 (e : Evidence) (p : Party) :
    review check_452a65d7b3fd_10 e p = .excepted ↔ named check_452a65d7b3fd_10 p ∧
      (e check_452a65d7b3fd_10).scope = .yes ∧ (e check_452a65d7b3fd_10).exception p = .yes :=
  exception_iff check_452a65d7b3fd_10 e p
example : tests check_452a65d7b3fd_10 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十一条（节选）　任何单位和个人都有依法保护河道堤防安全和参加防汛抢险的义务，
并列主体义务核对
-/
def check_f772148ff8c2_11 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护河道堤防安全和参加防汛抢险"⟩
theorem rule_f772148ff8c2_11 (e : Evidence) (p : Party) :
    review check_f772148ff8c2_11 e p = .excepted ↔ named check_f772148ff8c2_11 p ∧
      (e check_f772148ff8c2_11).scope = .yes ∧ (e check_f772148ff8c2_11).exception p = .yes :=
  exception_iff check_f772148ff8c2_11 e p
example : tests check_f772148ff8c2_11 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
