import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十二条（节选）　自贸试验区应当推进服务贸易数字化转型，
推进职责核对
-/
def check_908c937e56f6_32 : Rule := ⟨"自贸试验区", .promotion, "推进", "服务贸易数字化转型"⟩
theorem rule_908c937e56f6_32 (e : Evidence) :
    review check_908c937e56f6_32 e = .met ↔ fulfilled check_908c937e56f6_32 e :=
  met_iff check_908c937e56f6_32 e
example : tests check_908c937e56f6_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十四条（节选）　自贸试验区应当推动智能制造技术创新应用，
推动职责核对
-/
def check_908c937e56f6_54 : Rule := ⟨"自贸试验区", .promotion, "推动", "智能制造技术创新应用"⟩
theorem rule_908c937e56f6_54 (e : Evidence) :
    review check_908c937e56f6_54 e = .met ↔ fulfilled check_908c937e56f6_54 e :=
  met_iff check_908c937e56f6_54 e
example : tests check_908c937e56f6_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十八条（节选）　义乌试验区应当加强知识产权保护，
加强工作力度核对
-/
def check_f257573178d3_28 : Rule := ⟨"义乌试验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_f257573178d3_28 (e : Evidence) :
    review check_f257573178d3_28 e = .met ↔ fulfilled check_f257573178d3_28 e :=
  met_iff check_f257573178d3_28 e
example : tests check_f257573178d3_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第三十一条（节选）　县（市、区）民政部门、乡镇人民政府应当加强对村规民约制定和落实情况的指导、监督。
加强工作力度核对
-/
def check_5ed8b659626d_31 : Rule := ⟨"县（市、区）民政部门、乡镇人民政府", .strengthen, "加强", "对村规民约制定和落实情况的指导、监督"⟩
theorem rule_5ed8b659626d_31 (e : Evidence) :
    review check_5ed8b659626d_31 e = .met ↔ fulfilled check_5ed8b659626d_31 e :=
  met_iff check_5ed8b659626d_31 e
example : tests check_5ed8b659626d_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第十九条（节选）　乡镇人民代表大会会议举行前，主席团应当组织代表开展调研、视察，
组织职责核对
-/
def check_9b4fa6d2f573_19 : Rule := ⟨"乡镇人民代表大会会议举行前，主席团", .coordination, "组织", "代表开展调研、视察"⟩
theorem rule_9b4fa6d2f573_19 (e : Evidence) :
    review check_9b4fa6d2f573_19 e = .met ↔ fulfilled check_9b4fa6d2f573_19 e :=
  met_iff check_9b4fa6d2f573_19 e
example : tests check_9b4fa6d2f573_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十条（节选）　主席团应当组织代表对本级人民政府年度民生实事和重大建设工程项目进行调查研究，
组织职责核对
-/
def check_9b4fa6d2f573_30 : Rule := ⟨"主席团", .coordination, "组织", "代表对本级人民政府年度民生实事和重大建设工程项目进行调查研究"⟩
theorem rule_9b4fa6d2f573_30 (e : Evidence) :
    review check_9b4fa6d2f573_30 e = .met ↔ fulfilled check_9b4fa6d2f573_30 e :=
  met_iff check_9b4fa6d2f573_30 e
example : tests check_9b4fa6d2f573_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十七条（节选）　主席团应当加强对乡镇人民代表大会代表、主席团成员、工作人员的培训。
加强工作力度核对
-/
def check_9b4fa6d2f573_37 : Rule := ⟨"主席团", .strengthen, "加强", "对乡镇人民代表大会代表、主席团成员、工作人员的培训"⟩
theorem rule_9b4fa6d2f573_37 (e : Evidence) :
    review check_9b4fa6d2f573_37 e = .met ↔ fulfilled check_9b4fa6d2f573_37 e :=
  met_iff check_9b4fa6d2f573_37 e
example : tests check_9b4fa6d2f573_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十六条（节选）　对省人民政府负责人领办的代表建议、批评和意见，省人民政府办公厅应当加强组织协调。
加强工作力度核对
-/
def check_79caa0aa885c_36 : Rule := ⟨"对省人民政府负责人领办的代表建议、批评和意见，省人民政府办公厅", .strengthen, "加强", "组织协调"⟩
theorem rule_79caa0aa885c_36 (e : Evidence) :
    review check_79caa0aa885c_36 e = .met ↔ fulfilled check_79caa0aa885c_36 e :=
  met_iff check_79caa0aa885c_36 e
example : tests check_79caa0aa885c_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十六条（节选）　大会闭会后，专门委员会对大会主席团交付审议的代表议案，应当组织本委员会办事机构进行研究分析，
组织职责核对
-/
def check_e3cb0d9b003f_16 : Rule := ⟨"大会闭会后，专门委员会对大会主席团交付审议的代表议案，", .coordination, "组织", "本委员会办事机构进行研究分析"⟩
theorem rule_e3cb0d9b003f_16 (e : Evidence) :
    review check_e3cb0d9b003f_16 e = .met ↔ fulfilled check_e3cb0d9b003f_16 e :=
  met_iff check_e3cb0d9b003f_16 e
example : tests check_e3cb0d9b003f_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第五十三条（节选）　省、设区的市人民政府应当统筹规划和推进公共数据平台建设，
统筹职责核对
-/
def check_fd3f4ddfd8a6_53 : Rule := ⟨"省、设区的市人民政府", .coordination, "统筹", "规划和推进公共数据平台建设"⟩
theorem rule_fd3f4ddfd8a6_53 (e : Evidence) :
    review check_fd3f4ddfd8a6_53 e = .met ↔ fulfilled check_fd3f4ddfd8a6_53 e :=
  met_iff check_fd3f4ddfd8a6_53 e
example : tests check_fd3f4ddfd8a6_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第七十九条（节选）　广播、电视、报纸、网络等媒体应当加强对优秀市场主体及其经营者、劳动者先进事迹的宣传报道，
加强工作力度核对
-/
def check_fd3f4ddfd8a6_79 : Rule := ⟨"广播、电视、报纸、网络等媒体", .strengthen, "加强", "对优秀市场主体及其经营者、劳动者先进事迹的宣传报道"⟩
theorem rule_fd3f4ddfd8a6_79 (e : Evidence) :
    review check_fd3f4ddfd8a6_79 e = .met ↔ fulfilled check_fd3f4ddfd8a6_79 e :=
  met_iff check_fd3f4ddfd8a6_79 e
example : tests check_fd3f4ddfd8a6_79 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第十条（节选）　人力资源社会保障、财政部门应当会同人民银行、银行业监督管理机构派驻浙江管理机构完善创业担保贷款政策。
会同职责核对
-/
def check_11feac31dc92_10 : Rule := ⟨"人力资源社会保障、财政部门", .coordination, "会同", "人民银行、银行业监督管理机构派驻浙江管理机构完善创业担保贷款政策"⟩
theorem rule_11feac31dc92_10 (e : Evidence) :
    review check_11feac31dc92_10 e = .met ↔ fulfilled check_11feac31dc92_10 e :=
  met_iff check_11feac31dc92_10 e
