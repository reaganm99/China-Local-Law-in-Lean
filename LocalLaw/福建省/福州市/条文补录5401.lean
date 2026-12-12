import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第七条（节选）　任何单位和个人都有依法使用城市排水设施的权利和保护城市排水设施的义务。
并列主体义务核对
-/
def check_148c18c0bd02_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法使用城市排水设施的权利和保护城市排水设施"⟩
theorem rule_148c18c0bd02_7 (e : Evidence) (p : Party) :
    review check_148c18c0bd02_7 e p = .excepted ↔ named check_148c18c0bd02_7 p ∧
      (e check_148c18c0bd02_7).scope = .yes ∧ (e check_148c18c0bd02_7).exception p = .yes :=
  exception_iff check_148c18c0bd02_7 e p
example : tests check_148c18c0bd02_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
