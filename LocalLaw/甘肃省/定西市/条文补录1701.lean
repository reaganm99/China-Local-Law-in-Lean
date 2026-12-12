import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十六条（节选）　漳县自然资源、住房和城乡建设等部门应当加强对汪氏家族墓地建设控制地带及其相邻区域内的自然资源、生态环境保护，
加强工作
-/
def check_cc4364dfccc8_16 : Rule := ⟨"漳县自然资源、住房和城乡建设等部门", .strengthen, "对汪氏家族墓地建设控制地带及其相邻区域内的自然资源、生态环境保护"⟩
theorem rule_cc4364dfccc8_16 (e : Evidence) :
    review check_cc4364dfccc8_16 e = .missing ↔ gap check_cc4364dfccc8_16 e :=
  gap_iff check_cc4364dfccc8_16 e
example : tests check_cc4364dfccc8_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第三条（节选）　市、县人民政府应当加强对岷县当归产业保护发展工作的组织领导，
加强工作
-/
def check_4ea9200a929a_3 : Rule := ⟨"市、县人民政府", .strengthen, "对岷县当归产业保护发展工作的组织领导"⟩
theorem rule_4ea9200a929a_3 (e : Evidence) :
    review check_4ea9200a929a_3 e = .missing ↔ gap check_4ea9200a929a_3 e :=
  gap_iff check_4ea9200a929a_3 e
example : tests check_4ea9200a929a_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第七条（节选）　市、县人民政府农业农村部门应当加强岷县当归种质资源保护、新品种研发培育，
加强工作
-/
def check_4ea9200a929a_7 : Rule := ⟨"市、县人民政府农业农村部门", .strengthen, "岷县当归种质资源保护、新品种研发培育"⟩
theorem rule_4ea9200a929a_7 (e : Evidence) :
    review check_4ea9200a929a_7 e = .missing ↔ gap check_4ea9200a929a_7 e :=
  gap_iff check_4ea9200a929a_7 e
example : tests check_4ea9200a929a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十七条（节选）　市、县市场监督管理等部门应当加强对岷县当归品牌的保护，
加强工作
-/
def check_4ea9200a929a_17 : Rule := ⟨"市、县市场监督管理等部门", .strengthen, "对岷县当归品牌的保护"⟩
theorem rule_4ea9200a929a_17 (e : Evidence) :
    review check_4ea9200a929a_17 e = .missing ↔ gap check_4ea9200a929a_17 e :=
  gap_iff check_4ea9200a929a_17 e
example : tests check_4ea9200a929a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十二条（节选）　档案馆、博物馆、纪念馆、陈列馆、图书馆以及其他收藏单位应当加强可移动红色资源的征集。
加强工作
-/
def check_36b7e20ad8e0_22 : Rule := ⟨"档案馆、博物馆、纪念馆、陈列馆、图书馆以及其他收藏单位", .strengthen, "可移动红色资源的征集"⟩
theorem rule_36b7e20ad8e0_22 (e : Evidence) :
    review check_36b7e20ad8e0_22 e = .missing ↔ gap check_36b7e20ad8e0_22 e :=
  gap_iff check_36b7e20ad8e0_22 e
example : tests check_36b7e20ad8e0_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第十七条（节选）　临洮县自然资源、生态环境、住建、农业农村、水务、林草等部门应当加强对马家窑遗址、辛店遗址和寺洼遗址建设控制地带及其相邻区域内的自然资源、生态环境保护，
加强工作
-/
def check_d193f1f3c781_17 : Rule := ⟨"临洮县自然资源、生态环境、住建、农业农村、水务、林草等部门", .strengthen, "对马家窑遗址、辛店遗址和寺洼遗址建设控制地带及其相邻区域内的自然资源、生态环境保护"⟩
theorem rule_d193f1f3c781_17 (e : Evidence) :
    review check_d193f1f3c781_17 e = .missing ↔ gap check_d193f1f3c781_17 e :=
  gap_iff check_d193f1f3c781_17 e
example : tests check_d193f1f3c781_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
