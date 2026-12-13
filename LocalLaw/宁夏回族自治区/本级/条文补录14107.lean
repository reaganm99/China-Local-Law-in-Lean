import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第七条（节选）　单位和个人有保护水资源和节约用水的义务，
并列主体义务核对
-/
def check_0422c44dafe8_7 : Rule := ⟨"单位和个人有", .unit, .duty, "保护水资源和节约用水"⟩
theorem rule_0422c44dafe8_7 (e : Evidence) (p : Party) :
    review check_0422c44dafe8_7 e p = .excepted ↔ named check_0422c44dafe8_7 p ∧
      (e check_0422c44dafe8_7).scope = .yes ∧ (e check_0422c44dafe8_7).exception p = .yes :=
  exception_iff check_0422c44dafe8_7 e p
example : tests check_0422c44dafe8_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第六条（节选）　任何单位和个人都有依法保护岩画的义务，
并列主体义务核对
-/
def check_67b64eb1b442_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护岩画"⟩
theorem rule_67b64eb1b442_6 (e : Evidence) (p : Party) :
    review check_67b64eb1b442_6 e p = .excepted ↔ named check_67b64eb1b442_6 p ∧
      (e check_67b64eb1b442_6).scope = .yes ∧ (e check_67b64eb1b442_6).exception p = .yes :=
  exception_iff check_67b64eb1b442_6 e p
example : tests check_67b64eb1b442_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第六条（节选）　任何单位和个人都有保护邮政设施、维护邮政通信安全和畅通的义务，
并列主体义务核对
-/
def check_4014c059d9c5_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护邮政设施、维护邮政通信安全和畅通"⟩
theorem rule_4014c059d9c5_6 (e : Evidence) (p : Party) :
    review check_4014c059d9c5_6 e p = .excepted ↔ named check_4014c059d9c5_6 p ∧
      (e check_4014c059d9c5_6).scope = .yes ∧ (e check_4014c059d9c5_6).exception p = .yes :=
  exception_iff check_4014c059d9c5_6 e p
example : tests check_4014c059d9c5_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
