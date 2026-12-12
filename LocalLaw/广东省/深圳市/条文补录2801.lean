import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十二条（节选）　市人民代表大会全体会议应当听取市人民琨政府关于计划草案、预算草案的报告，
听取职责核对
-/
def check_4900fe93bf39_12 : Rule := ⟨"市人民代表大会全体会议", .procedure, "听取", "市人民琨政府关于计划草案、预算草案的报告"⟩
theorem rule_4900fe93bf39_12 (e : Evidence) :
    review check_4900fe93bf39_12 e = .met ↔ fulfilled check_4900fe93bf39_12 e :=
  met_iff check_4900fe93bf39_12 e
example : tests check_4900fe93bf39_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第八条（节选）　承办部门在草拟办理方案时应当听取代表议案领衔人和有关代表、常务委员会督办部门的意见。
听取职责核对
-/
def check_058c7ceaaf3c_8 : Rule := ⟨"承办部门在草拟办理方案时", .procedure, "听取", "代表议案领衔人和有关代表、常务委员会督办部门的意见"⟩
theorem rule_058c7ceaaf3c_8 (e : Evidence) :
    review check_058c7ceaaf3c_8 e = .met ↔ fulfilled check_058c7ceaaf3c_8 e :=
  met_iff check_058c7ceaaf3c_8 e
example : tests check_058c7ceaaf3c_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十条（节选）　市人民代表大会专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_eed50226ea34_20 : Rule := ⟨"市人民代表大会专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_eed50226ea34_20 (e : Evidence) :
    review check_eed50226ea34_20 e = .met ↔ fulfilled check_eed50226ea34_20 e :=
  met_iff check_eed50226ea34_20 e
example : tests check_eed50226ea34_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_eed50226ea34_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_eed50226ea34_22 (e : Evidence) :
    review check_eed50226ea34_22 e = .met ↔ fulfilled check_eed50226ea34_22 e :=
  met_iff check_eed50226ea34_22 e
example : tests check_eed50226ea34_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十七条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_eed50226ea34_47 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_eed50226ea34_47 (e : Evidence) :
    review check_eed50226ea34_47 e = .met ↔ fulfilled check_eed50226ea34_47 e :=
  met_iff check_eed50226ea34_47 e
example : tests check_eed50226ea34_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第四条（节选）　国家机关以及企业事业单位、社会团体和其他组织应当支持人民调解委员会依法开展工作。
支持职责核对
-/
def check_121760d8b423_4 : Rule := ⟨"国家机关以及企业事业单位、社会团体和其他组织", .assistance, "支持", "人民调解委员会依法开展工作"⟩
theorem rule_121760d8b423_4 (e : Evidence) :
    review check_121760d8b423_4 e = .met ↔ fulfilled check_121760d8b423_4 e :=
  met_iff check_121760d8b423_4 e
example : tests check_121760d8b423_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十六条（节选）　工会应当督促设立董事会、监事会的企业依法建立职工董事、职工监事制度。
督促职责核对
-/
def check_9e380eab44db_26 : Rule := ⟨"工会", .procedure, "督促", "设立董事会、监事会的企业依法建立职工董事、职工监事制度"⟩
theorem rule_9e380eab44db_26 (e : Evidence) :
    review check_9e380eab44db_26 e = .met ↔ fulfilled check_9e380eab44db_26 e :=
  met_iff check_9e380eab44db_26 e
example : tests check_9e380eab44db_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十四条（节选）　设计单位还应当参加主体结构、重要结构部位的验收和工程竣工验收。
参加职责核对
-/
def check_0fff5969e256_24 : Rule := ⟨"设计单位还", .procedure, "参加", "主体结构、重要结构部位的验收和工程竣工验收"⟩
theorem rule_0fff5969e256_24 (e : Evidence) :
    review check_0fff5969e256_24 e = .met ↔ fulfilled check_0fff5969e256_24 e :=
  met_iff check_0fff5969e256_24 e
example : tests check_0fff5969e256_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十一条（节选）　大型群众性活动承办者应当会同活动场所生活垃圾分类投放管理人制定因活动产生的生活垃圾分类投放、收集、运输方案，
会同职责核对
-/
def check_c9757f2a337c_21 : Rule := ⟨"大型群众性活动承办者", .coordination, "会同", "活动场所生活垃圾分类投放管理人制定因活动产生的生活垃圾分类投放、收集、运输方案"⟩
theorem rule_c9757f2a337c_21 (e : Evidence) :
    review check_c9757f2a337c_21 e = .met ↔ fulfilled check_c9757f2a337c_21 e :=
  met_iff check_c9757f2a337c_21 e
example : tests check_c9757f2a337c_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十一条（节选）　市人民政府有关部门、宝安区和光明区人民政府及其有关部门应当会同东莞市人民政府有关部门、相关镇人民政府实施跨界河段的保洁工作，
会同职责核对
-/
def check_2a2904070819_11 : Rule := ⟨"市人民政府有关部门、宝安区和光明区人民政府及其有关部门", .coordination, "会同", "东莞市人民政府有关部门、相关镇人民政府实施跨界河段的保洁工作"⟩
theorem rule_2a2904070819_11 (e : Evidence) :
    review check_2a2904070819_11 e = .met ↔ fulfilled check_2a2904070819_11 e :=
  met_iff check_2a2904070819_11 e
example : tests check_2a2904070819_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十五条（节选）　市人民政府有关部门、宝安区和光明区人民政府及其有关部门应当会同东莞市人民政府有关部门、相关镇人民政府共同加强对流域内历史文化遗产、治理文化的保护、研究与交流合作，
会同职责核对
-/
def check_2a2904070819_15 : Rule := ⟨"市人民政府有关部门、宝安区和光明区人民政府及其有关部门", .coordination, "会同", "东莞市人民政府有关部门、相关镇人民政府共同加强对流域内历史文化遗产、治理文化的保护、研究与交流合作"⟩
theorem rule_2a2904070819_15 (e : Evidence) :
    review check_2a2904070819_15 e = .met ↔ fulfilled check_2a2904070819_15 e :=
  met_iff check_2a2904070819_15 e
example : tests check_2a2904070819_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
