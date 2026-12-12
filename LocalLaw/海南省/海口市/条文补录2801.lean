import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十一条（节选）　市人民代表大会举行预备会议之前，各代表团应当组织代表审议常务委员会提出的主席团和秘书长名单草案、会议议程草案、大会议案审查委员会名单草案以及关于会议的其他准备事项，
组织职责核对
-/
def check_7088bbed4a44_11 : Rule := ⟨"市人民代表大会举行预备会议之前，各代表团", .coordination, "组织", "代表审议常务委员会提出的主席团和秘书长名单草案、会议议程草案、大会议案审查委员会名单草案以及关于会议的其他准备事项"⟩
theorem rule_7088bbed4a44_11 (e : Evidence) :
    review check_7088bbed4a44_11 e = .met ↔ fulfilled check_7088bbed4a44_11 e :=
  met_iff check_7088bbed4a44_11 e
example : tests check_7088bbed4a44_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第八条（节选）　市、区人民政府及有关部门，镇人民政府应当加强农村人居环境整治宣传教育，
加强工作力度核对
-/
def check_11d69a996a9d_8 : Rule := ⟨"市、区人民政府及有关部门，镇人民政府", .strengthen, "加强", "农村人居环境整治宣传教育"⟩
theorem rule_11d69a996a9d_8 (e : Evidence) :
    review check_11d69a996a9d_8 e = .met ↔ fulfilled check_11d69a996a9d_8 e :=
  met_iff check_11d69a996a9d_8 e
example : tests check_11d69a996a9d_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第十八条（节选）　编制控制性详细规划，应当加强经济性分析，
加强工作力度核对
-/
def check_bfbbf9ab7d58_18 : Rule := ⟨"编制控制性详细规划，", .strengthen, "加强", "经济性分析"⟩
theorem rule_bfbbf9ab7d58_18 (e : Evidence) :
    review check_bfbbf9ab7d58_18 e = .met ↔ fulfilled check_bfbbf9ab7d58_18 e :=
  met_iff check_bfbbf9ab7d58_18 e
example : tests check_bfbbf9ab7d58_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十一条（节选）　旧城区改建前，所在地的区人民政府应当组织编制旧城改建规划，
组织职责核对
-/
def check_bfbbf9ab7d58_31 : Rule := ⟨"旧城区改建前，所在地的区人民政府", .coordination, "组织", "编制旧城改建规划"⟩
theorem rule_bfbbf9ab7d58_31 (e : Evidence) :
    review check_bfbbf9ab7d58_31 e = .met ↔ fulfilled check_bfbbf9ab7d58_31 e :=
  met_iff check_bfbbf9ab7d58_31 e
example : tests check_bfbbf9ab7d58_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第八条（节选）　公民、法人和其他组织应当配合综合执法人员依法行使职权。
配合职责核对
-/
def check_d98fb19957b8_8 : Rule := ⟨"公民、法人和其他组织", .assistance, "配合", "综合执法人员依法行使职权"⟩
theorem rule_d98fb19957b8_8 (e : Evidence) :
    review check_d98fb19957b8_8 e = .met ↔ fulfilled check_d98fb19957b8_8 e :=
  met_iff check_d98fb19957b8_8 e
example : tests check_d98fb19957b8_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第二十条（节选）　居家养老服务机构应当加强从业人员的专业技能培训和职业道德教育。
加强工作力度核对
-/
def check_53b99561f587_20 : Rule := ⟨"居家养老服务机构", .strengthen, "加强", "从业人员的专业技能培训和职业道德教育"⟩
theorem rule_53b99561f587_20 (e : Evidence) :
    review check_53b99561f587_20 e = .met ↔ fulfilled check_53b99561f587_20 e :=
  met_iff check_53b99561f587_20 e
example : tests check_53b99561f587_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第六条（节选）　市、区人民政府应当推进信息基础设施建设，
推进职责核对
-/
def check_43fca26123dc_6 : Rule := ⟨"市、区人民政府", .promotion, "推进", "信息基础设施建设"⟩
theorem rule_43fca26123dc_6 (e : Evidence) :
    review check_43fca26123dc_6 e = .met ↔ fulfilled check_43fca26123dc_6 e :=
  met_iff check_43fca26123dc_6 e
example : tests check_43fca26123dc_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十一条（节选）　市、区人民政府及有关单位应当推动社会信用信息跨部门、跨行业、跨区域的记录、整合、应用和共享，
推动职责核对
-/
def check_43fca26123dc_31 : Rule := ⟨"市、区人民政府及有关单位", .promotion, "推动", "社会信用信息跨部门、跨行业、跨区域的记录、整合、应用和共享"⟩
theorem rule_43fca26123dc_31 (e : Evidence) :
    review check_43fca26123dc_31 e = .met ↔ fulfilled check_43fca26123dc_31 e :=
  met_iff check_43fca26123dc_31 e
