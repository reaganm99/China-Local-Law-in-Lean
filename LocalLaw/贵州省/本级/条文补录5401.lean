import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第八条（节选）　单位和个人应当支持、参与文明行为促进工作；
并列主体义务核对
-/
def check_0b7bbd2bd614_8 : Rule := ⟨"单位和个人应当", .unit, .duty, "支持、参与文明行为促进工作"⟩
theorem rule_0b7bbd2bd614_8 (e : Evidence) (p : Party) :
    review check_0b7bbd2bd614_8 e p = .excepted ↔ named check_0b7bbd2bd614_8 p ∧
      (e check_0b7bbd2bd614_8).scope = .yes ∧ (e check_0b7bbd2bd614_8).exception p = .yes :=
  exception_iff check_0b7bbd2bd614_8 e p
example : tests check_0b7bbd2bd614_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十条（节选）　任何组织和个人都有依法保护红色资源的义务，
并列主体义务核对
-/
def check_de3c6091d0b1_10 : Rule := ⟨"任何组织和个人都有", .organization, .duty, "依法保护红色资源"⟩
theorem rule_de3c6091d0b1_10 (e : Evidence) (p : Party) :
    review check_de3c6091d0b1_10 e p = .excepted ↔ named check_de3c6091d0b1_10 p ∧
      (e check_de3c6091d0b1_10).scope = .yes ∧ (e check_de3c6091d0b1_10).exception p = .yes :=
  exception_iff check_de3c6091d0b1_10 e p
example : tests check_de3c6091d0b1_10 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三条（节选）　任何组织和个人有保护野生动物及其栖息地的义务。
并列主体义务核对
-/
def check_e5c89c2fbe26_3 : Rule := ⟨"任何组织和个人有", .organization, .duty, "保护野生动物及其栖息地"⟩
theorem rule_e5c89c2fbe26_3 (e : Evidence) (p : Party) :
    review check_e5c89c2fbe26_3 e p = .excepted ↔ named check_e5c89c2fbe26_3 p ∧
      (e check_e5c89c2fbe26_3).scope = .yes ∧ (e check_e5c89c2fbe26_3).exception p = .yes :=
  exception_iff check_e5c89c2fbe26_3 e p
example : tests check_e5c89c2fbe26_3 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