example : tests check_11feac31dc92_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十五条（节选）　政府设立的研究开发机构、高等院校应当加强对科技成果转化的管理、组织、协调和服务，
加强工作力度核对
-/
def check_5ba7229fe39b_15 : Rule := ⟨"政府设立的研究开发机构、高等院校", .strengthen, "加强", "对科技成果转化的管理、组织、协调和服务"⟩
theorem rule_5ba7229fe39b_15 (e : Evidence) :
    review check_5ba7229fe39b_15 e = .met ↔ fulfilled check_5ba7229fe39b_15 e :=
  met_iff check_5ba7229fe39b_15 e
example : tests check_5ba7229fe39b_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第八条（节选）　广播、电视、报刊、网站等大众传播媒体应当加强对全民健身的宣传，
加强工作力度核对
-/
def check_b7d210d21da6_8 : Rule := ⟨"广播、电视、报刊、网站等大众传播媒体", .strengthen, "加强", "对全民健身的宣传"⟩
theorem rule_b7d210d21da6_8 (e : Evidence) :
    review check_b7d210d21da6_8 e = .met ↔ fulfilled check_b7d210d21da6_8 e :=
  met_iff check_b7d210d21da6_8 e
example : tests check_b7d210d21da6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十二条（节选）　新建、改建、扩建公共体育设施和涉及强制性标准的其他全民健身设施，应当征求县级以上人民政府体育行政部门的意见，
征求职责核对
-/
def check_b7d210d21da6_22 : Rule := ⟨"新建、改建、扩建公共体育设施和涉及强制性标准的其他全民健身设施，", .procedure, "征求", "县级以上人民政府体育行政部门的意见"⟩
theorem rule_b7d210d21da6_22 (e : Evidence) :
    review check_b7d210d21da6_22 e = .met ↔ fulfilled check_b7d210d21da6_22 e :=
  met_iff check_b7d210d21da6_22 e
example : tests check_b7d210d21da6_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十九条（节选）　确定年度公共数据开放重点清单，应当听取相关行业组织、企业、专家和社会公众的意见。
听取职责核对
-/
def check_45e0a4ea979f_29 : Rule := ⟨"确定年度公共数据开放重点清单，", .procedure, "听取", "相关行业组织、企业、专家和社会公众的意见"⟩
theorem rule_45e0a4ea979f_29 (e : Evidence) :
    review check_45e0a4ea979f_29 e = .met ↔ fulfilled check_45e0a4ea979f_29 e :=
  met_iff check_45e0a4ea979f_29 e
example : tests check_45e0a4ea979f_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府应当统筹公共法律服务实体平台建设，
统筹职责核对
-/
def check_27f7e175cdb4_30 : Rule := ⟨"设区的市、县（市、区）人民政府", .coordination, "统筹", "公共法律服务实体平台建设"⟩
theorem rule_27f7e175cdb4_30 (e : Evidence) :
    review check_27f7e175cdb4_30 e = .met ↔ fulfilled check_27f7e175cdb4_30 e :=
  met_iff check_27f7e175cdb4_30 e
example : tests check_27f7e175cdb4_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三十条（节选）　广播、电视、报刊、新媒体等应当加强对辅警先进人物和突出事迹的宣传。
加强工作力度核对
-/
def check_27ae4f0e088d_30 : Rule := ⟨"广播、电视、报刊、新媒体等", .strengthen, "加强", "对辅警先进人物和突出事迹的宣传"⟩
theorem rule_27ae4f0e088d_30 (e : Evidence) :
    review check_27ae4f0e088d_30 e = .met ↔ fulfilled check_27ae4f0e088d_30 e :=
  met_iff check_27ae4f0e088d_30 e
example : tests check_27ae4f0e088d_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十四条（节选）　申请超限运输的车货总质量、总长度、总宽度和总高度超过规定限值的，负责审批的交通运输主管部门应当征求相关收费公路经营管理者的意见。
征求职责核对
-/
def check_d18ec3078464_34 : Rule := ⟨"申请超限运输的车货总质量、总长度、总宽度和总高度超过规定限值的，负责审批的交通运输主管部门", .procedure, "征求", "相关收费公路经营管理者的意见"⟩
theorem rule_d18ec3078464_34 (e : Evidence) :
    review check_d18ec3078464_34 e = .met ↔ fulfilled check_d18ec3078464_34 e :=
  met_iff check_d18ec3078464_34 e
example : tests check_d18ec3078464_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十条（节选）　国家机关、企业事业单位、社会团体、社会服务机构、有雇工的个体工商户等用人单位及其职工，应当参加职工基本医疗保险。
参加职责核对
-/
def check_52971fd3a364_10 : Rule := ⟨"国家机关、企业事业单位、社会团体、社会服务机构、有雇工的个体工商户等用人单位及其职工，", .procedure, "参加", "职工基本医疗保险"⟩
theorem rule_52971fd3a364_10 (e : Evidence) :
    review check_52971fd3a364_10 e = .met ↔ fulfilled check_52971fd3a364_10 e :=
  met_iff check_52971fd3a364_10 e
example : tests check_52971fd3a364_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十六条（节选）　编制规划应当征求本级人民政府有关部门、其他有关单位的意见。
征求职责核对
-/
def check_df5b44209454_16 : Rule := ⟨"编制规划", .procedure, "征求", "本级人民政府有关部门、其他有关单位的意见"⟩
theorem rule_df5b44209454_16 (e : Evidence) :
    review check_df5b44209454_16 e = .met ↔ fulfilled check_df5b44209454_16 e :=
  met_iff check_df5b44209454_16 e
example : tests check_df5b44209454_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十七条（节选）　发展规划的规划期结束前，县级以上人民政府应当组织对发展规划实施情况进行总结评估，
组织职责核对
-/
def check_df5b44209454_37 : Rule := ⟨"发展规划的规划期结束前，县级以上人民政府", .coordination, "组织", "对发展规划实施情况进行总结评估"⟩
theorem rule_df5b44209454_37 (e : Evidence) :
    review check_df5b44209454_37 e = .met ↔ fulfilled check_df5b44209454_37 e :=
  met_iff check_df5b44209454_37 e
example : tests check_df5b44209454_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第五条（节选）　司法鉴定机构应当统筹规划、合理布局、优化结构、有序发展。
统筹职责核对
-/
def check_e4ea9ff0f7c0_5 : Rule := ⟨"司法鉴定机构", .coordination, "统筹", "规划、合理布局、优化结构、有序发展"⟩
theorem rule_e4ea9ff0f7c0_5 (e : Evidence) :
    review check_e4ea9ff0f7c0_5 e = .met ↔ fulfilled check_e4ea9ff0f7c0_5 e :=
  met_iff check_e4ea9ff0f7c0_5 e
example : tests check_e4ea9ff0f7c0_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十条（节选）　高等学校、党校（行政学院）、社会科学院应当加强马克思主义学院（研究所）建设。
加强工作力度核对
-/
def check_847150fa57fb_10 : Rule := ⟨"高等学校、党校（行政学院）、社会科学院", .strengthen, "加强", "马克思主义学院（研究所）建设"⟩
theorem rule_847150fa57fb_10 (e : Evidence) :
    review check_847150fa57fb_10 e = .met ↔ fulfilled check_847150fa57fb_10 e :=
  met_iff check_847150fa57fb_10 e
