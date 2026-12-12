import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第七条（节选）　任何单位和个人都有遵守大气污染防治法律、法规的义务，
并列主体义务核对
-/
def check_0246cfbb068a_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "遵守大气污染防治法律、法规"⟩
theorem rule_0246cfbb068a_7 (e : Evidence) (p : Party) :
    review check_0246cfbb068a_7 e p = .excepted ↔ named check_0246cfbb068a_7 p ∧
      (e check_0246cfbb068a_7).scope = .yes ∧ (e check_0246cfbb068a_7).exception p = .yes :=
  exception_iff check_0246cfbb068a_7 e p
example : tests check_0246cfbb068a_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第九条（节选）　任何单位和个人都有保护饮用水水源地的义务，
并列主体义务核对
-/
def check_bf14dc861168_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护饮用水水源地"⟩
theorem rule_bf14dc861168_9 (e : Evidence) (p : Party) :
    review check_bf14dc861168_9 e p = .excepted ↔ named check_bf14dc861168_9 p ∧
      (e check_bf14dc861168_9).scope = .yes ∧ (e check_bf14dc861168_9).exception p = .yes :=
  exception_iff check_bf14dc861168_9 e p
example : tests check_bf14dc861168_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
