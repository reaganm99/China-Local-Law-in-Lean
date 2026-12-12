import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第八条（节选）　市、县（区）人民政府和有关部门应当加强优化营商环境宣传，
加强工作
-/
def check_8c9207a71c16_8 : Rule := ⟨"市、县（区）人民政府和有关部门", .strengthen, "优化营商环境宣传"⟩
theorem rule_8c9207a71c16_8 (e : Evidence) :
    review check_8c9207a71c16_8 e = .missing ↔ gap check_8c9207a71c16_8 e :=
  gap_iff check_8c9207a71c16_8 e
example : tests check_8c9207a71c16_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十条（节选）　市、县（区）文化和旅游管理部门应当加强黄山传统名茶制作技艺保护，
加强工作
-/
def check_804c3d8efeb6_10 : Rule := ⟨"市、县（区）文化和旅游管理部门", .strengthen, "黄山传统名茶制作技艺保护"⟩
theorem rule_804c3d8efeb6_10 (e : Evidence) :
    review check_804c3d8efeb6_10 e = .missing ↔ gap check_804c3d8efeb6_10 e :=
  gap_iff check_804c3d8efeb6_10 e
example : tests check_804c3d8efeb6_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第四条（节选）　市、县（区）人民政府应当加强对农药安全监督管理工作的组织领导，
加强工作
-/
def check_d8cbff785e51_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对农药安全监督管理工作的组织领导"⟩
theorem rule_d8cbff785e51_4 (e : Evidence) :
    review check_d8cbff785e51_4 e = .missing ↔ gap check_d8cbff785e51_4 e :=
  gap_iff check_d8cbff785e51_4 e
example : tests check_d8cbff785e51_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强制止餐饮浪费行为的宣传工作，
加强工作
-/
def check_68630ddc37b0_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "制止餐饮浪费行为的宣传工作"⟩
theorem rule_68630ddc37b0_6 (e : Evidence) :
    review check_68630ddc37b0_6 e = .missing ↔ gap check_68630ddc37b0_6 e :=
  gap_iff check_68630ddc37b0_6 e
example : tests check_68630ddc37b0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十条（节选）　市、县（区）人民政府应当加强徽州文化生态保护区建设。
加强工作
-/
def check_d51081f77de1_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "徽州文化生态保护区建设"⟩
theorem rule_d51081f77de1_20 (e : Evidence) :
    review check_d51081f77de1_20 e = .missing ↔ gap check_d51081f77de1_20 e :=
  gap_iff check_d51081f77de1_20 e
example : tests check_d51081f77de1_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第四条（节选）　市、县（区）人民政府应当加强徽州文书档案保护工作，
加强工作
-/
def check_29a86f92f04e_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "徽州文书档案保护工作"⟩
theorem rule_29a86f92f04e_4 (e : Evidence) :
    review check_29a86f92f04e_4 e = .missing ↔ gap check_29a86f92f04e_4 e :=
  gap_iff check_29a86f92f04e_4 e
example : tests check_29a86f92f04e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十四条（节选）　市、县（区）国家综合档案馆以及其他馆藏机构应当加强人才队伍建设，
加强工作
-/
def check_29a86f92f04e_14 : Rule := ⟨"市、县（区）国家综合档案馆以及其他馆藏机构", .strengthen, "人才队伍建设"⟩
theorem rule_29a86f92f04e_14 (e : Evidence) :
    review check_29a86f92f04e_14 e = .missing ↔ gap check_29a86f92f04e_14 e :=
  gap_iff check_29a86f92f04e_14 e
example : tests check_29a86f92f04e_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十八条（节选）　市、县（区）各类档案馆、博物馆、图书馆、纪念馆等馆藏机构应当加强徽州文书档案信息化建设，
加强工作
-/
def check_29a86f92f04e_18 : Rule := ⟨"市、县（区）各类档案馆、博物馆、图书馆、纪念馆等馆藏机构", .strengthen, "徽州文书档案信息化建设"⟩
theorem rule_29a86f92f04e_18 (e : Evidence) :
    review check_29a86f92f04e_18 e = .missing ↔ gap check_29a86f92f04e_18 e :=
  gap_iff check_29a86f92f04e_18 e
example : tests check_29a86f92f04e_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