example : tests check_847150fa57fb_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第十五条（节选）　县级以上人民政府及其生态环境、住房城乡建设、环境卫生、农业农村、卫生健康、经济和信息化、标准化等主管部门，应当加强固体废物污染防治标准的宣传和培训，
加强工作力度核对
-/
def check_309bb9be6370_15 : Rule := ⟨"县级以上人民政府及其生态环境、住房城乡建设、环境卫生、农业农村、卫生健康、经济和信息化、标准化等主管部门，", .strengthen, "加强", "固体废物污染防治标准的宣传和培训"⟩
theorem rule_309bb9be6370_15 (e : Evidence) :
    review check_309bb9be6370_15 e = .met ↔ fulfilled check_309bb9be6370_15 e :=
  met_iff check_309bb9be6370_15 e
example : tests check_309bb9be6370_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二十五条（节选）　前两款规定的委托人应当督促受托人依照有关法律、法规的规定和合同约定履行污染防治义务，
督促职责核对
-/
def check_309bb9be6370_25 : Rule := ⟨"前两款规定的委托人", .procedure, "督促", "受托人依照有关法律、法规的规定和合同约定履行污染防治义务"⟩
theorem rule_309bb9be6370_25 (e : Evidence) :
    review check_309bb9be6370_25 e = .met ↔ fulfilled check_309bb9be6370_25 e :=
  met_iff check_309bb9be6370_25 e
example : tests check_309bb9be6370_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十七条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的省人民代表大会代表参加。
邀请职责核对
-/
def check_c36d7bfedabb_17 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_c36d7bfedabb_17 (e : Evidence) :
    review check_c36d7bfedabb_17 e = .met ↔ fulfilled check_c36d7bfedabb_17 e :=
  met_iff check_c36d7bfedabb_17 e
example : tests check_c36d7bfedabb_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c36d7bfedabb_19 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c36d7bfedabb_19 (e : Evidence) :
    review check_c36d7bfedabb_19 e = .met ↔ fulfilled check_c36d7bfedabb_19 e :=
  met_iff check_c36d7bfedabb_19 e
example : tests check_c36d7bfedabb_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c36d7bfedabb_38 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c36d7bfedabb_38 (e : Evidence) :
    review check_c36d7bfedabb_38 e = .met ↔ fulfilled check_c36d7bfedabb_38 e :=
  met_iff check_c36d7bfedabb_38 e
example : tests check_c36d7bfedabb_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十二条（节选）　有关单位和个人应当协助做好治理工作。
协助职责核对
-/
def check_ae19cd47572f_32 : Rule := ⟨"有关单位和个人", .assistance, "协助", "做好治理工作"⟩
theorem rule_ae19cd47572f_32 (e : Evidence) :
    review check_ae19cd47572f_32 e = .met ↔ fulfilled check_ae19cd47572f_32 e :=
  met_iff check_ae19cd47572f_32 e
example : tests check_ae19cd47572f_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第七条（节选）　各级人民政府和报刊、广播、电视等新闻媒体，应当加强市容和环境卫生法律、法规以及市容和环境卫生知识的宣传，
加强工作力度核对
-/
def check_6d2c6d399ac6_7 : Rule := ⟨"各级人民政府和报刊、广播、电视等新闻媒体，", .strengthen, "加强", "市容和环境卫生法律、法规以及市容和环境卫生知识的宣传"⟩
theorem rule_6d2c6d399ac6_7 (e : Evidence) :
    review check_6d2c6d399ac6_7 e = .met ↔ fulfilled check_6d2c6d399ac6_7 e :=
  met_iff check_6d2c6d399ac6_7 e
example : tests check_6d2c6d399ac6_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第三十四条（节选）　发生突发公共卫生事件期间，市容环境卫生主管部门应当组织环境卫生专业服务单位，
组织职责核对
-/
def check_6d2c6d399ac6_34 : Rule := ⟨"发生突发公共卫生事件期间，市容环境卫生主管部门", .coordination, "组织", "环境卫生专业服务单位"⟩
theorem rule_6d2c6d399ac6_34 (e : Evidence) :
    review check_6d2c6d399ac6_34 e = .met ↔ fulfilled check_6d2c6d399ac6_34 e :=
  met_iff check_6d2c6d399ac6_34 e
example : tests check_6d2c6d399ac6_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十条（节选）　城市和县人民政府所在地镇的总体城市设计和景观风貌重点管控区的详细城市设计批准前，城市、县人民政府应当组织专家论证，
组织职责核对
-/
def check_13650b78b3d6_10 : Rule := ⟨"城市和县人民政府所在地镇的总体城市设计和景观风貌重点管控区的详细城市设计批准前，城市、县人民政府", .coordination, "组织", "专家论证"⟩
theorem rule_13650b78b3d6_10 (e : Evidence) :
    review check_13650b78b3d6_10 e = .met ↔ fulfilled check_13650b78b3d6_10 e :=
  met_iff check_13650b78b3d6_10 e
example : tests check_13650b78b3d6_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十一条（节选）　纳入城镇社区更新项目库的更新项目，需要对用地性质、容积率、绿地率、建筑高度等规划条件进行变更的，设区的市、县（市、区）人民政府应当组织自然资源、住房城乡建设等部门依法重新核定规划条件。
组织职责核对
-/
def check_a369c3f6ba6e_11 : Rule := ⟨"纳入城镇社区更新项目库的更新项目，需要对用地性质、容积率、绿地率、建筑高度等规划条件进行变更的，设区的市、县（市、区）人民政府", .coordination, "组织", "自然资源、住房城乡建设等部门依法重新核定规划条件"⟩
theorem rule_a369c3f6ba6e_11 (e : Evidence) :
    review check_a369c3f6ba6e_11 e = .met ↔ fulfilled check_a369c3f6ba6e_11 e :=
  met_iff check_a369c3f6ba6e_11 e
example : tests check_a369c3f6ba6e_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十九条（节选）　实施城镇社区片区综合类更新的，应当统筹谋划实施公共服务设施、配套基础设施、居住环境等更新项目，
统筹职责核对
-/
def check_a369c3f6ba6e_19 : Rule := ⟨"实施城镇社区片区综合类更新的，", .coordination, "统筹", "谋划实施公共服务设施、配套基础设施、居住环境等更新项目"⟩
theorem rule_a369c3f6ba6e_19 (e : Evidence) :
    review check_a369c3f6ba6e_19 e = .met ↔ fulfilled check_a369c3f6ba6e_19 e :=
  met_iff check_a369c3f6ba6e_19 e
example : tests check_a369c3f6ba6e_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十一条（节选）　实施配套基础设施更新的，应当加强规划布局，
加强工作力度核对
-/
def check_a369c3f6ba6e_21 : Rule := ⟨"实施配套基础设施更新的，", .strengthen, "加强", "规划布局"⟩
theorem rule_a369c3f6ba6e_21 (e : Evidence) :
    review check_a369c3f6ba6e_21 e = .met ↔ fulfilled check_a369c3f6ba6e_21 e :=
  met_iff check_a369c3f6ba6e_21 e
example : tests check_a369c3f6ba6e_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十二条（节选）　实施居住环境更新的，应当统筹利用绿色空间、滨水空间、慢行系统、边角地、插花地、夹心地等增加社区公园、口袋公园等公共空间，
统筹职责核对
-/
def check_a369c3f6ba6e_22 : Rule := ⟨"实施居住环境更新的，", .coordination, "统筹", "利用绿色空间、滨水空间、慢行系统、边角地、插花地、夹心地等增加社区公园、口袋公园等公共空间"⟩
theorem rule_a369c3f6ba6e_22 (e : Evidence) :
    review check_a369c3f6ba6e_22 e = .met ↔ fulfilled check_a369c3f6ba6e_22 e :=
  met_iff check_a369c3f6ba6e_22 e
