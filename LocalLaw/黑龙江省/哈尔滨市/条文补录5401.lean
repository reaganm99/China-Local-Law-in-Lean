import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第六条（节选）　任何单位和个人都有保护旧址的义务，
并列主体义务核对
-/
def check_5b477d01b66e_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护旧址"⟩
theorem rule_5b477d01b66e_6 (e : Evidence) (p : Party) :
    review check_5b477d01b66e_6 e p = .excepted ↔ named check_5b477d01b66e_6 p ∧
      (e check_5b477d01b66e_6).scope = .yes ∧ (e check_5b477d01b66e_6).exception p = .yes :=
  exception_iff check_5b477d01b66e_6 e p
example : tests check_5b477d01b66e_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十条（节选）　单位和个人都有保护历史文化名城的义务，
并列主体义务核对
-/
def check_826390397154_10 : Rule := ⟨"单位和个人都有", .unit, .duty, "保护历史文化名城"⟩
theorem rule_826390397154_10 (e : Evidence) (p : Party) :
    review check_826390397154_10 e p = .excepted ↔ named check_826390397154_10 p ∧
      (e check_826390397154_10).scope = .yes ∧ (e check_826390397154_10).exception p = .yes :=
  exception_iff check_826390397154_10 e p
example : tests check_826390397154_10 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第九条（节选）　单位和个人负有维护城乡容貌和环境卫生、爱护环境卫生设施的义务，
并列主体义务核对
-/
def check_3dc8d3147aba_9 : Rule := ⟨"单位和个人负有", .unit, .duty, "维护城乡容貌和环境卫生、爱护环境卫生设施"⟩
theorem rule_3dc8d3147aba_9 (e : Evidence) (p : Party) :
    review check_3dc8d3147aba_9 e p = .excepted ↔ named check_3dc8d3147aba_9 p ∧
      (e check_3dc8d3147aba_9).scope = .yes ∧ (e check_3dc8d3147aba_9).exception p = .yes :=
  exception_iff check_3dc8d3147aba_9 e p
example : tests check_3dc8d3147aba_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第八条（节选）　单位和个人有保护城市绿化的义务，
并列主体义务核对
-/
def check_89070957948b_8 : Rule := ⟨"单位和个人有", .unit, .duty, "保护城市绿化"⟩
theorem rule_89070957948b_8 (e : Evidence) (p : Party) :
    review check_89070957948b_8 e p = .excepted ↔ named check_89070957948b_8 p ∧
      (e check_89070957948b_8).scope = .yes ∧ (e check_89070957948b_8).exception p = .yes :=
  exception_iff check_89070957948b_8 e p
example : tests check_89070957948b_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第六条（节选）　任何单位和个人都有保护水源的义务，
并列主体义务核对
-/
def check_11efe21df3fe_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护水源"⟩
theorem rule_11efe21df3fe_6 (e : Evidence) (p : Party) :
    review check_11efe21df3fe_6 e p = .excepted ↔ named check_11efe21df3fe_6 p ∧
      (e check_11efe21df3fe_6).scope = .yes ∧ (e check_11efe21df3fe_6).exception p = .yes :=
  exception_iff check_11efe21df3fe_6 e p
example : tests check_11efe21df3fe_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
