import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第七条（节选）　任何单位和个人都有权对挪用住房公积金的行为进行揭发、检举、控告。
并列主体权利核对
-/
def check_6ea5e7686920_7 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对挪用住房公积金的行为进行揭发、检举、控告"⟩
theorem rule_6ea5e7686920_7 (e : Evidence) (p : Party) :
    review check_6ea5e7686920_7 e p = .excepted ↔ named check_6ea5e7686920_7 p ∧
      (e check_6ea5e7686920_7).scope = .yes ∧ (e check_6ea5e7686920_7).exception p = .yes :=
  exception_iff check_6ea5e7686920_7 e p
example : tests check_6ea5e7686920_7 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第八条（节选）　任何单位和个人都有保护市容和环境卫生的义务，
并列主体义务核对
-/
def check_2f130a0cf90e_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护市容和环境卫生"⟩
theorem rule_2f130a0cf90e_8 (e : Evidence) (p : Party) :
    review check_2f130a0cf90e_8 e p = .excepted ↔ named check_2f130a0cf90e_8 p ∧
      (e check_2f130a0cf90e_8).scope = .yes ∧ (e check_2f130a0cf90e_8).exception p = .yes :=
  exception_iff check_2f130a0cf90e_8 e p
example : tests check_2f130a0cf90e_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