example : tests check_a369c3f6ba6e_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十五条（节选）　实施城镇社区更新涉及科技创新型、文化创意型等现代产业集中区域的，应当统筹考虑年轻人的居住、创业、休闲、社交等需求，
统筹职责核对
-/
def check_a369c3f6ba6e_25 : Rule := ⟨"实施城镇社区更新涉及科技创新型、文化创意型等现代产业集中区域的，", .coordination, "统筹", "考虑年轻人的居住、创业、休闲、社交等需求"⟩
theorem rule_a369c3f6ba6e_25 (e : Evidence) :
    review check_a369c3f6ba6e_25 e = .met ↔ fulfilled check_a369c3f6ba6e_25 e :=
  met_iff check_a369c3f6ba6e_25 e
example : tests check_a369c3f6ba6e_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当加强本辖区内大气污染防治工作，
加强工作力度核对
-/
def check_54f0da2e9810_4 : Rule := ⟨"乡镇人民政府、街道办事处", .strengthen, "加强", "本辖区内大气污染防治工作"⟩
theorem rule_54f0da2e9810_4 (e : Evidence) :
    review check_54f0da2e9810_4 e = .met ↔ fulfilled check_54f0da2e9810_4 e :=
  met_iff check_54f0da2e9810_4 e
example : tests check_54f0da2e9810_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十一条（节选）　需要配套建设幼儿园的居民住宅区建设项目，城乡规划主管部门在审查建设项目设计方案前，应当征求教育行政部门的意见。
征求职责核对
-/
def check_0c1cdcfae74b_11 : Rule := ⟨"需要配套建设幼儿园的居民住宅区建设项目，城乡规划主管部门在审查建设项目设计方案前，", .procedure, "征求", "教育行政部门的意见"⟩
theorem rule_0c1cdcfae74b_11 (e : Evidence) :
    review check_0c1cdcfae74b_11 e = .met ↔ fulfilled check_0c1cdcfae74b_11 e :=
  met_iff check_0c1cdcfae74b_11 e
example : tests check_0c1cdcfae74b_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三十八条（节选）　县级人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团应当组织本行政区域内的代表，
组织职责核对
-/
def check_476f77a6b93b_38 : Rule := ⟨"县级人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团", .coordination, "组织", "本行政区域内的代表"⟩
theorem rule_476f77a6b93b_38 (e : Evidence) :
    review check_476f77a6b93b_38 e = .met ↔ fulfilled check_476f77a6b93b_38 e :=
  met_iff check_476f77a6b93b_38 e
example : tests check_476f77a6b93b_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十三条（节选）　广播、电视、报刊、网络等媒体以及公共场所管理者应当加大反电信网络诈骗公益宣传教育力度。
加强工作力度核对
-/
def check_45d0e196758b_13 : Rule := ⟨"广播、电视、报刊、网络等媒体以及公共场所管理者", .strengthen, "加大", "反电信网络诈骗公益宣传教育力度"⟩
theorem rule_45d0e196758b_13 (e : Evidence) :
    review check_45d0e196758b_13 e = .met ↔ fulfilled check_45d0e196758b_13 e :=
  met_iff check_45d0e196758b_13 e
example : tests check_45d0e196758b_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十六条（节选）　工会应当督促企业加强劳动安全卫生管理，
督促职责核对
-/
def check_685ed0246023_16 : Rule := ⟨"工会", .procedure, "督促", "企业加强劳动安全卫生管理"⟩
theorem rule_685ed0246023_16 (e : Evidence) :
    review check_685ed0246023_16 e = .met ↔ fulfilled check_685ed0246023_16 e :=
  met_iff check_685ed0246023_16 e
example : tests check_685ed0246023_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十三条（节选）　工会应当督促企业、事业单位、社会组织依法为职工缴纳养老、失业、医疗、工伤、生育等各类社会保险费用。
督促职责核对
-/
def check_685ed0246023_23 : Rule := ⟨"工会", .procedure, "督促", "企业、事业单位、社会组织依法为职工缴纳养老、失业、医疗、工伤、生育等各类社会保险费用"⟩
theorem rule_685ed0246023_23 (e : Evidence) :
    review check_685ed0246023_23 e = .met ↔ fulfilled check_685ed0246023_23 e :=
  met_iff check_685ed0246023_23 e
example : tests check_685ed0246023_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十五条（节选）　工会应当协助用人单位办好职工集体福利事业，
协助职责核对
-/
def check_685ed0246023_25 : Rule := ⟨"工会", .assistance, "协助", "用人单位办好职工集体福利事业"⟩
theorem rule_685ed0246023_25 (e : Evidence) :
    review check_685ed0246023_25 e = .met ↔ fulfilled check_685ed0246023_25 e :=
  met_iff check_685ed0246023_25 e
example : tests check_685ed0246023_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十七条（节选）　地方总工会、产业工会和乡镇、街道工会应当加强对基层工会服务、监督和工作指导。
加强工作力度核对
-/
def check_685ed0246023_27 : Rule := ⟨"地方总工会、产业工会和乡镇、街道工会", .strengthen, "加强", "对基层工会服务、监督和工作指导"⟩
theorem rule_685ed0246023_27 (e : Evidence) :
    review check_685ed0246023_27 e = .met ↔ fulfilled check_685ed0246023_27 e :=
  met_iff check_685ed0246023_27 e
example : tests check_685ed0246023_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十六条（节选）　因公共利益需要征收工会办公和开展活动的场地、设施等不动产的，作出征收决定的人民政府应当组织对不动产价值依法进行评估，
组织职责核对
-/
def check_685ed0246023_36 : Rule := ⟨"因公共利益需要征收工会办公和开展活动的场地、设施等不动产的，作出征收决定的人民政府", .coordination, "组织", "对不动产价值依法进行评估"⟩
theorem rule_685ed0246023_36 (e : Evidence) :
    review check_685ed0246023_36 e = .met ↔ fulfilled check_685ed0246023_36 e :=
  met_iff check_685ed0246023_36 e
example : tests check_685ed0246023_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十四条（节选）　省、设区的市总工会及省产业工会应当加强同各国地方工会及产业工会组织的友好合作关系。
加强工作力度核对
-/
def check_685ed0246023_44 : Rule := ⟨"省、设区的市总工会及省产业工会", .strengthen, "加强", "同各国地方工会及产业工会组织的友好合作关系"⟩
theorem rule_685ed0246023_44 (e : Evidence) :
    review check_685ed0246023_44 e = .met ↔ fulfilled check_685ed0246023_44 e :=
  met_iff check_685ed0246023_44 e
example : tests check_685ed0246023_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第四十三条（节选）　有关主管机关、单位应当督促被审计单位及时处理审计机关推送的预警信息，
督促职责核对
-/
def check_0c47ceb99515_43 : Rule := ⟨"有关主管机关、单位", .procedure, "督促", "被审计单位及时处理审计机关推送的预警信息"⟩
theorem rule_0c47ceb99515_43 (e : Evidence) :
    review check_0c47ceb99515_43 e = .met ↔ fulfilled check_0c47ceb99515_43 e :=
  met_iff check_0c47ceb99515_43 e
