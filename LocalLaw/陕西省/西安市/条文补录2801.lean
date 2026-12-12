import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十七条（节选）　中等职业教育机构，应当加强生产实习基地建设，
加强工作力度核对
-/
def check_ab9b3469abc2_27 : Rule := ⟨"中等职业教育机构，", .strengthen, "加强", "生产实习基地建设"⟩
theorem rule_ab9b3469abc2_27 (e : Evidence) :
    review check_ab9b3469abc2_27 e = .met ↔ fulfilled check_ab9b3469abc2_27 e :=
  met_iff check_ab9b3469abc2_27 e
example : tests check_ab9b3469abc2_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四条（节选）　市、区县人民政府及其有关部门，应当支持企业开展民主管理活动，
支持职责核对
-/
def check_fbb1087d55a0_4 : Rule := ⟨"市、区县人民政府及其有关部门，", .assistance, "支持", "企业开展民主管理活动"⟩
theorem rule_fbb1087d55a0_4 (e : Evidence) :
    review check_fbb1087d55a0_4 e = .met ↔ fulfilled check_fbb1087d55a0_4 e :=
  met_iff check_fbb1087d55a0_4 e
example : tests check_fbb1087d55a0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十六条（节选）　管理中心应当加强内部制度建设，
加强工作力度核对
-/
def check_aa3fb0c3dd9d_36 : Rule := ⟨"管理中心", .strengthen, "加强", "内部制度建设"⟩
theorem rule_aa3fb0c3dd9d_36 (e : Evidence) :
    review check_aa3fb0c3dd9d_36 e = .met ↔ fulfilled check_aa3fb0c3dd9d_36 e :=
  met_iff check_aa3fb0c3dd9d_36 e
example : tests check_aa3fb0c3dd9d_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第十八条（节选）　市、区县人民政府应当推动公共建筑和其他公共场所方便老年人活动的无障碍设施建设。
推动职责核对
-/
def check_9d9c457ca49c_18 : Rule := ⟨"市、区县人民政府", .promotion, "推动", "公共建筑和其他公共场所方便老年人活动的无障碍设施建设"⟩
theorem rule_9d9c457ca49c_18 (e : Evidence) :
    review check_9d9c457ca49c_18 e = .met ↔ fulfilled check_9d9c457ca49c_18 e :=
  met_iff check_9d9c457ca49c_18 e
example : tests check_9d9c457ca49c_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十三条（节选）　市、区县人民政府及卫生健康、民政等部门应当推进医疗卫生与养老服务融合发展，
推进职责核对
-/
def check_9d9c457ca49c_43 : Rule := ⟨"市、区县人民政府及卫生健康、民政等部门", .promotion, "推进", "医疗卫生与养老服务融合发展"⟩
theorem rule_9d9c457ca49c_43 (e : Evidence) :
    review check_9d9c457ca49c_43 e = .met ↔ fulfilled check_9d9c457ca49c_43 e :=
  met_iff check_9d9c457ca49c_43 e
example : tests check_9d9c457ca49c_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第八条（节选）　市、区县人民政府应当鼓励支持各类科技创新主体开展地下水高效利用、涵养保护、污染防治等方面的科学研究、技术推广和应用工作。
鼓励职责核对
-/
def check_c565a1d273ee_8 : Rule := ⟨"市、区县人民政府", .promotion, "鼓励", "支持各类科技创新主体开展地下水高效利用、涵养保护、污染防治等方面的科学研究、技术推广和应用工作"⟩
theorem rule_c565a1d273ee_8 (e : Evidence) :
    review check_c565a1d273ee_8 e = .met ↔ fulfilled check_c565a1d273ee_8 e :=
  met_iff check_c565a1d273ee_8 e
example : tests check_c565a1d273ee_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十六条（节选）　对涉及改革发展稳定大局、关系人民群众切身利益的，还应当组织开展社会稳定风险评估。
组织开展职责核对
-/
def check_3c64ec771c33_16 : Rule := ⟨"对涉及改革发展稳定大局、关系人民群众切身利益的，还", .combined, "组织开展", "社会稳定风险评估"⟩
theorem rule_3c64ec771c33_16 (e : Evidence) :
    review check_3c64ec771c33_16 e = .met ↔ fulfilled check_3c64ec771c33_16 e :=
  met_iff check_3c64ec771c33_16 e
