import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十条（节选）　任何单位和个人都有保护农村饮用水供水水源、供水工程的义务；
并列主体义务核对
-/
def check_8a8a1fd97796_10 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护农村饮用水供水水源、供水工程"⟩
theorem rule_8a8a1fd97796_10 (e : Evidence) (p : Party) :
    review check_8a8a1fd97796_10 e p = .excepted ↔ named check_8a8a1fd97796_10 p ∧
      (e check_8a8a1fd97796_10).scope = .yes ∧ (e check_8a8a1fd97796_10).exception p = .yes :=
  exception_iff check_8a8a1fd97796_10 e p
example : tests check_8a8a1fd97796_10 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十三条（节选）　任何单位或个人不准招收录用应受义务教育的学龄儿童、少年做工、经商或从事其他工作。
并列主体禁令核对
-/
def check_8ea3a0226edc_13 : Rule := ⟨"任何单位或个人不准", .unit, .ban, "招收录用应受义务教育的学龄儿童、少年做工、经商或从事其他工作"⟩
theorem rule_8ea3a0226edc_13 (e : Evidence) (p : Party) :
    review check_8ea3a0226edc_13 e p = .excepted ↔ named check_8ea3a0226edc_13 p ∧
      (e check_8ea3a0226edc_13).scope = .yes ∧ (e check_8ea3a0226edc_13).exception p = .yes :=
  exception_iff check_8ea3a0226edc_13 e p
example : tests check_8ea3a0226edc_13 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第八条（节选）　任何单位和个人都有依法保护水资源、水工程和节约用水的义务，
并列主体义务核对
-/
def check_0c3c655e3f95_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护水资源、水工程和节约用水"⟩
theorem rule_0c3c655e3f95_8 (e : Evidence) (p : Party) :
    review check_0c3c655e3f95_8 e p = .excepted ↔ named check_0c3c655e3f95_8 p ∧
      (e check_0c3c655e3f95_8).scope = .yes ∧ (e check_0c3c655e3f95_8).exception p = .yes :=
  exception_iff check_0c3c655e3f95_8 e p
example : tests check_0c3c655e3f95_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十九条（节选）　任何单位和个人都有参加防汛抗洪的义务。
并列主体义务核对
-/
def check_1f2c3ed51a00_39 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "参加防汛抗洪"⟩
theorem rule_1f2c3ed51a00_39 (e : Evidence) (p : Party) :
    review check_1f2c3ed51a00_39 e p = .excepted ↔ named check_1f2c3ed51a00_39 p ∧
      (e check_1f2c3ed51a00_39).scope = .yes ∧ (e check_1f2c3ed51a00_39).exception p = .yes :=
  exception_iff check_1f2c3ed51a00_39 e p
example : tests check_1f2c3ed51a00_39 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十二条（节选）　任何单位和个人不得擅自变更经批准的电网发展规划；
并列主体禁令核对
-/
def check_24a561237054_12 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "擅自变更经批准的电网发展规划"⟩
theorem rule_24a561237054_12 (e : Evidence) (p : Party) :
    review check_24a561237054_12 e p = .excepted ↔ named check_24a561237054_12 p ∧
      (e check_24a561237054_12).scope = .yes ∧ (e check_24a561237054_12).exception p = .yes :=
  exception_iff check_24a561237054_12 e p
example : tests check_24a561237054_12 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
