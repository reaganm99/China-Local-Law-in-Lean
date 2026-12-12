import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第七条（节选）　单位和个人有维护市容整洁和保持环境卫生的义务，
并列主体义务核对
-/
def check_0667f4dd3dec_7 : Rule := ⟨"单位和个人有", .unit, .duty, "维护市容整洁和保持环境卫生"⟩
theorem rule_0667f4dd3dec_7 (e : Evidence) (p : Party) :
    review check_0667f4dd3dec_7 e p = .excepted ↔ named check_0667f4dd3dec_7 p ∧
      (e check_0667f4dd3dec_7).scope = .yes ∧ (e check_0667f4dd3dec_7).exception p = .yes :=
  exception_iff check_0667f4dd3dec_7 e p
example : tests check_0667f4dd3dec_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十八条（节选）　单位和个人有义务配合网格员做好基础数据、动态信息采集等网格化管理服务工作。
并列主体义务核对
-/
def check_0b076f2f1946_18 : Rule := ⟨"单位和个人有义务", .unit, .duty, "配合网格员做好基础数据、动态信息采集等网格化管理服务工作"⟩
theorem rule_0b076f2f1946_18 (e : Evidence) (p : Party) :
    review check_0b076f2f1946_18 e p = .excepted ↔ named check_0b076f2f1946_18 p ∧
      (e check_0b076f2f1946_18).scope = .yes ∧ (e check_0b076f2f1946_18).exception p = .yes :=
  exception_iff check_0b076f2f1946_18 e p
example : tests check_0b076f2f1946_18 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