example : tests check_43fca26123dc_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十六条（节选）　市、区人民政府应当推进智慧城市建设及相关管理国际国内交流，
推进职责核对
-/
def check_43fca26123dc_36 : Rule := ⟨"市、区人民政府", .promotion, "推进", "智慧城市建设及相关管理国际国内交流"⟩
theorem rule_43fca26123dc_36 (e : Evidence) :
    review check_43fca26123dc_36 e = .met ↔ fulfilled check_43fca26123dc_36 e :=
  met_iff check_43fca26123dc_36 e
example : tests check_43fca26123dc_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第七条（节选）　市、区教育行政部门受理正式设立实施学历教育的民办学校的申请，应当组织专家委员会进行评议。
组织职责核对
-/
def check_039f9bb9df6c_7 : Rule := ⟨"市、区教育行政部门受理正式设立实施学历教育的民办学校的申请，", .coordination, "组织", "专家委员会进行评议"⟩
theorem rule_039f9bb9df6c_7 (e : Evidence) :
    review check_039f9bb9df6c_7 e = .met ↔ fulfilled check_039f9bb9df6c_7 e :=
  met_iff check_039f9bb9df6c_7 e
example : tests check_039f9bb9df6c_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十二条（节选）　镇（街道）级湾长应当组织对其责任海湾进行日常巡查。
组织职责核对
-/
def check_cf4085c03796_12 : Rule := ⟨"镇（街道）级湾长", .coordination, "组织", "对其责任海湾进行日常巡查"⟩
theorem rule_cf4085c03796_12 (e : Evidence) :
    review check_cf4085c03796_12 e = .met ↔ fulfilled check_cf4085c03796_12 e :=
  met_iff check_cf4085c03796_12 e
example : tests check_cf4085c03796_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十一条（节选）　市、区爱卫会应当组织开展吸烟危害健康的宣传，
组织开展职责核对
-/
def check_6b5b02c7cf71_21 : Rule := ⟨"市、区爱卫会", .combined, "组织开展", "吸烟危害健康的宣传"⟩
theorem rule_6b5b02c7cf71_21 (e : Evidence) :
    review check_6b5b02c7cf71_21 e = .met ↔ fulfilled check_6b5b02c7cf71_21 e :=
  met_iff check_6b5b02c7cf71_21 e
example : tests check_6b5b02c7cf71_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第七条（节选）　市、区科学技术协会是科普工作的主要社会力量，应当协助科学技术主管部门制定科普工作规划和年度计划，
协助职责核对
-/
def check_beea3571e9a6_7 : Rule := ⟨"市、区科学技术协会是科普工作的主要社会力量，", .assistance, "协助", "科学技术主管部门制定科普工作规划和年度计划"⟩
theorem rule_beea3571e9a6_7 (e : Evidence) :
    review check_beea3571e9a6_7 e = .met ↔ fulfilled check_beea3571e9a6_7 e :=
  met_iff check_beea3571e9a6_7 e
example : tests check_beea3571e9a6_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十九条（节选）　产业工会应当组织职工开展以提高技术水平和创新能力为重点的科普宣传教育活动。
组织职责核对
-/
def check_beea3571e9a6_19 : Rule := ⟨"产业工会", .coordination, "组织", "职工开展以提高技术水平和创新能力为重点的科普宣传教育活动"⟩
theorem rule_beea3571e9a6_19 (e : Evidence) :
    review check_beea3571e9a6_19 e = .met ↔ fulfilled check_beea3571e9a6_19 e :=
  met_iff check_beea3571e9a6_19 e
example : tests check_beea3571e9a6_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第四条（节选）　市人民政府应当组织建立市、区、镇（街道）三级河长体系，
组织职责核对
-/
def check_c31ffc7ce71c_4 : Rule := ⟨"市人民政府", .coordination, "组织", "建立市、区、镇（街道）三级河长体系"⟩
theorem rule_c31ffc7ce71c_4 (e : Evidence) :
    review check_c31ffc7ce71c_4 e = .met ↔ fulfilled check_c31ffc7ce71c_4 e :=
  met_iff check_c31ffc7ce71c_4 e
example : tests check_c31ffc7ce71c_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十条（节选）　美舍河治理应当加强对沙坡水库、玉龙泉等水源地的污染防治，
加强工作力度核对
-/
def check_c31ffc7ce71c_10 : Rule := ⟨"美舍河治理", .strengthen, "加强", "对沙坡水库、玉龙泉等水源地的污染防治"⟩
theorem rule_c31ffc7ce71c_10 (e : Evidence) :
    review check_c31ffc7ce71c_10 e = .met ↔ fulfilled check_c31ffc7ce71c_10 e :=
  met_iff check_c31ffc7ce71c_10 e
example : tests check_c31ffc7ce71c_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
