import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十三条（节选）　任何单位和个人都有维护市容和环境卫生的义务，
并列主体义务核对
-/
def check_efa1d446a626_13 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "维护市容和环境卫生"⟩
theorem rule_efa1d446a626_13 (e : Evidence) (p : Party) :
    review check_efa1d446a626_13 e p = .excepted ↔ named check_efa1d446a626_13 p ∧
      (e check_efa1d446a626_13).scope = .yes ∧ (e check_efa1d446a626_13).exception p = .yes :=
  exception_iff check_efa1d446a626_13 e p
example : tests check_efa1d446a626_13 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第八条（节选）　任何单位和个人都有保护莲花湖湿地的义务，
并列主体义务核对
-/
def check_720f7a871de1_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护莲花湖湿地"⟩
theorem rule_720f7a871de1_8 (e : Evidence) (p : Party) :
    review check_720f7a871de1_8 e p = .excepted ↔ named check_720f7a871de1_8 p ∧
      (e check_720f7a871de1_8).scope = .yes ∧ (e check_720f7a871de1_8).exception p = .yes :=
  exception_iff check_720f7a871de1_8 e p
example : tests check_720f7a871de1_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