example : tests check_0c47ceb99515_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第六条（节选）　其他成年家庭成员应当协助父母履行家庭教育义务。
协助职责核对
-/
def check_454992841977_6 : Rule := ⟨"其他成年家庭成员", .assistance, "协助", "父母履行家庭教育义务"⟩
theorem rule_454992841977_6 (e : Evidence) :
    review check_454992841977_6 e = .met ↔ fulfilled check_454992841977_6 e :=
  met_iff check_454992841977_6 e
example : tests check_454992841977_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第七条（节选）　父母应当加强自身修养，
加强工作力度核对
-/
def check_454992841977_7 : Rule := ⟨"父母", .strengthen, "加强", "自身修养"⟩
theorem rule_454992841977_7 (e : Evidence) :
    review check_454992841977_7 e = .met ↔ fulfilled check_454992841977_7 e :=
  met_iff check_454992841977_7 e
example : tests check_454992841977_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第九条（节选）　新婚夫妻、孕期夫妻、婴幼儿父母、学生家长，应当参加有关国家机关、人民团体、学校、社会组织、村民委员会、居民委员会开展的公益性家庭教育指导活动，
参加职责核对
-/
def check_454992841977_9 : Rule := ⟨"新婚夫妻、孕期夫妻、婴幼儿父母、学生家长，", .procedure, "参加", "有关国家机关、人民团体、学校、社会组织、村民委员会、居民委员会开展的公益性家庭教育指导活动"⟩
theorem rule_454992841977_9 (e : Evidence) :
    review check_454992841977_9 e = .met ↔ fulfilled check_454992841977_9 e :=
  met_iff check_454992841977_9 e
example : tests check_454992841977_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十二条（节选）　教育主管部门、人力资源社会保障主管部门应当支持高等院校、中等职业学校（含技工学校）开设家政服务相关专业，
支持职责核对
-/
def check_78ffd45f68da_32 : Rule := ⟨"教育主管部门、人力资源社会保障主管部门", .assistance, "支持", "高等院校、中等职业学校（含技工学校）开设家政服务相关专业"⟩
theorem rule_78ffd45f68da_32 (e : Evidence) :
    review check_78ffd45f68da_32 e = .met ↔ fulfilled check_78ffd45f68da_32 e :=
  met_iff check_78ffd45f68da_32 e
example : tests check_78ffd45f68da_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十三条（节选）　经济和信息化、科学技术、商务等部门应当加强家政专业设备和智能产品研发制造企业的培育，
加强工作力度核对
-/
def check_78ffd45f68da_33 : Rule := ⟨"经济和信息化、科学技术、商务等部门", .strengthen, "加强", "家政专业设备和智能产品研发制造企业的培育"⟩
theorem rule_78ffd45f68da_33 (e : Evidence) :
    review check_78ffd45f68da_33 e = .met ↔ fulfilled check_78ffd45f68da_33 e :=
  met_iff check_78ffd45f68da_33 e
example : tests check_78ffd45f68da_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第九条（节选）　工会应当加强对劳务派遣单位和用工单位遵守劳动法律法规，
加强工作力度核对
-/
def check_27b8b8410cb3_9 : Rule := ⟨"工会", .strengthen, "加强", "对劳务派遣单位和用工单位遵守劳动法律法规"⟩
theorem rule_27b8b8410cb3_9 (e : Evidence) :
    review check_27b8b8410cb3_9 e = .met ↔ fulfilled check_27b8b8410cb3_9 e :=
  met_iff check_27b8b8410cb3_9 e
example : tests check_27b8b8410cb3_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第六十四条（节选）　省平安建设组织协调机构应当组织省有关部门建立健全平安浙江指数评价体系，
组织职责核对
-/
def check_444d655d7443_64 : Rule := ⟨"省平安建设组织协调机构", .coordination, "组织", "省有关部门建立健全平安浙江指数评价体系"⟩
theorem rule_444d655d7443_64 (e : Evidence) :
    review check_444d655d7443_64 e = .met ↔ fulfilled check_444d655d7443_64 e :=
  met_iff check_444d655d7443_64 e
example : tests check_444d655d7443_64 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第七条（节选）　精神文明建设指导机构、民政部门应当组织国家机关、团体、企业事业单位和其他组织做好志愿服务宣传工作。
组织职责核对
-/
def check_9333a2f21fd9_7 : Rule := ⟨"精神文明建设指导机构、民政部门", .coordination, "组织", "国家机关、团体、企业事业单位和其他组织做好志愿服务宣传工作"⟩
theorem rule_9333a2f21fd9_7 (e : Evidence) :
    review check_9333a2f21fd9_7 e = .met ↔ fulfilled check_9333a2f21fd9_7 e :=
  met_iff check_9333a2f21fd9_7 e
example : tests check_9333a2f21fd9_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十六条（节选）　因自然灾害造成一定区域内成片房屋受损，且房屋需要继续使用的，设区的市、县（市、区）人民政府应当组织有关部门委托房屋安全鉴定机构进行房屋安全鉴定。
组织职责核对
-/
def check_3386188d33d6_16 : Rule := ⟨"因自然灾害造成一定区域内成片房屋受损，且房屋需要继续使用的，设区的市、县（市、区）人民政府", .coordination, "组织", "有关部门委托房屋安全鉴定机构进行房屋安全鉴定"⟩
theorem rule_3386188d33d6_16 (e : Evidence) :
    review check_3386188d33d6_16 e = .met ↔ fulfilled check_3386188d33d6_16 e :=
  met_iff check_3386188d33d6_16 e
example : tests check_3386188d33d6_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十九条（节选）　县级以上人民政府、有关部门和广播、电视、报刊、网站等媒体，应当加强对长三角一卡通政策措施、应用场景和使用方式等的宣传，
加强工作力度核对
-/
def check_5b730631ccdc_19 : Rule := ⟨"县级以上人民政府、有关部门和广播、电视、报刊、网站等媒体，", .strengthen, "加强", "对长三角一卡通政策措施、应用场景和使用方式等的宣传"⟩
theorem rule_5b730631ccdc_19 (e : Evidence) :
    review check_5b730631ccdc_19 e = .met ↔ fulfilled check_5b730631ccdc_19 e :=
  met_iff check_5b730631ccdc_19 e
example : tests check_5b730631ccdc_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第九条（节选）　县级以上人民政府文物、文化、教育、科技、规划、建设、新闻出版、广播电视等有关行政部门和媒体，应当加强对文物保护法律法规和历史文化遗产保护的宣传教育工作，
加强工作力度核对
-/
def check_50e39c7537f2_9 : Rule := ⟨"县级以上人民政府文物、文化、教育、科技、规划、建设、新闻出版、广播电视等有关行政部门和媒体，", .strengthen, "加强", "对文物保护法律法规和历史文化遗产保护的宣传教育工作"⟩
theorem rule_50e39c7537f2_9 (e : Evidence) :
    review check_50e39c7537f2_9 e = .met ↔ fulfilled check_50e39c7537f2_9 e :=
  met_iff check_50e39c7537f2_9 e
