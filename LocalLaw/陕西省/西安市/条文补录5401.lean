import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第九条（节选）　一切单位和个人都有保护西安历史文化名城的义务，
并列主体义务核对
-/
def check_d27836e9ba4b_9 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护西安历史文化名城"⟩
theorem rule_d27836e9ba4b_9 (e : Evidence) (p : Party) :
    review check_d27836e9ba4b_9 e p = .excepted ↔ named check_d27836e9ba4b_9 p ∧
      (e check_d27836e9ba4b_9).scope = .yes ∧ (e check_d27836e9ba4b_9).exception p = .yes :=
  exception_iff check_d27836e9ba4b_9 e p
example : tests check_d27836e9ba4b_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第六条（节选）　任何单位和个人都有权对挪用住房公积金的行为进行揭发、检举和控告。
并列主体权利核对
-/
def check_aa3fb0c3dd9d_6 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对挪用住房公积金的行为进行揭发、检举和控告"⟩
theorem rule_aa3fb0c3dd9d_6 (e : Evidence) (p : Party) :
    review check_aa3fb0c3dd9d_6 e p = .excepted ↔ named check_aa3fb0c3dd9d_6 p ∧
      (e check_aa3fb0c3dd9d_6).scope = .yes ∧ (e check_aa3fb0c3dd9d_6).exception p = .yes :=
  exception_iff check_aa3fb0c3dd9d_6 e p
example : tests check_aa3fb0c3dd9d_6 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第五条（节选）　一切单位和个人都有保护遗址的义务，
并列主体义务核对
-/
def check_ae25c5f531da_5 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护遗址"⟩
theorem rule_ae25c5f531da_5 (e : Evidence) (p : Party) :
    review check_ae25c5f531da_5 e p = .excepted ↔ named check_ae25c5f531da_5 p ∧
      (e check_ae25c5f531da_5).scope = .yes ∧ (e check_ae25c5f531da_5).exception p = .yes :=
  exception_iff check_ae25c5f531da_5 e p
example : tests check_ae25c5f531da_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第五条（节选）　一切单位和个人都有保护城市饮用水源的义务，
并列主体义务核对
-/
def check_db0e6432d667_5 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护城市饮用水源"⟩
theorem rule_db0e6432d667_5 (e : Evidence) (p : Party) :
    review check_db0e6432d667_5 e p = .excepted ↔ named check_db0e6432d667_5 p ∧
      (e check_db0e6432d667_5).scope = .yes ∧ (e check_db0e6432d667_5).exception p = .yes :=
  exception_iff check_db0e6432d667_5 e p
example : tests check_db0e6432d667_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十一条（节选）　任何单位和个人都有保护水环境的义务，
并列主体义务核对
-/
def check_13c7196527c7_11 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护水环境"⟩
theorem rule_13c7196527c7_11 (e : Evidence) (p : Party) :
    review check_13c7196527c7_11 e p = .excepted ↔ named check_13c7196527c7_11 p ∧
      (e check_13c7196527c7_11).scope = .yes ∧ (e check_13c7196527c7_11).exception p = .yes :=
  exception_iff check_13c7196527c7_11 e p
example : tests check_13c7196527c7_11 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第五条（节选）　任何单位和个人都有权揭发、检举统计中的违法行为。
并列主体权利核对
-/
def check_96b0e35bfeda_5 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "揭发、检举统计中的违法行为"⟩
theorem rule_96b0e35bfeda_5 (e : Evidence) (p : Party) :
    review check_96b0e35bfeda_5 e p = .excepted ↔ named check_96b0e35bfeda_5 p ∧
      (e check_96b0e35bfeda_5).scope = .yes ∧ (e check_96b0e35bfeda_5).exception p = .yes :=
  exception_iff check_96b0e35bfeda_5 e p
example : tests check_96b0e35bfeda_5 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第五条（节选）　一切单位和个人都有保护蔬菜基地的义务，
并列主体义务核对
-/
def check_3b62a3db8c7f_5 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护蔬菜基地"⟩
theorem rule_3b62a3db8c7f_5 (e : Evidence) (p : Party) :
    review check_3b62a3db8c7f_5 e p = .excepted ↔ named check_3b62a3db8c7f_5 p ∧
      (e check_3b62a3db8c7f_5).scope = .yes ∧ (e check_3b62a3db8c7f_5).exception p = .yes :=
  exception_iff check_3b62a3db8c7f_5 e p
example : tests check_3b62a3db8c7f_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
