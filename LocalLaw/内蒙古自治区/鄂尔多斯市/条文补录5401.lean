import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第七条（节选）　任何组织和个人都有保护城市园林绿地以及园林绿化设施的义务，
并列主体义务核对
-/
def check_0e45be31b32d_7 : Rule := ⟨"任何组织和个人都有", .organization, .duty, "保护城市园林绿地以及园林绿化设施"⟩
theorem rule_0e45be31b32d_7 (e : Evidence) (p : Party) :
    review check_0e45be31b32d_7 e p = .excepted ↔ named check_0e45be31b32d_7 p ∧
      (e check_0e45be31b32d_7).scope = .yes ∧ (e check_0e45be31b32d_7).exception p = .yes :=
  exception_iff check_0e45be31b32d_7 e p
example : tests check_0e45be31b32d_7 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