example : tests check_50e39c7537f2_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十五条（节选）　有关单位和个人应当协助无线电管理机构做好排查工作。
协助职责核对
-/
def check_733d5bc98035_15 : Rule := ⟨"有关单位和个人", .assistance, "协助", "无线电管理机构做好排查工作"⟩
theorem rule_733d5bc98035_15 (e : Evidence) :
    review check_733d5bc98035_15 e = .met ↔ fulfilled check_733d5bc98035_15 e :=
  met_iff check_733d5bc98035_15 e
example : tests check_733d5bc98035_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十八条（节选）　国家机关、国有企事业单位等应当支持无线电管理技术设施建设，
支持职责核对
-/
def check_733d5bc98035_18 : Rule := ⟨"国家机关、国有企事业单位等", .assistance, "支持", "无线电管理技术设施建设"⟩
theorem rule_733d5bc98035_18 (e : Evidence) :
    review check_733d5bc98035_18 e = .met ↔ fulfilled check_733d5bc98035_18 e :=
  met_iff check_733d5bc98035_18 e
example : tests check_733d5bc98035_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第四十五条（节选）　县级以上人民政府标准化主管部门和其他有关主管部门，应当组织开展标准化试点示范项目建设，
组织开展职责核对
-/
def check_93dc882ded32_45 : Rule := ⟨"县级以上人民政府标准化主管部门和其他有关主管部门，", .combined, "组织开展", "标准化试点示范项目建设"⟩
theorem rule_93dc882ded32_45 (e : Evidence) :
    review check_93dc882ded32_45 e = .met ↔ fulfilled check_93dc882ded32_45 e :=
  met_iff check_93dc882ded32_45 e
example : tests check_93dc882ded32_45 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第十三条（节选）　国家档案馆应当加强业务能力建设，
加强工作力度核对
-/
def check_d499ecdbddb1_13 : Rule := ⟨"国家档案馆", .strengthen, "加强", "业务能力建设"⟩
theorem rule_d499ecdbddb1_13 (e : Evidence) :
    review check_d499ecdbddb1_13 e = .met ↔ fulfilled check_d499ecdbddb1_13 e :=
  met_iff check_d499ecdbddb1_13 e
example : tests check_d499ecdbddb1_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第八条（节选）　新闻媒体应当加强对民生实事项目人大代表票决制工作的宣传报道，
加强工作力度核对
-/
def check_c7aa86c76a68_8 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对民生实事项目人大代表票决制工作的宣传报道"⟩
theorem rule_c7aa86c76a68_8 (e : Evidence) :
    review check_c7aa86c76a68_8 e = .met ↔ fulfilled check_c7aa86c76a68_8 e :=
  met_iff check_c7aa86c76a68_8 e
example : tests check_c7aa86c76a68_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十一条（节选）　设区的市、县（市、区）、乡镇人民政府对各方面提出的民生实事建议项目，应当组织逐项筛选、论证，
组织职责核对
-/
def check_c7aa86c76a68_11 : Rule := ⟨"设区的市、县（市、区）、乡镇人民政府对各方面提出的民生实事建议项目，", .coordination, "组织", "逐项筛选、论证"⟩
theorem rule_c7aa86c76a68_11 (e : Evidence) :
    review check_c7aa86c76a68_11 e = .met ↔ fulfilled check_c7aa86c76a68_11 e :=
  met_iff check_c7aa86c76a68_11 e
example : tests check_c7aa86c76a68_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十五条（节选）　市场监督管理部门、司法机关等应当加强知识产权领域的区域和部门协作，
加强工作力度核对
-/
def check_e1daa62f07b2_35 : Rule := ⟨"市场监督管理部门、司法机关等", .strengthen, "加强", "知识产权领域的区域和部门协作"⟩
theorem rule_e1daa62f07b2_35 (e : Evidence) :
    review check_e1daa62f07b2_35 e = .met ↔ fulfilled check_e1daa62f07b2_35 e :=
  met_iff check_e1daa62f07b2_35 e
example : tests check_e1daa62f07b2_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十八条（节选）　新闻媒体应当加强对民营企业合法经营活动和履行社会责任情况的宣传，
加强工作力度核对
-/
def check_e1daa62f07b2_38 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对民营企业合法经营活动和履行社会责任情况的宣传"⟩
theorem rule_e1daa62f07b2_38 (e : Evidence) :
    review check_e1daa62f07b2_38 e = .met ↔ fulfilled check_e1daa62f07b2_38 e :=
  met_iff check_e1daa62f07b2_38 e
example : tests check_e1daa62f07b2_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第七条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当组织开展水上交通安全法律、法规、规章以及安全知识、应急技能的宣传、教育活动，
组织开展职责核对
-/
def check_b99909327e05_7 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", .combined, "组织开展", "水上交通安全法律、法规、规章以及安全知识、应急技能的宣传、教育活动"⟩
theorem rule_b99909327e05_7 (e : Evidence) :
    review check_b99909327e05_7 e = .met ↔ fulfilled check_b99909327e05_7 e :=
  met_iff check_b99909327e05_7 e
example : tests check_b99909327e05_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十五条（节选）　河湖临水边界线内的不稳定利用耕地，设区的市、县（市、区）人民政府应当组织逐步退出；
组织职责核对
-/
def check_0f4c5c2f849f_35 : Rule := ⟨"河湖临水边界线内的不稳定利用耕地，设区的市、县（市、区）人民政府", .coordination, "组织", "逐步退出"⟩
theorem rule_0f4c5c2f849f_35 (e : Evidence) :
    review check_0f4c5c2f849f_35 e = .met ↔ fulfilled check_0f4c5c2f849f_35 e :=
  met_iff check_0f4c5c2f849f_35 e
example : tests check_0f4c5c2f849f_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第四十二条（节选）　对具有航运功能的河湖，县级以上人民政府及其有关部门应当加强河湖综合立体交通体系建设，
加强工作力度核对
-/
def check_0f4c5c2f849f_42 : Rule := ⟨"对具有航运功能的河湖，县级以上人民政府及其有关部门", .strengthen, "加强", "河湖综合立体交通体系建设"⟩
theorem rule_0f4c5c2f849f_42 (e : Evidence) :
    review check_0f4c5c2f849f_42 e = .met ↔ fulfilled check_0f4c5c2f849f_42 e :=
  met_iff check_0f4c5c2f849f_42 e
example : tests check_0f4c5c2f849f_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第五条（节选）　有关机关、单位和个人应当支持法律援助机构和法律援助人员开展法律援助工作。
支持职责核对
-/
def check_8bd008931384_5 : Rule := ⟨"有关机关、单位和个人", .assistance, "支持", "法律援助机构和法律援助人员开展法律援助工作"⟩
theorem rule_8bd008931384_5 (e : Evidence) :
    review check_8bd008931384_5 e = .met ↔ fulfilled check_8bd008931384_5 e :=
  met_iff check_8bd008931384_5 e
example : tests check_8bd008931384_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十七条（节选）　港区内新建建筑物、构筑物，自然资源主管部门在核发建设项目选址意见书、建设用地规划许可证前，应当征求所在地港口主管部门意见。
征求职责核对
-/
def check_8c2858cb0fb8_17 : Rule := ⟨"港区内新建建筑物、构筑物，自然资源主管部门在核发建设项目选址意见书、建设用地规划许可证前，", .procedure, "征求", "所在地港口主管部门意见"⟩
theorem rule_8c2858cb0fb8_17 (e : Evidence) :
    review check_8c2858cb0fb8_17 e = .met ↔ fulfilled check_8c2858cb0fb8_17 e :=
  met_iff check_8c2858cb0fb8_17 e
