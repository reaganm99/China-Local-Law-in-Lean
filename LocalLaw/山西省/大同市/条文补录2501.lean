import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第七条（节选）　云州区人民政府有关部门和有关乡镇人民政府，应当按照各自职责做好大同土林的保护和管理工作。
行动与明示依据核对
-/
def check_441f4910760c_7 : Rule := ⟨"云州区人民政府有关部门和有关乡镇人民政府，", .reference, "按照各自职责", "做好大同土林的保护和管理工作"⟩
theorem rule_441f4910760c_7 (e : Evidence) :
    review check_441f4910760c_7 e = .met ↔ fulfilled check_441f4910760c_7 e :=
  met_iff check_441f4910760c_7 e
example : tests check_441f4910760c_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十七条（节选）　国家机关应当依法保障乡、镇人民代表大会代表执行职务。
行动合法性核对
-/
def check_5b8472ceeae1_37 : Rule := ⟨"国家机关", .lawful, "依法", "保障乡、镇人民代表大会代表执行职务"⟩
theorem rule_5b8472ceeae1_37 (e : Evidence) :
    review check_5b8472ceeae1_37 e = .met ↔ fulfilled check_5b8472ceeae1_37 e :=
  met_iff check_5b8472ceeae1_37 e
example : tests check_5b8472ceeae1_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十一条（节选）　乡、镇人民代表大会代表在闭会期间，应当积极参加乡、镇人民代表大会和代表小组组织开展的视察、调研、学习培训、检查、评议等活动，
办理程度核对
-/
def check_5b8472ceeae1_41 : Rule := ⟨"乡、镇人民代表大会代表在闭会期间，", .quality, "积极", "参加乡、镇人民代表大会和代表小组组织开展的视察、调研、学习培训、检查、评议等活动"⟩
theorem rule_5b8472ceeae1_41 (e : Evidence) :
    review check_5b8472ceeae1_41 e = .met ↔ fulfilled check_5b8472ceeae1_41 e :=
  met_iff check_5b8472ceeae1_41 e
example : tests check_5b8472ceeae1_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五条（节选）　市人民代表大会代表（以下简称代表）应当依法行使代表职权，
行动合法性核对
-/
def check_c1021ec9d121_5 : Rule := ⟨"市人民代表大会代表（以下简称代表）", .lawful, "依法", "行使代表职权"⟩
theorem rule_c1021ec9d121_5 (e : Evidence) :
    review check_c1021ec9d121_5 e = .met ↔ fulfilled check_c1021ec9d121_5 e :=
  met_iff check_c1021ec9d121_5 e
example : tests check_c1021ec9d121_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十二条（节选）　代表大会会议应当积极推广和运用现代信息技术，
办理程度核对
-/
def check_c1021ec9d121_22 : Rule := ⟨"代表大会会议", .quality, "积极", "推广和运用现代信息技术"⟩
theorem rule_c1021ec9d121_22 (e : Evidence) :
    review check_c1021ec9d121_22 e = .met ↔ fulfilled check_c1021ec9d121_22 e :=
  met_iff check_c1021ec9d121_22 e
example : tests check_c1021ec9d121_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十九条（节选）　市人大有关的专门委员会、常委会有关工作机构应当提前参与地方性法规案的起草工作；
行动时效性核对
-/
def check_96651660d287_49 : Rule := ⟨"市人大有关的专门委员会、常委会有关工作机构", .timing, "提前", "参与地方性法规案的起草工作"⟩
theorem rule_96651660d287_49 (e : Evidence) :
    review check_96651660d287_49 e = .met ↔ fulfilled check_96651660d287_49 e :=
  met_iff check_96651660d287_49 e
example : tests check_96651660d287_49 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八条（节选）　市、县城乡规划主管部门应当依法做好城镇勘测工作，
行动合法性核对
-/
def check_f61218c63b89_8 : Rule := ⟨"市、县城乡规划主管部门", .lawful, "依法", "做好城镇勘测工作"⟩
theorem rule_f61218c63b89_8 (e : Evidence) :
    review check_f61218c63b89_8 e = .met ↔ fulfilled check_f61218c63b89_8 e :=
  met_iff check_f61218c63b89_8 e
example : tests check_f61218c63b89_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二十九条（节选）　对在环境协调区规划的建设项目，城乡规划主管部门应当严格控制其建设高度、体量、色彩和风格。
办理程度核对
-/
def check_f61218c63b89_29 : Rule := ⟨"对在环境协调区规划的建设项目，城乡规划主管部门", .quality, "严格", "控制其建设高度、体量、色彩和风格"⟩
theorem rule_f61218c63b89_29 (e : Evidence) :
    review check_f61218c63b89_29 e = .met ↔ fulfilled check_f61218c63b89_29 e :=
  met_iff check_f61218c63b89_29 e
