import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第六条（节选）　任何单位和个人都有保护古树、名木和古树后续资源的义务；
并列主体义务核对
-/
def check_c600f3dcce7b_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树、名木和古树后续资源"⟩
theorem rule_c600f3dcce7b_6 (e : Evidence) (p : Party) :
    review check_c600f3dcce7b_6 e p = .excepted ↔ named check_c600f3dcce7b_6 p ∧
      (e check_c600f3dcce7b_6).scope = .yes ∧ (e check_c600f3dcce7b_6).exception p = .yes :=
  exception_iff check_c600f3dcce7b_6 e p
example : tests check_c600f3dcce7b_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第三条（节选）　任何单位和个人都有节约用水的义务。
并列主体义务核对
-/
def check_6282b8a740fe_3 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "节约用水"⟩
theorem rule_6282b8a740fe_3 (e : Evidence) (p : Party) :
    review check_6282b8a740fe_3 e p = .excepted ↔ named check_6282b8a740fe_3 p ∧
      (e check_6282b8a740fe_3).scope = .yes ∧ (e check_6282b8a740fe_3).exception p = .yes :=
  exception_iff check_6282b8a740fe_3 e p
example : tests check_6282b8a740fe_3 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