example : tests check_8c2858cb0fb8_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第七条（节选）　物业管理区域的划分，应当征求居民委员会的意见。
征求职责核对
-/
def check_5c9164b4ade8_7 : Rule := ⟨"物业管理区域的划分，", .procedure, "征求", "居民委员会的意见"⟩
theorem rule_5c9164b4ade8_7 (e : Evidence) :
    review check_5c9164b4ade8_7 e = .met ↔ fulfilled check_5c9164b4ade8_7 e :=
  met_iff check_5c9164b4ade8_7 e
example : tests check_5c9164b4ade8_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五十六条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门，应当加强对其工作人员有关生态环境保护法律法规、政策规定和业务技能的培训，
加强工作力度核对
-/
def check_2f965052cd82_56 : Rule := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", .strengthen, "加强", "对其工作人员有关生态环境保护法律法规、政策规定和业务技能的培训"⟩
theorem rule_2f965052cd82_56 (e : Evidence) :
    review check_2f965052cd82_56 e = .met ↔ fulfilled check_2f965052cd82_56 e :=
  met_iff check_2f965052cd82_56 e
example : tests check_2f965052cd82_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第六条（节选）　机关、企业事业单位和社会组织等应当加强对本单位人员电动自行车道路交通、消防安全法律、法规和安全常识的宣传，
加强工作力度核对
-/
def check_a30362540735_6 : Rule := ⟨"机关、企业事业单位和社会组织等", .strengthen, "加强", "对本单位人员电动自行车道路交通、消防安全法律、法规和安全常识的宣传"⟩
theorem rule_a30362540735_6 (e : Evidence) :
    review check_a30362540735_6 e = .met ↔ fulfilled check_a30362540735_6 e :=
  met_iff check_a30362540735_6 e
example : tests check_a30362540735_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第十三条（节选）　省人民政府和有关设区的市、县（市、区）人民政府应当支持高等学校加强重点基础学科建设和基础研究人才培养，
支持职责核对
-/
def check_84498656d85e_13 : Rule := ⟨"省人民政府和有关设区的市、县（市、区）人民政府", .assistance, "支持", "高等学校加强重点基础学科建设和基础研究人才培养"⟩
theorem rule_84498656d85e_13 (e : Evidence) :
    review check_84498656d85e_13 e = .met ↔ fulfilled check_84498656d85e_13 e :=
  met_iff check_84498656d85e_13 e
example : tests check_84498656d85e_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第二十九条（节选）　发展改革、经济和信息化、科学技术等部门应当支持企业创新产学研用合作模式，
支持职责核对
-/
def check_84498656d85e_29 : Rule := ⟨"发展改革、经济和信息化、科学技术等部门", .assistance, "支持", "企业创新产学研用合作模式"⟩
theorem rule_84498656d85e_29 (e : Evidence) :
    review check_84498656d85e_29 e = .met ↔ fulfilled check_84498656d85e_29 e :=
  met_iff check_84498656d85e_29 e
example : tests check_84498656d85e_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第六条（节选）　省红十字会应当推动建立与长三角地区及其他省份红十字工作协调机制，
推动职责核对
-/
def check_2f95ac4c9517_6 : Rule := ⟨"省红十字会", .promotion, "推动", "建立与长三角地区及其他省份红十字工作协调机制"⟩
theorem rule_2f95ac4c9517_6 (e : Evidence) :
    review check_2f95ac4c9517_6 e = .met ↔ fulfilled check_2f95ac4c9517_6 e :=
  met_iff check_2f95ac4c9517_6 e
example : tests check_2f95ac4c9517_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第八条（节选）　县级以上红十字会应当加强对红十字会基层组织的工作指导。
加强工作力度核对
-/
def check_2f95ac4c9517_8 : Rule := ⟨"县级以上红十字会", .strengthen, "加强", "对红十字会基层组织的工作指导"⟩
theorem rule_2f95ac4c9517_8 (e : Evidence) :
    review check_2f95ac4c9517_8 e = .met ↔ fulfilled check_2f95ac4c9517_8 e :=
  met_iff check_2f95ac4c9517_8 e
example : tests check_2f95ac4c9517_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十七条（节选）　县级以上红十字会应当组织开展遗体和人体器官（组织）捐献宣传动员、意愿登记、捐献见证、缅怀纪念和人道关怀等工作，
组织开展职责核对
-/
def check_2f95ac4c9517_17 : Rule := ⟨"县级以上红十字会", .combined, "组织开展", "遗体和人体器官（组织）捐献宣传动员、意愿登记、捐献见证、缅怀纪念和人道关怀等工作"⟩
theorem rule_2f95ac4c9517_17 (e : Evidence) :
    review check_2f95ac4c9517_17 e = .met ↔ fulfilled check_2f95ac4c9517_17 e :=
  met_iff check_2f95ac4c9517_17 e
example : tests check_2f95ac4c9517_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第二十二条（节选）　红十字会应当加强文化传播阵地建设，
加强工作力度核对
-/
def check_2f95ac4c9517_22 : Rule := ⟨"红十字会", .strengthen, "加强", "文化传播阵地建设"⟩
theorem rule_2f95ac4c9517_22 (e : Evidence) :
    review check_2f95ac4c9517_22 e = .met ↔ fulfilled check_2f95ac4c9517_22 e :=
  met_iff check_2f95ac4c9517_22 e
example : tests check_2f95ac4c9517_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十条（节选）　城镇开发边界内新建民用建筑，应当推进土地节约集约利用，
推进职责核对
-/
def check_1084ab218d70_30 : Rule := ⟨"城镇开发边界内新建民用建筑，", .promotion, "推进", "土地节约集约利用"⟩
theorem rule_1084ab218d70_30 (e : Evidence) :
    review check_1084ab218d70_30 e = .met ↔ fulfilled check_1084ab218d70_30 e :=
  met_iff check_1084ab218d70_30 e
example : tests check_1084ab218d70_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、红十字会、计划生育协会、艾滋病防治协会等团体应当协助各级人民政府开展艾滋病防治工作。
协助职责核对
-/
def check_c27d52a2c860_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会、红十字会、计划生育协会、艾滋病防治协会等团体", .assistance, "协助", "各级人民政府开展艾滋病防治工作"⟩
theorem rule_c27d52a2c860_6 (e : Evidence) :
    review check_c27d52a2c860_6 e = .met ↔ fulfilled check_c27d52a2c860_6 e :=
  met_iff check_c27d52a2c860_6 e
example : tests check_c27d52a2c860_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第八条（节选）　人大街道工委应当加强自身建设，
加强工作力度核对
-/
def check_ce53aa3e66e1_8 : Rule := ⟨"人大街道工委", .strengthen, "加强", "自身建设"⟩
theorem rule_ce53aa3e66e1_8 (e : Evidence) :
    review check_ce53aa3e66e1_8 e = .met ↔ fulfilled check_ce53aa3e66e1_8 e :=
  met_iff check_ce53aa3e66e1_8 e
