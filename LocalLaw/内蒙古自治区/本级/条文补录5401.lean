import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十二条（节选）　任何单位和个人不得在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_d4b55fb3a4a9_62 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_d4b55fb3a4a9_62 (e : Evidence) (p : Party) :
    review check_d4b55fb3a4a9_62 e p = .excepted ↔ named check_d4b55fb3a4a9_62 p ∧
      (e check_d4b55fb3a4a9_62).scope = .yes ∧ (e check_d4b55fb3a4a9_62).exception p = .yes :=
  exception_iff check_d4b55fb3a4a9_62 e p
example : tests check_d4b55fb3a4a9_62 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第九条（节选）　任何单位和个人都有保护胡杨林的义务，
并列主体义务核对
-/
def check_8a02c131fe2b_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护胡杨林"⟩
theorem rule_8a02c131fe2b_9 (e : Evidence) (p : Party) :
    review check_8a02c131fe2b_9 e p = .excepted ↔ named check_8a02c131fe2b_9 p ∧
      (e check_8a02c131fe2b_9).scope = .yes ∧ (e check_8a02c131fe2b_9).exception p = .yes :=
  exception_iff check_8a02c131fe2b_9 e p
example : tests check_8a02c131fe2b_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