example : tests check_3c64ec771c33_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3c64ec771c33_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3c64ec771c33_22 (e : Evidence) :
    review check_3c64ec771c33_22 e = .met ↔ fulfilled check_3c64ec771c33_22 e :=
  met_iff check_3c64ec771c33_22 e
example : tests check_3c64ec771c33_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3c64ec771c33_37 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3c64ec771c33_37 (e : Evidence) :
    review check_3c64ec771c33_37 e = .met ↔ fulfilled check_3c64ec771c33_37 e :=
  met_iff check_3c64ec771c33_37 e
example : tests check_3c64ec771c33_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十条（节选）　各级人民政府及其所属城市管理部门，应当加强科学知识宣传，
加强工作力度核对
-/
def check_1ea097c8c981_10 : Rule := ⟨"各级人民政府及其所属城市管理部门，", .strengthen, "加强", "科学知识宣传"⟩
theorem rule_1ea097c8c981_10 (e : Evidence) :
    review check_1ea097c8c981_10 e = .met ↔ fulfilled check_1ea097c8c981_10 e :=
  met_iff check_1ea097c8c981_10 e
example : tests check_1ea097c8c981_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十六条（节选）　城市污水处理和再生水经营单位，应当加强对设施的管理和维护，
加强工作力度核对
-/
def check_c71cad8116bb_36 : Rule := ⟨"城市污水处理和再生水经营单位，", .strengthen, "加强", "对设施的管理和维护"⟩
theorem rule_c71cad8116bb_36 (e : Evidence) :
    review check_c71cad8116bb_36 e = .met ↔ fulfilled check_c71cad8116bb_36 e :=
  met_iff check_c71cad8116bb_36 e
example : tests check_c71cad8116bb_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十八条（节选）　城管执法部门履行城市管理职责时，应当听取社会公众的意见，
听取职责核对
-/
def check_48651fa8bb4e_28 : Rule := ⟨"城管执法部门履行城市管理职责时，", .procedure, "听取", "社会公众的意见"⟩
theorem rule_48651fa8bb4e_28 (e : Evidence) :
    review check_48651fa8bb4e_28 e = .met ↔ fulfilled check_48651fa8bb4e_28 e :=
  met_iff check_48651fa8bb4e_28 e
example : tests check_48651fa8bb4e_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第六条（节选）　机关、学校、企事业单位、社区及其他组织和新闻媒体应当加强对城市绿化的宣传教育，
加强工作力度核对
-/
def check_b6800c02fabb_6 : Rule := ⟨"机关、学校、企事业单位、社区及其他组织和新闻媒体", .strengthen, "加强", "对城市绿化的宣传教育"⟩
theorem rule_b6800c02fabb_6 (e : Evidence) :
    review check_b6800c02fabb_6 e = .met ↔ fulfilled check_b6800c02fabb_6 e :=
  met_iff check_b6800c02fabb_6 e
example : tests check_b6800c02fabb_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十三条（节选）　企业工会应当支持企业合法的生产、经营和管理，
支持职责核对
-/
def check_8c883f548e4a_23 : Rule := ⟨"企业工会", .assistance, "支持", "企业合法的生产、经营和管理"⟩
theorem rule_8c883f548e4a_23 (e : Evidence) :
    review check_8c883f548e4a_23 e = .met ↔ fulfilled check_8c883f548e4a_23 e :=
  met_iff check_8c883f548e4a_23 e
example : tests check_8c883f548e4a_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十五条（节选）　企业工会应当协同企业丰富职工的文化生活，
协同职责核对
-/
def check_8c883f548e4a_25 : Rule := ⟨"企业工会", .coordination, "协同", "企业丰富职工的文化生活"⟩
theorem rule_8c883f548e4a_25 (e : Evidence) :
    review check_8c883f548e4a_25 e = .met ↔ fulfilled check_8c883f548e4a_25 e :=
  met_iff check_8c883f548e4a_25 e
