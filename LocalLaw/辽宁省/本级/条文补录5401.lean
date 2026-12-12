import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十五条（节选）　任何单位和个人都有保护电信设施的义务，
并列主体义务核对
-/
def check_d7c453eee350_35 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护电信设施"⟩
theorem rule_d7c453eee350_35 (e : Evidence) (p : Party) :
    review check_d7c453eee350_35 e p = .excepted ↔ named check_d7c453eee350_35 p ∧
      (e check_d7c453eee350_35).scope = .yes ∧ (e check_d7c453eee350_35).exception p = .yes :=
  exception_iff check_d7c453eee350_35 e p
example : tests check_d7c453eee350_35 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四条（节选）　一切单位和个人均有权对违反计量法律、法规的行为进行社会监督。
并列主体权利核对
-/
def check_f7b27afeea21_4 : Rule := ⟨"一切单位和个人均有权", .unit, .right, "对违反计量法律、法规的行为进行社会监督"⟩
theorem rule_f7b27afeea21_4 (e : Evidence) (p : Party) :
    review check_f7b27afeea21_4 e p = .excepted ↔ named check_f7b27afeea21_4 p ∧
      (e check_f7b27afeea21_4).scope = .yes ∧ (e check_f7b27afeea21_4).exception p = .yes :=
  exception_iff check_f7b27afeea21_4 e p
example : tests check_f7b27afeea21_4 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
