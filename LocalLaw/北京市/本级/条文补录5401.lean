import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第八条（节选）　任何单位和个人都有保护北京历史文化名城的义务，
并列主体义务核对
-/
def check_dfbd274d6aa0_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护北京历史文化名城"⟩
theorem rule_dfbd274d6aa0_8 (e : Evidence) (p : Party) :
    review check_dfbd274d6aa0_8 e p = .excepted ↔ named check_dfbd274d6aa0_8 p ∧
      (e check_dfbd274d6aa0_8).scope = .yes ∧ (e check_dfbd274d6aa0_8).exception p = .yes :=
  exception_iff check_dfbd274d6aa0_8 e p
example : tests check_dfbd274d6aa0_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第六条（节选）　任何单位和个人都有保护古树名木及其附属设施的义务。
并列主体义务核对
-/
def check_f821c3e47422_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树名木及其附属设施"⟩
theorem rule_f821c3e47422_6 (e : Evidence) (p : Party) :
    review check_f821c3e47422_6 e p = .excepted ↔ named check_f821c3e47422_6 p ∧
      (e check_f821c3e47422_6).scope = .yes ∧ (e check_f821c3e47422_6).exception p = .yes :=
  exception_iff check_f821c3e47422_6 e p
example : tests check_f821c3e47422_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第四条（节选）　一切单位和个人都有保护基本农田的义务；
并列主体义务核对
-/
def check_afff081e271e_4 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护基本农田"⟩
theorem rule_afff081e271e_4 (e : Evidence) (p : Party) :
    review check_afff081e271e_4 e p = .excepted ↔ named check_afff081e271e_4 p ∧
      (e check_afff081e271e_4).scope = .yes ∧ (e check_afff081e271e_4).exception p = .yes :=
  exception_iff check_afff081e271e_4 e p
example : tests check_afff081e271e_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第二十一条（节选）　单位和个人应当做好市容环境卫生责任区内的市容环境卫生工作。
并列主体义务核对
-/
def check_eece1816ecf7_21 : Rule := ⟨"单位和个人应当", .unit, .duty, "做好市容环境卫生责任区内的市容环境卫生工作"⟩
theorem rule_eece1816ecf7_21 (e : Evidence) (p : Party) :
    review check_eece1816ecf7_21 e p = .excepted ↔ named check_eece1816ecf7_21 p ∧
      (e check_eece1816ecf7_21).scope = .yes ∧ (e check_eece1816ecf7_21).exception p = .yes :=
  exception_iff check_eece1816ecf7_21 e p
example : tests check_eece1816ecf7_21 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第七条（节选）　任何单位和个人都有保护长城的义务。
并列主体义务核对
-/
def check_d89de885c8e2_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护长城"⟩
theorem rule_d89de885c8e2_7 (e : Evidence) (p : Party) :
    review check_d89de885c8e2_7 e p = .excepted ↔ named check_d89de885c8e2_7 p ∧
      (e check_d89de885c8e2_7).scope = .yes ∧ (e check_d89de885c8e2_7).exception p = .yes :=
  exception_iff check_d89de885c8e2_7 e p
example : tests check_d89de885c8e2_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
