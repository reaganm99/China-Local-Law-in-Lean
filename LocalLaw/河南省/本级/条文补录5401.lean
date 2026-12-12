import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第九条（节选）　单位和个人都有依法保护黄河河道安全和参加防汛抢险的义务，
并列主体义务核对
-/
def check_af5bc69ebd3e_9 : Rule := ⟨"单位和个人都有", .unit, .duty, "依法保护黄河河道安全和参加防汛抢险"⟩
theorem rule_af5bc69ebd3e_9 (e : Evidence) (p : Party) :
    review check_af5bc69ebd3e_9 e p = .excepted ↔ named check_af5bc69ebd3e_9 p ∧
      (e check_af5bc69ebd3e_9).scope = .yes ∧ (e check_af5bc69ebd3e_9).exception p = .yes :=
  exception_iff check_af5bc69ebd3e_9 e p
example : tests check_af5bc69ebd3e_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