example : tests check_ce53aa3e66e1_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十四条（节选）　各级人民政府及其有关部门对钱塘江河道管理范围内具有历史、文化、科学价值的古海塘、灌溉工程、闸坝等水利工程，应当加强研究、管理和保护，
加强工作力度核对
-/
def check_8361e885f9b8_14 : Rule := ⟨"各级人民政府及其有关部门对钱塘江河道管理范围内具有历史、文化、科学价值的古海塘、灌溉工程、闸坝等水利工程，", .strengthen, "加强", "研究、管理和保护"⟩
theorem rule_8361e885f9b8_14 (e : Evidence) :
    review check_8361e885f9b8_14 e = .met ↔ fulfilled check_8361e885f9b8_14 e :=
  met_iff check_8361e885f9b8_14 e
example : tests check_8361e885f9b8_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第九条（节选）　铁路沿线各级人民政府及其有关部门、铁路监督管理机构和铁路运输企业，应当加强铁路安全宣传教育，
加强工作力度核对
-/
def check_e87d283d2616_9 : Rule := ⟨"铁路沿线各级人民政府及其有关部门、铁路监督管理机构和铁路运输企业，", .strengthen, "加强", "铁路安全宣传教育"⟩
theorem rule_e87d283d2616_9 (e : Evidence) :
    review check_e87d283d2616_9 e = .met ↔ fulfilled check_e87d283d2616_9 e :=
  met_iff check_e87d283d2616_9 e
example : tests check_e87d283d2616_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十九条（节选）　穿跨越道路、轨道交通、河（航）道、管廊管线等设施的铁路建设项目，其初步设计方案应当征求相关设施管理单位的意见。
征求职责核对
-/
def check_e87d283d2616_19 : Rule := ⟨"穿跨越道路、轨道交通、河（航）道、管廊管线等设施的铁路建设项目，其初步设计方案", .procedure, "征求", "相关设施管理单位的意见"⟩
theorem rule_e87d283d2616_19 (e : Evidence) :
    review check_e87d283d2616_19 e = .met ↔ fulfilled check_e87d283d2616_19 e :=
  met_iff check_e87d283d2616_19 e
example : tests check_e87d283d2616_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十七条（节选）　省交通运输主管部门应当加强指导和督促。
加强工作力度核对
-/
def check_e87d283d2616_27 : Rule := ⟨"省交通运输主管部门", .strengthen, "加强", "指导和督促"⟩
theorem rule_e87d283d2616_27 (e : Evidence) :
    review check_e87d283d2616_27 e = .met ↔ fulfilled check_e87d283d2616_27 e :=
  met_iff check_e87d283d2616_27 e
example : tests check_e87d283d2616_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十一条（节选）　县级以上人民政府及文化行政部门在编制非物质文化遗产保护规划、评审非物质文化遗产项目、认定非物质文化遗产代表性传承人和代表性传承单位等工作中，应当听取专家的意见和建议。
听取职责核对
-/
def check_27d97e437ab1_11 : Rule := ⟨"县级以上人民政府及文化行政部门在编制非物质文化遗产保护规划、评审非物质文化遗产项目、认定非物质文化遗产代表性传承人和代表性传承单位等工作中，", .procedure, "听取", "专家的意见和建议"⟩
theorem rule_27d97e437ab1_11 (e : Evidence) :
    review check_27d97e437ab1_11 e = .met ↔ fulfilled check_27d97e437ab1_11 e :=
  met_iff check_27d97e437ab1_11 e
example : tests check_27d97e437ab1_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二十四条（节选）　乡（镇）人民代表大会主席团应当组织本级人民代表大会代表，
组织职责核对
-/
def check_010f64d20836_24 : Rule := ⟨"乡（镇）人民代表大会主席团", .coordination, "组织", "本级人民代表大会代表"⟩
theorem rule_010f64d20836_24 (e : Evidence) :
    review check_010f64d20836_24 e = .met ↔ fulfilled check_010f64d20836_24 e :=
  met_iff check_010f64d20836_24 e
example : tests check_010f64d20836_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十五条（节选）　风景名胜区详细规划涉及其编制范围内的村庄的内容，应当听取村民意见，
听取职责核对
-/
def check_5e3d94522811_15 : Rule := ⟨"风景名胜区详细规划涉及其编制范围内的村庄的内容，", .procedure, "听取", "村民意见"⟩
theorem rule_5e3d94522811_15 (e : Evidence) :
    review check_5e3d94522811_15 e = .met ↔ fulfilled check_5e3d94522811_15 e :=
  met_iff check_5e3d94522811_15 e
example : tests check_5e3d94522811_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十条（节选）　风景名胜区总体规划的规划期届满前两年，规划的组织编制机关应当组织有关部门和专家对规划进行评估，
组织职责核对
-/
def check_5e3d94522811_20 : Rule := ⟨"风景名胜区总体规划的规划期届满前两年，规划的组织编制机关", .coordination, "组织", "有关部门和专家对规划进行评估"⟩
theorem rule_5e3d94522811_20 (e : Evidence) :
    review check_5e3d94522811_20 e = .met ↔ fulfilled check_5e3d94522811_20 e :=
  met_iff check_5e3d94522811_20 e
example : tests check_5e3d94522811_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第四条（节选）　村（居）民委员会应当协助有关部门和乡镇人民政府、街道办事处做好食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理工作，
协助职责核对
-/
def check_e8f2963ffbec_4 : Rule := ⟨"村（居）民委员会", .assistance, "协助", "有关部门和乡镇人民政府、街道办事处做好食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理工作"⟩
theorem rule_e8f2963ffbec_4 (e : Evidence) :
    review check_e8f2963ffbec_4 e = .met ↔ fulfilled check_e8f2963ffbec_4 e :=
  met_iff check_e8f2963ffbec_4 e
example : tests check_e8f2963ffbec_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十八条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处应当加强方便可及的健身中心、绿道、公园、广场等全民健身、休闲娱乐场馆设施的建设和维护。
加强工作力度核对
-/
def check_968e59c30dc9_48 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处", .strengthen, "加强", "方便可及的健身中心、绿道、公园、广场等全民健身、休闲娱乐场馆设施的建设和维护"⟩
theorem rule_968e59c30dc9_48 (e : Evidence) :
    review check_968e59c30dc9_48 e = .met ↔ fulfilled check_968e59c30dc9_48 e :=
  met_iff check_968e59c30dc9_48 e
example : tests check_968e59c30dc9_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十九条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处应当加强农村公路建设，
加强工作力度核对
-/
def check_968e59c30dc9_49 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处", .strengthen, "加强", "农村公路建设"⟩
theorem rule_968e59c30dc9_49 (e : Evidence) :
    review check_968e59c30dc9_49 e = .met ↔ fulfilled check_968e59c30dc9_49 e :=
  met_iff check_968e59c30dc9_49 e
example : tests check_968e59c30dc9_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第六十三条（节选）　示范区建设应当推进治理体系和治理能力现代化，
推进职责核对
-/
def check_968e59c30dc9_63 : Rule := ⟨"示范区建设", .promotion, "推进", "治理体系和治理能力现代化"⟩
theorem rule_968e59c30dc9_63 (e : Evidence) :
    review check_968e59c30dc9_63 e = .met ↔ fulfilled check_968e59c30dc9_63 e :=
  met_iff check_968e59c30dc9_63 e
example : tests check_968e59c30dc9_63 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