example : tests check_f61218c63b89_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四条（节选）　市、县（区）人民政府应当积极推进供热制度的改革，
办理程度核对
-/
def check_972a537b5bc5_4 : Rule := ⟨"市、县（区）人民政府", .quality, "积极", "推进供热制度的改革"⟩
theorem rule_972a537b5bc5_4 (e : Evidence) :
    review check_972a537b5bc5_4 e = .met ↔ fulfilled check_972a537b5bc5_4 e :=
  met_iff check_972a537b5bc5_4 e
example : tests check_972a537b5bc5_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第十四条（节选）　单位自建供水设施的，应当严格实行用水计划管理，
办理程度核对
-/
def check_f0669015943f_14 : Rule := ⟨"单位自建供水设施的，", .quality, "严格", "实行用水计划管理"⟩
theorem rule_f0669015943f_14 (e : Evidence) :
    review check_f0669015943f_14 e = .met ↔ fulfilled check_f0669015943f_14 e :=
  met_iff check_f0669015943f_14 e
example : tests check_f0669015943f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十一条（节选）　企业事业单位和其他生产经营者建设对大气环境有影响的项目，应当严格执行生态环境影响评价制度和建设项目环境保护管理有关规定，
办理程度核对
-/
def check_6937638dab03_11 : Rule := ⟨"企业事业单位和其他生产经营者建设对大气环境有影响的项目，", .quality, "严格", "执行生态环境影响评价制度和建设项目环境保护管理有关规定"⟩
theorem rule_6937638dab03_11 (e : Evidence) :
    review check_6937638dab03_11 e = .met ↔ fulfilled check_6937638dab03_11 e :=
  met_iff check_6937638dab03_11 e
example : tests check_6937638dab03_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十五条（节选）　市政设施养护、维修单位应当严格执行国家制定的市政设施养护、维修标准和技术规范，
办理程度核对
-/
def check_945a181b61ed_15 : Rule := ⟨"市政设施养护、维修单位", .quality, "严格", "执行国家制定的市政设施养护、维修标准和技术规范"⟩
theorem rule_945a181b61ed_15 (e : Evidence) :
    review check_945a181b61ed_15 e = .met ↔ fulfilled check_945a181b61ed_15 e :=
  met_iff check_945a181b61ed_15 e
example : tests check_945a181b61ed_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二十六条（节选）　市、县（区）人民政府应当严格控制占用城市道路作为集贸市场。
办理程度核对
-/
def check_945a181b61ed_26 : Rule := ⟨"市、县（区）人民政府", .quality, "严格", "控制占用城市道路作为集贸市场"⟩
theorem rule_945a181b61ed_26 (e : Evidence) :
    review check_945a181b61ed_26 e = .met ↔ fulfilled check_945a181b61ed_26 e :=
  met_iff check_945a181b61ed_26 e
example : tests check_945a181b61ed_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十七条（节选）　御河流域内经济社会发展和生产生活，应当严格控制用水总量，
办理程度核对
-/
def check_d55b51104188_17 : Rule := ⟨"御河流域内经济社会发展和生产生活，", .quality, "严格", "控制用水总量"⟩
theorem rule_d55b51104188_17 (e : Evidence) :
    review check_d55b51104188_17 e = .met ↔ fulfilled check_d55b51104188_17 e :=
  met_iff check_d55b51104188_17 e
example : tests check_d55b51104188_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第八条（节选）　新建、扩建和改建水泥生产企业（包括水泥熟料粉磨站，下同），应当按照散装比例百分之七十以上发放能力的要求进行设计和同步建设，
行动与明示依据核对
-/
def check_7eb7bb3d4109_8 : Rule := ⟨"新建、扩建和改建水泥生产企业（包括水泥熟料粉磨站，下同），", .reference, "按照散装比例百分之七十以上发放能力的要求", "进行设计和同步建设"⟩
theorem rule_7eb7bb3d4109_8 (e : Evidence) :
    review check_7eb7bb3d4109_8 e = .met ↔ fulfilled check_7eb7bb3d4109_8 e :=
  met_iff check_7eb7bb3d4109_8 e
example : tests check_7eb7bb3d4109_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第二十六条（节选）　机场、火车站、汽车站等公共服务场所应当规范设置购票区、等候区、母婴室、环保型吸烟室、出入通道，
办理程度核对
-/
def check_bfb042dda410_26 : Rule := ⟨"机场、火车站、汽车站等公共服务场所", .quality, "规范", "设置购票区、等候区、母婴室、环保型吸烟室、出入通道"⟩
theorem rule_bfb042dda410_26 (e : Evidence) :
    review check_bfb042dda410_26 e = .met ↔ fulfilled check_bfb042dda410_26 e :=
  met_iff check_bfb042dda410_26 e