example : tests check_8c883f548e4a_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十六条（节选）　企业工会应当协助企业办好职工集体福利事业，
协助职责核对
-/
def check_8c883f548e4a_26 : Rule := ⟨"企业工会", .assistance, "协助", "企业办好职工集体福利事业"⟩
theorem rule_8c883f548e4a_26 (e : Evidence) :
    review check_8c883f548e4a_26 e = .met ↔ fulfilled check_8c883f548e4a_26 e :=
  met_iff check_8c883f548e4a_26 e
example : tests check_8c883f548e4a_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十五条（节选）　有关主管部门应当督促专业经营单位加强检查，
督促职责核对
-/
def check_077758eb21d3_15 : Rule := ⟨"有关主管部门", .procedure, "督促", "专业经营单位加强检查"⟩
theorem rule_077758eb21d3_15 (e : Evidence) :
    review check_077758eb21d3_15 e = .met ↔ fulfilled check_077758eb21d3_15 e :=
  met_iff check_077758eb21d3_15 e
example : tests check_077758eb21d3_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十五条（节选）　新区建设与旧城区改建，应当统筹安排建设排水设施和雨水收集利用设施，
统筹职责核对
-/
def check_138cc67b1861_35 : Rule := ⟨"新区建设与旧城区改建，", .coordination, "统筹", "安排建设排水设施和雨水收集利用设施"⟩
theorem rule_138cc67b1861_35 (e : Evidence) :
    review check_138cc67b1861_35 e = .met ↔ fulfilled check_138cc67b1861_35 e :=
  met_iff check_138cc67b1861_35 e
example : tests check_138cc67b1861_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六条（节选）　镇人民政府、街道办事处应当协助有关部门做好本区域旅游产业发展、旅游安全监管、旅游环境秩序维护和文明旅游宣传等工作。
协助职责核对
-/
def check_14146639e4df_6 : Rule := ⟨"镇人民政府、街道办事处", .assistance, "协助", "有关部门做好本区域旅游产业发展、旅游安全监管、旅游环境秩序维护和文明旅游宣传等工作"⟩
theorem rule_14146639e4df_6 (e : Evidence) :
    review check_14146639e4df_6 e = .met ↔ fulfilled check_14146639e4df_6 e :=
  met_iff check_14146639e4df_6 e
example : tests check_14146639e4df_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十一条（节选）　发展乡村旅游应当加强规划引导，
加强工作力度核对
-/
def check_14146639e4df_51 : Rule := ⟨"发展乡村旅游", .strengthen, "加强", "规划引导"⟩
theorem rule_14146639e4df_51 (e : Evidence) :
    review check_14146639e4df_51 e = .met ↔ fulfilled check_14146639e4df_51 e :=
  met_iff check_14146639e4df_51 e
example : tests check_14146639e4df_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十六条（节选）　区县人民政府和开发区管理委员会，镇人民政府、街道办事处应当加强乡村旅游公共厕所、垃圾收集处理、污水处理等环境卫生基础设施建设。
加强工作力度核对
-/
def check_14146639e4df_56 : Rule := ⟨"区县人民政府和开发区管理委员会，镇人民政府、街道办事处", .strengthen, "加强", "乡村旅游公共厕所、垃圾收集处理、污水处理等环境卫生基础设施建设"⟩
theorem rule_14146639e4df_56 (e : Evidence) :
    review check_14146639e4df_56 e = .met ↔ fulfilled check_14146639e4df_56 e :=
  met_iff check_14146639e4df_56 e
example : tests check_14146639e4df_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十九条（节选）　交通、住建、城管、水行政、工信等部门应当督促本行业使用符合国家规定排放标准的非道路移动机械，
督促职责核对
-/
def check_ae33cec9d551_39 : Rule := ⟨"交通、住建、城管、水行政、工信等部门", .procedure, "督促", "本行业使用符合国家规定排放标准的非道路移动机械"⟩
theorem rule_ae33cec9d551_39 (e : Evidence) :
    review check_ae33cec9d551_39 e = .met ↔ fulfilled check_ae33cec9d551_39 e :=
  met_iff check_ae33cec9d551_39 e
