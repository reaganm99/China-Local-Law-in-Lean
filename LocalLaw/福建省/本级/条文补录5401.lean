import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第七条（节选）　任何单位和个人都有保护农业生态环境的义务，
并列主体义务核对
-/
def check_c793095b1b84_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护农业生态环境"⟩
theorem rule_c793095b1b84_7 (e : Evidence) (p : Party) :
    review check_c793095b1b84_7 e p = .excepted ↔ named check_c793095b1b84_7 p ∧
      (e check_c793095b1b84_7).scope = .yes ∧ (e check_c793095b1b84_7).exception p = .yes :=
  exception_iff check_c793095b1b84_7 e p
example : tests check_c793095b1b84_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第七条（节选）　单位和个人有保护水资源和节约用水的义务，
并列主体义务核对
-/
def check_2cd644869775_7 : Rule := ⟨"单位和个人有", .unit, .duty, "保护水资源和节约用水"⟩
theorem rule_2cd644869775_7 (e : Evidence) (p : Party) :
    review check_2cd644869775_7 e p = .excepted ↔ named check_2cd644869775_7 p ∧
      (e check_2cd644869775_7).scope = .yes ∧ (e check_2cd644869775_7).exception p = .yes :=
  exception_iff check_2cd644869775_7 e p
example : tests check_2cd644869775_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第五条（节选）　任何单位和个人都有保护海洋环境的义务，
并列主体义务核对
-/
def check_827a225daf50_5 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护海洋环境"⟩
theorem rule_827a225daf50_5 (e : Evidence) (p : Party) :
    review check_827a225daf50_5 e p = .excepted ↔ named check_827a225daf50_5 p ∧
      (e check_827a225daf50_5).scope = .yes ∧ (e check_827a225daf50_5).exception p = .yes :=
  exception_iff check_827a225daf50_5 e p
example : tests check_827a225daf50_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
