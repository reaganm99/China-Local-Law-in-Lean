import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第九条（节选）　任何单位和个人都可以向市人民代表大会及其常务委员会书面提出制定、修改或者废止地方性法规的建议。
并列主体许可核对
-/
def check_44fe35306cd6_9 : Rule := ⟨"任何单位和个人都可以", .unit, .permission, "向市人民代表大会及其常务委员会书面提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_44fe35306cd6_9 (e : Evidence) (p : Party) :
    review check_44fe35306cd6_9 e p = .excepted ↔ named check_44fe35306cd6_9 p ∧
      (e check_44fe35306cd6_9).scope = .yes ∧ (e check_44fe35306cd6_9).exception p = .yes :=
  exception_iff check_44fe35306cd6_9 e p
example : tests check_44fe35306cd6_9 =
    [.permission, .permission, .differentParty, .permission, .permission, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十一条（节选）　单位和个人应当按照规定的时间、地点和方式倾倒生活垃圾。
并列主体义务核对
-/
def check_bd5b83cfad63_41 : Rule := ⟨"单位和个人应当", .unit, .duty, "按照规定的时间、地点和方式倾倒生活垃圾"⟩
theorem rule_bd5b83cfad63_41 (e : Evidence) (p : Party) :
    review check_bd5b83cfad63_41 e p = .excepted ↔ named check_bd5b83cfad63_41 p ∧
      (e check_bd5b83cfad63_41).scope = .yes ∧ (e check_bd5b83cfad63_41).exception p = .yes :=
  exception_iff check_bd5b83cfad63_41 e p
example : tests check_bd5b83cfad63_41 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第七条（节选）　任何单位和个人都有保护自然保护区及其自然环境和自然资源的义务，
并列主体义务核对
-/
def check_debea8418514_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护自然保护区及其自然环境和自然资源"⟩
theorem rule_debea8418514_7 (e : Evidence) (p : Party) :
    review check_debea8418514_7 e p = .excepted ↔ named check_debea8418514_7 p ∧
      (e check_debea8418514_7).scope = .yes ∧ (e check_debea8418514_7).exception p = .yes :=
  exception_iff check_debea8418514_7 e p
example : tests check_debea8418514_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第八条（节选）　任何单位和个人都有保护水资源和节约用水的义务。
并列主体义务核对
-/
def check_d3f1b09438f5_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护水资源和节约用水"⟩
theorem rule_d3f1b09438f5_8 (e : Evidence) (p : Party) :
    review check_d3f1b09438f5_8 e p = .excepted ↔ named check_d3f1b09438f5_8 p ∧
      (e check_d3f1b09438f5_8).scope = .yes ∧ (e check_d3f1b09438f5_8).exception p = .yes :=
  exception_iff check_d3f1b09438f5_8 e p
example : tests check_d3f1b09438f5_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