example : tests check_ae33cec9d551_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十条（节选）　镇人民政府、街道办事处应当加强村民住宅建设的监督管理，
加强工作力度核对
-/
def check_d93acc19c5bc_30 : Rule := ⟨"镇人民政府、街道办事处", .strengthen, "加强", "村民住宅建设的监督管理"⟩
theorem rule_d93acc19c5bc_30 (e : Evidence) :
    review check_d93acc19c5bc_30 e = .met ↔ fulfilled check_d93acc19c5bc_30 e :=
  met_iff check_d93acc19c5bc_30 e
example : tests check_d93acc19c5bc_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十三条（节选）　镇人民政府、街道办事处应当组织力量将收集点的垃圾运往指定的垃圾处理场。
组织职责核对
-/
def check_d93acc19c5bc_43 : Rule := ⟨"镇人民政府、街道办事处", .coordination, "组织", "力量将收集点的垃圾运往指定的垃圾处理场"⟩
theorem rule_d93acc19c5bc_43 (e : Evidence) :
    review check_d93acc19c5bc_43 e = .met ↔ fulfilled check_d93acc19c5bc_43 e :=
  met_iff check_d93acc19c5bc_43 e
example : tests check_d93acc19c5bc_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十五条（节选）　档案馆应当加强对档案的研究整理，
加强工作力度核对
-/
def check_99e3e5a0c876_35 : Rule := ⟨"档案馆", .strengthen, "加强", "对档案的研究整理"⟩
theorem rule_99e3e5a0c876_35 (e : Evidence) :
    review check_99e3e5a0c876_35 e = .met ↔ fulfilled check_99e3e5a0c876_35 e :=
  met_iff check_99e3e5a0c876_35 e
example : tests check_99e3e5a0c876_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十七条（节选）　市气象主管机构所属的气象台站应当加强对气象灾害发生发展规律的科学研究，
加强工作力度核对
-/
def check_d54a50f9525d_17 : Rule := ⟨"市气象主管机构所属的气象台站", .strengthen, "加强", "对气象灾害发生发展规律的科学研究"⟩
theorem rule_d54a50f9525d_17 (e : Evidence) :
    review check_d54a50f9525d_17 e = .met ↔ fulfilled check_d54a50f9525d_17 e :=
  met_iff check_d54a50f9525d_17 e
example : tests check_d54a50f9525d_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十四条（节选）　市、区县人民政府应当统筹规划建设城镇污水集中处理设施及配套管网，
统筹职责核对
-/
def check_13c7196527c7_34 : Rule := ⟨"市、区县人民政府", .coordination, "统筹", "规划建设城镇污水集中处理设施及配套管网"⟩
theorem rule_13c7196527c7_34 (e : Evidence) :
    review check_13c7196527c7_34 e = .met ↔ fulfilled check_13c7196527c7_34 e :=
  met_iff check_13c7196527c7_34 e
example : tests check_13c7196527c7_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十六条（节选）　畜禽散养密集区所在地的镇人民政府、街道办事处应当组织对畜禽粪便污水进行分户收集、集中处理和利用。
组织职责核对
-/
def check_13c7196527c7_46 : Rule := ⟨"畜禽散养密集区所在地的镇人民政府、街道办事处", .coordination, "组织", "对畜禽粪便污水进行分户收集、集中处理和利用"⟩
theorem rule_13c7196527c7_46 (e : Evidence) :
    review check_13c7196527c7_46 e = .met ↔ fulfilled check_13c7196527c7_46 e :=
  met_iff check_13c7196527c7_46 e
example : tests check_13c7196527c7_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十三条（节选）　已建成的城市交通干线产生的噪声对两侧噪声敏感建筑物造成污染的，市、区县人民政府应当组织城管、交通、资源规划、生态环境等有关部门制定交通噪声污染治理方案，
组织职责核对
-/
def check_0ca721803c3d_33 : Rule := ⟨"已建成的城市交通干线产生的噪声对两侧噪声敏感建筑物造成污染的，市、区县人民政府", .coordination, "组织", "城管、交通、资源规划、生态环境等有关部门制定交通噪声污染治理方案"⟩
theorem rule_0ca721803c3d_33 (e : Evidence) :
    review check_0ca721803c3d_33 e = .met ↔ fulfilled check_0ca721803c3d_33 e :=
  met_iff check_0ca721803c3d_33 e