example : tests check_bfb042dda410_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十九条（节选）　景区应当按照国家标准设置区域界限标志、服务设施标志、游览导向标志和安全警示标志，
行动与明示依据核对
-/
def check_6749ea80942f_39 : Rule := ⟨"景区", .reference, "按照国家标准", "设置区域界限标志、服务设施标志、游览导向标志和安全警示标志"⟩
theorem rule_6749ea80942f_39 (e : Evidence) :
    review check_6749ea80942f_39 e = .met ↔ fulfilled check_6749ea80942f_39 e :=
  met_iff check_6749ea80942f_39 e
example : tests check_6749ea80942f_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十一条（节选）　市、县（区）人民政府应当按照属地管理原则制定旅游市场综合监管责任清单，
行动与明示依据核对
-/
def check_6749ea80942f_41 : Rule := ⟨"市、县（区）人民政府", .reference, "按照属地管理原则", "制定旅游市场综合监管责任清单"⟩
theorem rule_6749ea80942f_41 (e : Evidence) :
    review check_6749ea80942f_41 e = .met ↔ fulfilled check_6749ea80942f_41 e :=
  met_iff check_6749ea80942f_41 e
example : tests check_6749ea80942f_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第六条（节选）　市、县（区）人民政府其他有关部门和单位、开发区管委会，应当按照各自职责做好智慧城市建设和管理的相关工作。
行动与明示依据核对
-/
def check_e5835f755be7_6 : Rule := ⟨"市、县（区）人民政府其他有关部门和单位、开发区管委会，", .reference, "按照各自职责", "做好智慧城市建设和管理的相关工作"⟩
theorem rule_e5835f755be7_6 (e : Evidence) :
    review check_e5835f755be7_6 e = .met ↔ fulfilled check_e5835f755be7_6 e :=
  met_iff check_e5835f755be7_6 e
example : tests check_e5835f755be7_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十一条（节选）　档案馆和机关、团体、企业事业单位以及其他组织向社会提供利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_ce4ce292a7cb_21 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织向社会提供利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_ce4ce292a7cb_21 (e : Evidence) :
    review check_ce4ce292a7cb_21 e = .met ↔ fulfilled check_ce4ce292a7cb_21 e :=
  met_iff check_ce4ce292a7cb_21 e
example : tests check_ce4ce292a7cb_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第九条（节选）　在气象台站的探测环境保护范围内新建、改建、扩建建设项目，市、县（区）人民政府及其发展改革、规划和自然资源等部门在办理相关手续时，应当严格执行城乡规划、土地利用总体规划及气象设施和探测环境保护的相关规定。
办理程度核对
-/
def check_1559e72d6e75_9 : Rule := ⟨"在气象台站的探测环境保护范围内新建、改建、扩建建设项目，市、县（区）人民政府及其发展改革、规划和自然资源等部门在办理相关手续时，", .quality, "严格", "执行城乡规划、土地利用总体规划及气象设施和探测环境保护的相关规定"⟩
theorem rule_1559e72d6e75_9 (e : Evidence) :
    review check_1559e72d6e75_9 e = .met ↔ fulfilled check_1559e72d6e75_9 e :=
  met_iff check_1559e72d6e75_9 e
example : tests check_1559e72d6e75_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第十六条（节选）　太阳辐射观测站、农业气象站、气象卫星接收站、自动土壤水分观测站、气象观测塔、雷电监测站、地基GPS/MET监测站、沙尘暴监测站和单独设立的气象探测设施的探测环境保护,应当严格执行国家规定的保护范围和要求。
办理程度核对
-/
def check_1559e72d6e75_16 : Rule := ⟨"太阳辐射观测站、农业气象站、气象卫星接收站、自动土壤水分观测站、气象观测塔、雷电监测站、地基GPS/MET监测站、沙尘暴监测站和单独设立的气象探测设施的探测环境保护,", .quality, "严格", "执行国家规定的保护范围和要求"⟩
theorem rule_1559e72d6e75_16 (e : Evidence) :
    review check_1559e72d6e75_16 e = .met ↔ fulfilled check_1559e72d6e75_16 e :=
  met_iff check_1559e72d6e75_16 e
