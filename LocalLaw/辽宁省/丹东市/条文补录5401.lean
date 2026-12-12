import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十六条（节选）　任何单位和个人都有权向城乡规划主管部门举报或者控告违反城乡规划的行为。
并列主体权利核对
-/
def check_afed4ad3c930_46 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "向城乡规划主管部门举报或者控告违反城乡规划的行为"⟩
theorem rule_afed4ad3c930_46 (e : Evidence) (p : Party) :
    review check_afed4ad3c930_46 e p = .excepted ↔ named check_afed4ad3c930_46 p ∧
      (e check_afed4ad3c930_46).scope = .yes ∧ (e check_afed4ad3c930_46).exception p = .yes :=
  exception_iff check_afed4ad3c930_46 e p
example : tests check_afed4ad3c930_46 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第七条（节选）　任何单位和个人都有保护自然保护区自然环境、自然资源的义务，
并列主体义务核对
-/
def check_402e035083e1_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护自然保护区自然环境、自然资源"⟩
theorem rule_402e035083e1_7 (e : Evidence) (p : Party) :
    review check_402e035083e1_7 e p = .excepted ↔ named check_402e035083e1_7 p ∧
      (e check_402e035083e1_7).scope = .yes ∧ (e check_402e035083e1_7).exception p = .yes :=
  exception_iff check_402e035083e1_7 e p
example : tests check_402e035083e1_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
