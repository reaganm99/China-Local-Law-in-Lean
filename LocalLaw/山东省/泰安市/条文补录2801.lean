import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第七条（节选）　各级人民政府、相关部门以及广播、电视、报刊、网站等新闻媒体应当加强舆论监督，
加强工作力度核对
-/
def check_c99f1a381330_7 : Rule := ⟨"各级人民政府、相关部门以及广播、电视、报刊、网站等新闻媒体", .strengthen, "加强", "舆论监督"⟩
theorem rule_c99f1a381330_7 (e : Evidence) :
    review check_c99f1a381330_7 e = .met ↔ fulfilled check_c99f1a381330_7 e :=
  met_iff check_c99f1a381330_7 e
example : tests check_c99f1a381330_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_deea71102baa_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_deea71102baa_22 (e : Evidence) :
    review check_deea71102baa_22 e = .met ↔ fulfilled check_deea71102baa_22 e :=
  met_iff check_deea71102baa_22 e
example : tests check_deea71102baa_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_deea71102baa_38 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_deea71102baa_38 (e : Evidence) :
    review check_deea71102baa_38 e = .met ↔ fulfilled check_deea71102baa_38 e :=
  met_iff check_deea71102baa_38 e
example : tests check_deea71102baa_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会法制工作机构应当听取各方面的意见。
听取职责核对
-/
def check_deea71102baa_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会法制工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_deea71102baa_42 (e : Evidence) :
    review check_deea71102baa_42 e = .met ↔ fulfilled check_deea71102baa_42 e :=
  met_iff check_deea71102baa_42 e
example : tests check_deea71102baa_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十一条（节选）　市、大运河沿线县（区）人民政府及其有关主管部门应当指导保护责任人履行保护责任，
指导职责核对
-/
def check_ac8b46ac042b_11 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关主管部门", .assistance, "指导", "保护责任人履行保护责任"⟩
theorem rule_ac8b46ac042b_11 (e : Evidence) :
    review check_ac8b46ac042b_11 e = .met ↔ fulfilled check_ac8b46ac042b_11 e :=
  met_iff check_ac8b46ac042b_11 e
example : tests check_ac8b46ac042b_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当统筹推进社区老年教育，
统筹推进职责核对
-/
def check_640fdb30557a_38 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "社区老年教育"⟩
theorem rule_640fdb30557a_38 (e : Evidence) :
    review check_640fdb30557a_38 e = .met ↔ fulfilled check_640fdb30557a_38 e :=
  met_iff check_640fdb30557a_38 e
example : tests check_640fdb30557a_38 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十三条（节选）　承担行政执法职责的部门应当加强对执法人员的教育培训和监督管理，
加强工作力度核对
-/
def check_b547e52de0d2_43 : Rule := ⟨"承担行政执法职责的部门", .strengthen, "加强", "对执法人员的教育培训和监督管理"⟩
theorem rule_b547e52de0d2_43 (e : Evidence) :
    review check_b547e52de0d2_43 e = .met ↔ fulfilled check_b547e52de0d2_43 e :=
  met_iff check_b547e52de0d2_43 e
example : tests check_b547e52de0d2_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹考虑新型工业化发展需求，
统筹职责核对
-/
def check_54774c10cd03_25 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "考虑新型工业化发展需求"⟩
theorem rule_54774c10cd03_25 (e : Evidence) :
    review check_54774c10cd03_25 e = .met ↔ fulfilled check_54774c10cd03_25 e :=
  met_iff check_54774c10cd03_25 e
example : tests check_54774c10cd03_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十八条（节选）　市、县（市、区）人民政府发展和改革部门应当强化能耗要素保障，
加强工作力度核对
-/
def check_54774c10cd03_28 : Rule := ⟨"市、县（市、区）人民政府发展和改革部门", .strengthen, "强化", "能耗要素保障"⟩
theorem rule_54774c10cd03_28 (e : Evidence) :
    review check_54774c10cd03_28 e = .met ↔ fulfilled check_54774c10cd03_28 e :=
  met_iff check_54774c10cd03_28 e
example : tests check_54774c10cd03_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十六条（节选）　市、县（市、区）人民政府应当组织有关部门及时汇总暴雨隐患和预警信息，
组织职责核对
-/
def check_64e73dee8304_16 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门及时汇总暴雨隐患和预警信息"⟩
theorem rule_64e73dee8304_16 (e : Evidence) :
    review check_64e73dee8304_16 e = .met ↔ fulfilled check_64e73dee8304_16 e :=
  met_iff check_64e73dee8304_16 e
example : tests check_64e73dee8304_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十五条（节选）　市、县（市、区）人民政府及有关部门应当加强水库、河道定期检查和监督管理，
加强工作力度核对
-/
def check_64e73dee8304_25 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "加强", "水库、河道定期检查和监督管理"⟩
theorem rule_64e73dee8304_25 (e : Evidence) :
    review check_64e73dee8304_25 e = .met ↔ fulfilled check_64e73dee8304_25 e :=
  met_iff check_64e73dee8304_25 e
example : tests check_64e73dee8304_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十九条（节选）　地质灾害、山洪灾害预警发布后，自然资源和规划、水利等部门应当组织人员重点巡查预警范围内的地质灾害隐患点、山洪灾害易发区，
组织职责核对
-/
def check_64e73dee8304_29 : Rule := ⟨"地质灾害、山洪灾害预警发布后，自然资源和规划、水利等部门", .coordination, "组织", "人员重点巡查预警范围内的地质灾害隐患点、山洪灾害易发区"⟩
theorem rule_64e73dee8304_29 (e : Evidence) :
    review check_64e73dee8304_29 e = .met ↔ fulfilled check_64e73dee8304_29 e :=
  met_iff check_64e73dee8304_29 e
example : tests check_64e73dee8304_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织有关部门、单位开展多种形式的献血宣传教育活动。
组织职责核对
-/
def check_9d554cd35a04_8 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门、单位开展多种形式的献血宣传教育活动"⟩
theorem rule_9d554cd35a04_8 (e : Evidence) :
    review check_9d554cd35a04_8 e = .met ↔ fulfilled check_9d554cd35a04_8 e :=
  met_iff check_9d554cd35a04_8 e
example : tests check_9d554cd35a04_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十八条（节选）　住房城乡建设主管部门应当督促物业服务企业开展生活垃圾分类工作。
督促职责核对
-/
def check_0b36fc171dda_28 : Rule := ⟨"住房城乡建设主管部门", .procedure, "督促", "物业服务企业开展生活垃圾分类工作"⟩
theorem rule_0b36fc171dda_28 (e : Evidence) :
    review check_0b36fc171dda_28 e = .met ↔ fulfilled check_0b36fc171dda_28 e :=
  met_iff check_0b36fc171dda_28 e
example : tests check_0b36fc171dda_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三十条（节选）　泰山景区管委会应当加强对经营行为的管理，
加强工作力度核对
-/
def check_5d28ef99fd9b_30 : Rule := ⟨"泰山景区管委会", .strengthen, "加强", "对经营行为的管理"⟩
theorem rule_5d28ef99fd9b_30 (e : Evidence) :
    review check_5d28ef99fd9b_30 e = .met ↔ fulfilled check_5d28ef99fd9b_30 e :=
  met_iff check_5d28ef99fd9b_30 e
example : tests check_5d28ef99fd9b_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
