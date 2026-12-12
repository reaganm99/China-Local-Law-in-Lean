import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第九条（节选）　任何单位和个人都有保护湿地的义务，
并列主体义务核对
-/
def check_bef07a7c59a9_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地"⟩
theorem rule_bef07a7c59a9_9 (e : Evidence) (p : Party) :
    review check_bef07a7c59a9_9 e p = .excepted ↔ named check_bef07a7c59a9_9 p ∧
      (e check_bef07a7c59a9_9).scope = .yes ∧ (e check_bef07a7c59a9_9).exception p = .yes :=
  exception_iff check_bef07a7c59a9_9 e p
example : tests check_bef07a7c59a9_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第六条（节选）　任何单位和个人有保护陆生野生动物及其栖息地的义务。
并列主体义务核对
-/
def check_70c04c95a4c5_6 : Rule := ⟨"任何单位和个人有", .unit, .duty, "保护陆生野生动物及其栖息地"⟩
theorem rule_70c04c95a4c5_6 (e : Evidence) (p : Party) :
    review check_70c04c95a4c5_6 e p = .excepted ↔ named check_70c04c95a4c5_6 p ∧
      (e check_70c04c95a4c5_6).scope = .yes ∧ (e check_70c04c95a4c5_6).exception p = .yes :=
  exception_iff check_70c04c95a4c5_6 e p
example : tests check_70c04c95a4c5_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
