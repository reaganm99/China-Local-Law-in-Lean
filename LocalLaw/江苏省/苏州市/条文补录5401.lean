import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第六条（节选）　任何单位和个人都有保护古树名木及其附属设施的义务，
并列主体义务核对
-/
def check_1df5fb211bee_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树名木及其附属设施"⟩
theorem rule_1df5fb211bee_6 (e : Evidence) (p : Party) :
    review check_1df5fb211bee_6 e p = .excepted ↔ named check_1df5fb211bee_6 p ∧
      (e check_1df5fb211bee_6).scope = .yes ∧ (e check_1df5fb211bee_6).exception p = .yes :=
  exception_iff check_1df5fb211bee_6 e p
example : tests check_1df5fb211bee_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第五条（节选）　任何单位和个人都有保护档案的义务。
并列主体义务核对
-/
def check_3bcc3d766935_5 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护档案"⟩
theorem rule_3bcc3d766935_5 (e : Evidence) (p : Party) :
    review check_3bcc3d766935_5 e p = .excepted ↔ named check_3bcc3d766935_5 p ∧
      (e check_3bcc3d766935_5).scope = .yes ∧ (e check_3bcc3d766935_5).exception p = .yes :=
  exception_iff check_3bcc3d766935_5 e p
example : tests check_3bcc3d766935_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第九条（节选）　任何单位和个人都有保护湿地的义务，
并列主体义务核对
-/
def check_e1a12cb1528a_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地"⟩
theorem rule_e1a12cb1528a_9 (e : Evidence) (p : Party) :
    review check_e1a12cb1528a_9 e p = .excepted ↔ named check_e1a12cb1528a_9 p ∧
      (e check_e1a12cb1528a_9).scope = .yes ∧ (e check_e1a12cb1528a_9).exception p = .yes :=
  exception_iff check_e1a12cb1528a_9 e p
example : tests check_e1a12cb1528a_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第八条（节选）　任何单位和个人都有保护阳澄湖生态环境的义务。
并列主体义务核对
-/
def check_82c769c05924_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护阳澄湖生态环境"⟩
theorem rule_82c769c05924_8 (e : Evidence) (p : Party) :
    review check_82c769c05924_8 e p = .excepted ↔ named check_82c769c05924_8 p ∧
      (e check_82c769c05924_8).scope = .yes ∧ (e check_82c769c05924_8).exception p = .yes :=
  exception_iff check_82c769c05924_8 e p
example : tests check_82c769c05924_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