example : tests check_0ca721803c3d_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第十一条（节选）　学校、幼儿园应当组织开展生活垃圾源头减量和分类知识教育，
组织开展职责核对
-/
def check_bd90f033091b_11 : Rule := ⟨"学校、幼儿园", .combined, "组织开展", "生活垃圾源头减量和分类知识教育"⟩
theorem rule_bd90f033091b_11 (e : Evidence) :
    review check_bd90f033091b_11 e = .met ↔ fulfilled check_bd90f033091b_11 e :=
  met_iff check_bd90f033091b_11 e
example : tests check_bd90f033091b_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第十七条（节选）　负有秦岭生态环境保护监督管理职责的部门，应当加强对所属人员的管理、教育和培训，
加强工作力度核对
-/
def check_d3c2dd0ec7f5_17 : Rule := ⟨"负有秦岭生态环境保护监督管理职责的部门，", .strengthen, "加强", "对所属人员的管理、教育和培训"⟩
theorem rule_d3c2dd0ec7f5_17 (e : Evidence) :
    review check_d3c2dd0ec7f5_17 e = .met ↔ fulfilled check_d3c2dd0ec7f5_17 e :=
  met_iff check_d3c2dd0ec7f5_17 e
example : tests check_d3c2dd0ec7f5_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十五条（节选）　供水单位应当配合水行政主管部门做好计划用水工作，
配合职责核对
-/
def check_4cd559c5f47e_15 : Rule := ⟨"供水单位", .assistance, "配合", "水行政主管部门做好计划用水工作"⟩
theorem rule_4cd559c5f47e_15 (e : Evidence) :
    review check_4cd559c5f47e_15 e = .met ↔ fulfilled check_4cd559c5f47e_15 e :=
  met_iff check_4cd559c5f47e_15 e
example : tests check_4cd559c5f47e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十三条（节选）　用水单位应当配合做好用水审计的相关工作。
配合职责核对
-/
def check_4cd559c5f47e_23 : Rule := ⟨"用水单位", .assistance, "配合", "做好用水审计的相关工作"⟩
theorem rule_4cd559c5f47e_23 (e : Evidence) :
    review check_4cd559c5f47e_23 e = .met ↔ fulfilled check_4cd559c5f47e_23 e :=
  met_iff check_4cd559c5f47e_23 e
example : tests check_4cd559c5f47e_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十六条（节选）　市、区县人民政府及其有关部门应当组织引导农业生产经营主体合理调整种植养殖结构和农业用水结构，
组织职责核对
-/
def check_4cd559c5f47e_26 : Rule := ⟨"市、区县人民政府及其有关部门", .coordination, "组织", "引导农业生产经营主体合理调整种植养殖结构和农业用水结构"⟩
theorem rule_4cd559c5f47e_26 (e : Evidence) :
    review check_4cd559c5f47e_26 e = .met ↔ fulfilled check_4cd559c5f47e_26 e :=
  met_iff check_4cd559c5f47e_26 e
example : tests check_4cd559c5f47e_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十九条（节选）　市、区县人民政府应当统筹财政资金，
统筹职责核对
-/
def check_4cd559c5f47e_39 : Rule := ⟨"市、区县人民政府", .coordination, "统筹", "财政资金"⟩
theorem rule_4cd559c5f47e_39 (e : Evidence) :
    review check_4cd559c5f47e_39 e = .met ↔ fulfilled check_4cd559c5f47e_39 e :=
  met_iff check_4cd559c5f47e_39 e
example : tests check_4cd559c5f47e_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第十条（节选）　宣传部门、新闻媒体应当加强预防和制止家庭暴力的法制宣传，
加强工作力度核对
-/
def check_0e210d04a60f_10 : Rule := ⟨"宣传部门、新闻媒体", .strengthen, "加强", "预防和制止家庭暴力的法制宣传"⟩
theorem rule_0e210d04a60f_10 (e : Evidence) :
    review check_0e210d04a60f_10 e = .met ↔ fulfilled check_0e210d04a60f_10 e :=
  met_iff check_0e210d04a60f_10 e
example : tests check_0e210d04a60f_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
