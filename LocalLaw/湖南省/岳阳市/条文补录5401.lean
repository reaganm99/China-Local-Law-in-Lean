import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第七条（节选）　任何单位和个人都有保护历史文化名城的义务，
并列主体义务核对
-/
def check_6327cbbf263b_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护历史文化名城"⟩
theorem rule_6327cbbf263b_7 (e : Evidence) (p : Party) :
    review check_6327cbbf263b_7 e p = .excepted ↔ named check_6327cbbf263b_7 p ∧
      (e check_6327cbbf263b_7).scope = .yes ∧ (e check_6327cbbf263b_7).exception p = .yes :=
  exception_iff check_6327cbbf263b_7 e p
example : tests check_6327cbbf263b_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十一条（节选）　任何单位和个人不得擅自在道路和其他公共区域内设置固定或者可移动障碍物阻碍机动车停放和通行；
并列主体禁令核对
-/
def check_32942594e3c1_31 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "擅自在道路和其他公共区域内设置固定或者可移动障碍物阻碍机动车停放和通行"⟩
theorem rule_32942594e3c1_31 (e : Evidence) (p : Party) :
    review check_32942594e3c1_31 e p = .excepted ↔ named check_32942594e3c1_31 p ∧
      (e check_32942594e3c1_31).scope = .yes ∧ (e check_32942594e3c1_31).exception p = .yes :=
  exception_iff check_32942594e3c1_31 e p
example : tests check_32942594e3c1_31 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
