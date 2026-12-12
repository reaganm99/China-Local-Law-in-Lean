import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第八条（节选）　单位和个人有保护水资源、节约用水的义务。
并列主体义务核对
-/
def check_c2dd07cbd482_8 : Rule := ⟨"单位和个人有", .unit, .duty, "保护水资源、节约用水"⟩
theorem rule_c2dd07cbd482_8 (e : Evidence) (p : Party) :
    review check_c2dd07cbd482_8 e p = .excepted ↔ named check_c2dd07cbd482_8 p ∧
      (e check_c2dd07cbd482_8).scope = .yes ∧ (e check_c2dd07cbd482_8).exception p = .yes :=
  exception_iff check_c2dd07cbd482_8 e p
example : tests check_c2dd07cbd482_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第八条（节选）　任何单位和个人都应当依法履行道路交通安全义务；
并列主体义务核对
-/
def check_4e3e1f2a03cc_8 : Rule := ⟨"任何单位和个人都应当", .unit, .duty, "依法履行道路交通安全义务"⟩
theorem rule_4e3e1f2a03cc_8 (e : Evidence) (p : Party) :
    review check_4e3e1f2a03cc_8 e p = .excepted ↔ named check_4e3e1f2a03cc_8 p ∧
      (e check_4e3e1f2a03cc_8).scope = .yes ∧ (e check_4e3e1f2a03cc_8).exception p = .yes :=
  exception_iff check_4e3e1f2a03cc_8 e p
example : tests check_4e3e1f2a03cc_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第八条（节选）　任何单位和个人都有依法参加防震减灾活动的义务，
并列主体义务核对
-/
def check_6130f85cc416_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法参加防震减灾活动"⟩
theorem rule_6130f85cc416_8 (e : Evidence) (p : Party) :
    review check_6130f85cc416_8 e p = .excepted ↔ named check_6130f85cc416_8 p ∧
      (e check_6130f85cc416_8).scope = .yes ∧ (e check_6130f85cc416_8).exception p = .yes :=
  exception_iff check_6130f85cc416_8 e p
example : tests check_6130f85cc416_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