example : tests check_1559e72d6e75_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十五条（节选）　公路、铁路、风力发电等生产建设项目，生产建设单位应当合理安排施工工序，
办理程度核对
-/
def check_361576ddd06d_15 : Rule := ⟨"公路、铁路、风力发电等生产建设项目，生产建设单位", .quality, "合理", "安排施工工序"⟩
theorem rule_361576ddd06d_15 (e : Evidence) :
    review check_361576ddd06d_15 e = .met ↔ fulfilled check_361576ddd06d_15 e :=
  met_iff check_361576ddd06d_15 e
example : tests check_361576ddd06d_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第二十条（节选）　受河道工程和防洪排涝工程设施保护的生产经营性单位和个人，应当按有关规定缴纳河道工程维护管理费。
行动与明示依据核对
-/
def check_3d83fec97de0_20 : Rule := ⟨"受河道工程和防洪排涝工程设施保护的生产经营性单位和个人，", .reference, "按有关规定", "缴纳河道工程维护管理费"⟩
theorem rule_3d83fec97de0_20 (e : Evidence) :
    review check_3d83fec97de0_20 e = .met ↔ fulfilled check_3d83fec97de0_20 e :=
  met_iff check_3d83fec97de0_20 e
example : tests check_3d83fec97de0_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十一条（节选）　编制煤炭资源专项规划应当根据国民经济和社会发展规划以及当地的自然环境和资源条件进行科学论证。
行动与明示依据核对
-/
def check_a58592d3c24a_11 : Rule := ⟨"编制煤炭资源专项规划", .reference, "根据国民经济和社会发展规划以及当地的自然环境和资源条件", "进行科学论证"⟩
theorem rule_a58592d3c24a_11 (e : Evidence) :
    review check_a58592d3c24a_11 e = .met ↔ fulfilled check_a58592d3c24a_11 e :=
  met_iff check_a58592d3c24a_11 e
example : tests check_a58592d3c24a_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第七条（节选）　煤炭生产、加工、储运、销售、使用单位和个人，应当依法履行燃煤污染防治义务，
行动合法性核对
-/
def check_712ad7bfcee8_7 : Rule := ⟨"煤炭生产、加工、储运、销售、使用单位和个人，", .lawful, "依法", "履行燃煤污染防治义务"⟩
theorem rule_712ad7bfcee8_7 (e : Evidence) :
    review check_712ad7bfcee8_7 e = .met ↔ fulfilled check_712ad7bfcee8_7 e :=
  met_iff check_712ad7bfcee8_7 e
example : tests check_712ad7bfcee8_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十六条（节选）　市、县（区）人民政府应当科学制定煤改气、煤改电规划，
办理程度核对
-/
def check_712ad7bfcee8_16 : Rule := ⟨"市、县（区）人民政府", .quality, "科学", "制定煤改气、煤改电规划"⟩
theorem rule_712ad7bfcee8_16 (e : Evidence) :
    review check_712ad7bfcee8_16 e = .met ↔ fulfilled check_712ad7bfcee8_16 e :=
  met_iff check_712ad7bfcee8_16 e
example : tests check_712ad7bfcee8_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十二条（节选）　产生生活垃圾的单位和个人应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_08e395906c66_22 : Rule := ⟨"产生生活垃圾的单位和个人", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_08e395906c66_22 (e : Evidence) :
    review check_08e395906c66_22 e = .met ↔ fulfilled check_08e395906c66_22 e :=
  met_iff check_08e395906c66_22 e
example : tests check_08e395906c66_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第十七条（节选）　对符合司法救助条件的家庭暴力受害人，人民法院应当依法提供诉讼费用缓收、减收、免收等司法救助。
行动合法性核对
-/
def check_2efcf87bd8c9_17 : Rule := ⟨"对符合司法救助条件的家庭暴力受害人，人民法院", .lawful, "依法", "提供诉讼费用缓收、减收、免收等司法救助"⟩
theorem rule_2efcf87bd8c9_17 (e : Evidence) :
    review check_2efcf87bd8c9_17 e = .met ↔ fulfilled check_2efcf87bd8c9_17 e :=
  met_iff check_2efcf87bd8c9_17 e
example : tests check_2efcf87bd8c9_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二十条（节选）　信访部门对家庭暴力受害人的来信来访应当认真办理、妥善处置。
办理程度核对
-/
def check_2efcf87bd8c9_20 : Rule := ⟨"信访部门对家庭暴力受害人的来信来访", .quality, "认真", "办理、妥善处置"⟩
theorem rule_2efcf87bd8c9_20 (e : Evidence) :
    review check_2efcf87bd8c9_20 e = .met ↔ fulfilled check_2efcf87bd8c9_20 e :=
  met_iff check_2efcf87bd8c9_20 e
example : tests check_2efcf87bd8c9_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
