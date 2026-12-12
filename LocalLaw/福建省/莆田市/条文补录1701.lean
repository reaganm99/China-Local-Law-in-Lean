import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第六十条（节选）　市人民政府应当加强法规的宣传，
加强工作
-/
def check_2653133ec44d_60 : Rule := ⟨"市人民政府", .strengthen, "法规的宣传"⟩
theorem rule_2653133ec44d_60 (e : Evidence) :
    review check_2653133ec44d_60 e = .missing ↔ gap check_2653133ec44d_60 e :=
  gap_iff check_2653133ec44d_60 e
example : tests check_2653133ec44d_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第十九条（节选）　市、县（区）人民政府应当组织建设区域性医疗卫生信息平台，
组织活动
-/
def check_ead69f0e87cd_19 : Rule := ⟨"市、县（区）人民政府", .organize, "建设区域性医疗卫生信息平台"⟩
theorem rule_ead69f0e87cd_19 (e : Evidence) :
    review check_ead69f0e87cd_19 e = .missing ↔ gap check_ead69f0e87cd_19 e :=
  gap_iff check_ead69f0e87cd_19 e
example : tests check_ead69f0e87cd_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第五条（节选）　市、区人民政府应当加强对城市内河管理工作的领导，
加强工作
-/
def check_af721c0a1854_5 : Rule := ⟨"市、区人民政府", .strengthen, "对城市内河管理工作的领导"⟩
theorem rule_af721c0a1854_5 (e : Evidence) :
    review check_af721c0a1854_5 e = .missing ↔ gap check_af721c0a1854_5 e :=
  gap_iff check_af721c0a1854_5 e
example : tests check_af721c0a1854_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第七条（节选）　市、区人民政府及有关主管部门应当加强城市内河管理的宣传教育，
加强工作
-/
def check_af721c0a1854_7 : Rule := ⟨"市、区人民政府及有关主管部门", .strengthen, "城市内河管理的宣传教育"⟩
theorem rule_af721c0a1854_7 (e : Evidence) :
    review check_af721c0a1854_7 e = .missing ↔ gap check_af721c0a1854_7 e :=
  gap_iff check_af721c0a1854_7 e
example : tests check_af721c0a1854_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十三条（节选）　教育主管部门和学校应当加强师德师风建设，
加强工作
-/
def check_cbbd90c03a4a_33 : Rule := ⟨"教育主管部门和学校", .strengthen, "师德师风建设"⟩
theorem rule_cbbd90c03a4a_33 (e : Evidence) :
    review check_cbbd90c03a4a_33 e = .missing ↔ gap check_cbbd90c03a4a_33 e :=
  gap_iff check_cbbd90c03a4a_33 e
example : tests check_cbbd90c03a4a_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第四条（节选）　市、县（区）人民政府应当加强流域保护工作的组织领导，
加强工作
-/
def check_e0ba4add2a02_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "流域保护工作的组织领导"⟩
theorem rule_e0ba4add2a02_4 (e : Evidence) :
    review check_e0ba4add2a02_4 e = .missing ↔ gap check_e0ba4add2a02_4 e :=
  gap_iff check_e0ba4add2a02_4 e
example : tests check_e0ba4add2a02_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强流域重要河湖湿地建设，
加强工作
-/
def check_e0ba4add2a02_32 : Rule := ⟨"市、县（区）人民政府", .strengthen, "流域重要河湖湿地建设"⟩
theorem rule_e0ba4add2a02_32 (e : Evidence) :
    review check_e0ba4add2a02_32 e = .missing ↔ gap check_e0ba4add2a02_32 e :=
  gap_iff check_e0ba4add2a02_32 e
example : tests check_e0ba4add2a02_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第三十三条（节选）　市、荔城区和涵江区人民政府应当开展干流河口区域红树林湿地修复，
开展活动
-/
def check_e0ba4add2a02_33 : Rule := ⟨"市、荔城区和涵江区人民政府", .conduct, "干流河口区域红树林湿地修复"⟩
theorem rule_e0ba4add2a02_33 (e : Evidence) :
    review check_e0ba4add2a02_33 e = .missing ↔ gap check_e0ba4add2a02_33 e :=
  gap_iff check_e0ba4add2a02_33 e
example : tests check_e0ba4add2a02_33 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第六条（节选）　市、县（区）文化和旅游主管部门应当开展莆仙戏资源普查，
开展活动
-/
def check_17ec0f94fb37_6 : Rule := ⟨"市、县（区）文化和旅游主管部门", .conduct, "莆仙戏资源普查"⟩
theorem rule_17ec0f94fb37_6 (e : Evidence) :
    review check_17ec0f94fb37_6 e = .missing ↔ gap check_17ec0f94fb37_6 e :=
  gap_iff check_17ec0f94fb37_6 e
example : tests check_17ec0f94fb37_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第八条（节选）　市、县（区）人民政府应当加强莆仙戏的艺术院校建设，
加强工作
-/
def check_17ec0f94fb37_8 : Rule := ⟨"市、县（区）人民政府", .strengthen, "莆仙戏的艺术院校建设"⟩
theorem rule_17ec0f94fb37_8 (e : Evidence) :
    review check_17ec0f94fb37_8 e = .missing ↔ gap check_17ec0f94fb37_8 e :=
  gap_iff check_17ec0f94fb37_8 e
example : tests check_17ec0f94fb37_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当加强国有院团、项目保护单位建设，
加强工作
-/
def check_17ec0f94fb37_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "国有院团、项目保护单位建设"⟩
theorem rule_17ec0f94fb37_9 (e : Evidence) :
    review check_17ec0f94fb37_9 e = .missing ↔ gap check_17ec0f94fb37_9 e :=
  gap_iff check_17ec0f94fb37_9 e
example : tests check_17ec0f94fb37_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十一条（节选）　市、县（区）人民政府应当加强莆仙大剧院等场所建设，
加强工作
-/
def check_17ec0f94fb37_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "莆仙大剧院等场所建设"⟩
theorem rule_17ec0f94fb37_11 (e : Evidence) :
    review check_17ec0f94fb37_11 e = .missing ↔ gap check_17ec0f94fb37_11 e :=
  gap_iff check_17ec0f94fb37_11 e
example : tests check_17ec0f94fb37_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
