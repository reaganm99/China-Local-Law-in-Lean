import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第九条（节选）　各级人民政府按照国家有关规定，限制使用或者淘汰落后技术、工艺和产品，并由有关行政部门按照各自职责发布信息，推荐替代技术、工艺和产品。
单类引用要求核对
-/
def check_ce65f8a77d3f_9 : Rule :=
  ⟨"各级人民政府", "按照国家有关规定", .national, none, "限制使用或者淘汰落后技术、工艺和产品，并由有关行政部门按照各自职责发布信息，推荐替代技术、工艺和产品"⟩
theorem rule_ce65f8a77d3f_9 (e : Evidence) :
    review check_ce65f8a77d3f_9 e = .conforms ↔ aligned check_ce65f8a77d3f_9 e :=
  aligned_iff check_ce65f8a77d3f_9 e
example : tests check_ce65f8a77d3f_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十八条（节选）　市人民政府应依照国家有关规定建立科技成果转化基金，用于支持高投入、高风险、高产出的科技成果的转化，加速重大科技成果的产业化。
单类引用要求核对
-/
def check_ce65f8a77d3f_18 : Rule :=
  ⟨"市人民政府应", "依照国家有关规定", .national, none, "建立科技成果转化基金，用于支持高投入、高风险、高产出的科技成果的转化，加速重大科技成果的产业化"⟩
theorem rule_ce65f8a77d3f_18 (e : Evidence) :
    review check_ce65f8a77d3f_18 e = .conforms ↔ aligned check_ce65f8a77d3f_18 e :=
  aligned_iff check_ce65f8a77d3f_18 e
example : tests check_ce65f8a77d3f_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第五十八条（节选）　养老机构、医养结合机构的建设，按照国家和省有关规定减免行政事业性收费。
两类引用要求核对
-/
def check_44df46b30abd_58 : Rule :=
  ⟨"养老机构、医养结合机构的建设，", "按照国家和省有关规定", .national, (some .provincial), "减免行政事业性收费"⟩
theorem rule_44df46b30abd_58 (e : Evidence) :
    review check_44df46b30abd_58 e = .conforms ↔ aligned check_44df46b30abd_58 e :=
  aligned_iff check_44df46b30abd_58 e
example : tests check_44df46b30abd_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第八条（节选）　国家、省拨付本市的农业机械购机补贴，应当严格按照国家、省有关规定管理和使用。
两类引用要求核对
-/
def check_e964c7842c5b_8 : Rule :=
  ⟨"国家、省拨付本市的农业机械购机补贴，应当严格", "按照国家、省有关规定", .national, (some .provincial), "管理和使用"⟩
theorem rule_e964c7842c5b_8 (e : Evidence) :
    review check_e964c7842c5b_8 e = .conforms ↔ aligned check_e964c7842c5b_8 e :=
  aligned_iff check_e964c7842c5b_8 e
example : tests check_e964c7842c5b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第九条（节选）　农业机械作业服务者按照国家、省有关规定，享受作业用燃油财政补贴、农用电价、农业机械及其运输车辆跨行政区域作业通行费减免和作业服务收入税收优惠。
两类引用要求核对
-/
def check_e964c7842c5b_9 : Rule :=
  ⟨"农业机械作业服务者", "按照国家、省有关规定", .national, (some .provincial), "享受作业用燃油财政补贴、农用电价、农业机械及其运输车辆跨行政区域作业通行费减免和作业服务收入税收优惠"⟩
theorem rule_e964c7842c5b_9 (e : Evidence) :
    review check_e964c7842c5b_9 e = .conforms ↔ aligned check_e964c7842c5b_9 e :=
  aligned_iff check_e964c7842c5b_9 e
example : tests check_e964c7842c5b_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四十一条（节选）　应当由省级以上人民政府有关部门批准或者核准的建设项目的选址意见书办理，按照国家、省的规定执行。
两类引用要求核对
-/
def check_052e8e0f0cf3_41 : Rule :=
  ⟨"应当由省级以上人民政府有关部门批准或者核准的建设项目的选址意见书办理，", "按照国家、省的规定", .national, (some .provincial), "执行"⟩
theorem rule_052e8e0f0cf3_41 (e : Evidence) :
    review check_052e8e0f0cf3_41 e = .conforms ↔ aligned check_052e8e0f0cf3_41 e :=
  aligned_iff check_052e8e0f0cf3_41 e
example : tests check_052e8e0f0cf3_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第八条（节选）　线路经营权期限按照国家有关规定执行。
单类引用要求核对
-/
def check_1af9c50b099a_8 : Rule :=
  ⟨"线路经营权期限", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1af9c50b099a_8 (e : Evidence) :
    review check_1af9c50b099a_8 e = .conforms ↔ aligned check_1af9c50b099a_8 e :=
  aligned_iff check_1af9c50b099a_8 e
example : tests check_1af9c50b099a_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十七条（节选）　在河道堤防管理范围和湖泊水域线内的违法建设，在公路两侧的建筑控制区内的违法建设，在城市公园、单位绿地、绿化广场等绿地内的违法建设，分别由水务、交通运输、园林部门在各自职责范围内按照相关法律、法规的规定予以查处。
两类引用要求核对
-/
def check_3af3303b7a9b_57 : Rule :=
  ⟨"在河道堤防管理范围和湖泊水域线内的违法建设，在公路两侧的建筑控制区内的违法建设，在城市公园、单位绿地、绿化广场等绿地内的违法建设，分别由水务、交通运输、园林部门在各自职责范围内", "按照相关法律、法规的规定", .laws, (some .regulations), "予以查处"⟩
theorem rule_3af3303b7a9b_57 (e : Evidence) :
    review check_3af3303b7a9b_57 e = .conforms ↔ aligned check_3af3303b7a9b_57 e :=
  aligned_iff check_3af3303b7a9b_57 e
example : tests check_3af3303b7a9b_57 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十二条（节选）　擅自从事小餐饮经营服务的，由市场监督管理部门按照有关法律、法规的规定予以查处。
两类引用要求核对
-/
def check_3af3303b7a9b_72 : Rule :=
  ⟨"擅自从事小餐饮经营服务的，由市场监督管理部门", "按照有关法律、法规的规定", .laws, (some .regulations), "予以查处"⟩
theorem rule_3af3303b7a9b_72 (e : Evidence) :
    review check_3af3303b7a9b_72 e = .conforms ↔ aligned check_3af3303b7a9b_72 e :=
  aligned_iff check_3af3303b7a9b_72 e
example : tests check_3af3303b7a9b_72 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第七条（节选）　基金的设立和使用按照国家有关规定执行。
单类引用要求核对
-/
def check_c73a0e131120_7 : Rule :=
  ⟨"基金的设立和使用", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_c73a0e131120_7 (e : Evidence) :
    review check_c73a0e131120_7 e = .conforms ↔ aligned check_c73a0e131120_7 e :=
  aligned_iff check_c73a0e131120_7 e
example : tests check_c73a0e131120_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十五条（节选）　符合国家循环经济发展政策的项目及产品，按照国家规定享受税收优惠，金融机构优先给予信贷支持，并提供配套金融服务。
单类引用要求核对
-/
def check_f13be06f7fe1_45 : Rule :=
  ⟨"符合国家循环经济发展政策的项目及产品，", "按照国家规定", .national, none, "享受税收优惠，金融机构优先给予信贷支持，并提供配套金融服务"⟩
theorem rule_f13be06f7fe1_45 (e : Evidence) :
    review check_f13be06f7fe1_45 e = .conforms ↔ aligned check_f13be06f7fe1_45 e :=
  aligned_iff check_f13be06f7fe1_45 e
example : tests check_f13be06f7fe1_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十三条（节选）　市、区残疾人联合会按照国家有关规定组织残疾评定，免费发放《中华人民共和国残疾人证》。
单类引用要求核对
-/
def check_088f7da97324_13 : Rule :=
  ⟨"市、区残疾人联合会", "按照国家有关规定", .national, none, "组织残疾评定，免费发放《中华人民共和国残疾人证》"⟩
theorem rule_088f7da97324_13 (e : Evidence) :
    review check_088f7da97324_13 e = .conforms ↔ aligned check_088f7da97324_13 e :=
  aligned_iff check_088f7da97324_13 e
example : tests check_088f7da97324_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十四条（节选）　市、区人民政府及教育主管部门、人力资源主管部门应当对接受义务教育以外其他教育（含学前教育）的残疾学生、贫困残疾人家庭的学生按照国家有关规定给予资助，逐步实行残疾人普通高中教育和中等职业教育免费制度。
单类引用要求核对
-/
def check_088f7da97324_24 : Rule :=
  ⟨"市、区人民政府及教育主管部门、人力资源主管部门应当对接受义务教育以外其他教育（含学前教育）的残疾学生、贫困残疾人家庭的学生", "按照国家有关规定", .national, none, "给予资助，逐步实行残疾人普通高中教育和中等职业教育免费制度"⟩
theorem rule_088f7da97324_24 (e : Evidence) :
    review check_088f7da97324_24 e = .conforms ↔ aligned check_088f7da97324_24 e :=
  aligned_iff check_088f7da97324_24 e
example : tests check_088f7da97324_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十六条（节选）　专门从事残疾人教育工作的教师，按照国家规定享受特殊教育津贴。
单类引用要求核对
-/
def check_088f7da97324_26 : Rule :=
  ⟨"专门从事残疾人教育工作的教师，", "按照国家规定", .national, none, "享受特殊教育津贴"⟩
theorem rule_088f7da97324_26 (e : Evidence) :
    review check_088f7da97324_26 e = .conforms ↔ aligned check_088f7da97324_26 e :=
  aligned_iff check_088f7da97324_26 e
example : tests check_088f7da97324_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十七条（节选）　确需改变捐赠用途的，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_40b5b63a820c_17 : Rule :=
  ⟨"确需改变捐赠用途的，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_40b5b63a820c_17 (e : Evidence) :
    review check_40b5b63a820c_17 e = .conforms ↔ aligned check_40b5b63a820c_17 e :=
  aligned_iff check_40b5b63a820c_17 e
example : tests check_40b5b63a820c_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十四条（节选）　工会主席、副主席、经费审查委员会主任、女职工委员会主任任职期间的工资福利待遇，按照国家和省有关规定执行；
两类引用要求核对
-/
def check_045fd4103b9f_14 : Rule :=
  ⟨"工会主席、副主席、经费审查委员会主任、女职工委员会主任任职期间的工资福利待遇，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_045fd4103b9f_14 (e : Evidence) :
    review check_045fd4103b9f_14 e = .conforms ↔ aligned check_045fd4103b9f_14 e :=
  aligned_iff check_045fd4103b9f_14 e
example : tests check_045fd4103b9f_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十八条（节选）　被撤销或者解散的工会组织，其经费、财产的处置按照国家有关规定执行。
单类引用要求核对
-/
def check_045fd4103b9f_38 : Rule :=
  ⟨"被撤销或者解散的工会组织，其经费、财产的处置", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_045fd4103b9f_38 (e : Evidence) :
    review check_045fd4103b9f_38 e = .conforms ↔ aligned check_045fd4103b9f_38 e :=
  aligned_iff check_045fd4103b9f_38 e
example : tests check_045fd4103b9f_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十七条（节选）　本市按照国家有关规定实行注册志愿者星级认证制度，依照志愿服务时长等条件确定志愿者的星级，并作为表彰、奖励和回馈志愿者的主要依据。
单类引用要求核对
-/
def check_365b5dc7a592_37 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "实行注册志愿者星级认证制度，依照志愿服务时长等条件确定志愿者的星级，并作为表彰、奖励和回馈志愿者的主要依据"⟩
theorem rule_365b5dc7a592_37 (e : Evidence) :
    review check_365b5dc7a592_37 e = .conforms ↔ aligned check_365b5dc7a592_37 e :=
  aligned_iff check_365b5dc7a592_37 e
example : tests check_365b5dc7a592_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第二条（节选）　技术交易涉及国家安全、国家秘密的，按照国家有关规定办理。
单类引用要求核对
-/
def check_95c40482375e_2 : Rule :=
  ⟨"技术交易涉及国家安全、国家秘密的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_95c40482375e_2 (e : Evidence) :
    review check_95c40482375e_2 e = .conforms ↔ aligned check_95c40482375e_2 e :=
  aligned_iff check_95c40482375e_2 e
example : tests check_95c40482375e_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第二十二条（节选）　从境外引进技术所订立的合同，当事人可以持有关主管部门出具的技术转让合同批准文件，向税务部门申请按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_95c40482375e_22 : Rule :=
  ⟨"从境外引进技术所订立的合同，当事人可以持有关主管部门出具的技术转让合同批准文件，向税务部门申请", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_95c40482375e_22 (e : Evidence) :
    review check_95c40482375e_22 e = .conforms ↔ aligned check_95c40482375e_22 e :=
  aligned_iff check_95c40482375e_22 e
example : tests check_95c40482375e_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第二十五条（节选）　企业、事业单位支付的技术价款、报酬、使用费或者佣金，可以按照国家有关规定摊入成本或者在事业费中列支。
单类引用要求核对
-/
def check_95c40482375e_25 : Rule :=
  ⟨"企业、事业单位支付的技术价款、报酬、使用费或者佣金，可以", "按照国家有关规定", .national, none, "摊入成本或者在事业费中列支"⟩
theorem rule_95c40482375e_25 (e : Evidence) :
    review check_95c40482375e_25 e = .conforms ↔ aligned check_95c40482375e_25 e :=
  aligned_iff check_95c40482375e_25 e
example : tests check_95c40482375e_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第三十一条（节选）　采取欺骗手段取得技术合同认定登记证明的，依照有关法律、法规的规定处理。
两类引用要求核对
-/
def check_95c40482375e_31 : Rule :=
  ⟨"采取欺骗手段取得技术合同认定登记证明的，", "依照有关法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_95c40482375e_31 (e : Evidence) :
    review check_95c40482375e_31 e = .conforms ↔ aligned check_95c40482375e_31 e :=
  aligned_iff check_95c40482375e_31 e
example : tests check_95c40482375e_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第三条（节选）　市审计机关按照国家有关规定，可以将其审计管辖范围内的政府投资项目授权区审计机关审计，也可以直接审计区审计机关审计管辖范围内的政府投资项目。
单类引用要求核对
-/
def check_d6ecd238b10b_3 : Rule :=
  ⟨"市审计机关", "按照国家有关规定", .national, none, "可以将其审计管辖范围内的政府投资项目授权区审计机关审计，也可以直接审计区审计机关审计管辖范围内的政府投资项目"⟩
theorem rule_d6ecd238b10b_3 (e : Evidence) :
    review check_d6ecd238b10b_3 e = .conforms ↔ aligned check_d6ecd238b10b_3 e :=
  aligned_iff check_d6ecd238b10b_3 e
example : tests check_d6ecd238b10b_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第一条（节选）　为了繁荣和发展社会主义文化事业，促进社会主义物质文明和精神文明建设，加强文化市场管理，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_1ec5836c191b_1 : Rule :=
  ⟨"为了繁荣和发展社会主义文化事业，促进社会主义物质文明和精神文明建设，加强文化市场管理，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_1ec5836c191b_1 (e : Evidence) :
    review check_1ec5836c191b_1 e = .conforms ↔ aligned check_1ec5836c191b_1 e :=
  aligned_iff check_1ec5836c191b_1 e
example : tests check_1ec5836c191b_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第十二条（节选）　教师、卫生保健人员应当按照国家和省有关规定取得职业资格。
两类引用要求核对
-/
def check_486b456528a5_12 : Rule :=
  ⟨"教师、卫生保健人员应当", "按照国家和省有关规定", .national, (some .provincial), "取得职业资格"⟩
theorem rule_486b456528a5_12 (e : Evidence) :
    review check_486b456528a5_12 e = .conforms ↔ aligned check_486b456528a5_12 e :=
  aligned_iff check_486b456528a5_12 e
example : tests check_486b456528a5_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第五条（节选）　组织、督促有关部门按照国家规定提取育林费和更新改造资金，安排造林绿化资金，专门用于建设林木基地和营造林木；
单类引用要求核对
-/
def check_5119c85ef7da_5 : Rule :=
  ⟨"组织、督促有关部门", "按照国家规定", .national, none, "提取育林费和更新改造资金，安排造林绿化资金，专门用于建设林木基地和营造林木"⟩
theorem rule_5119c85ef7da_5 (e : Evidence) :
    review check_5119c85ef7da_5 e = .conforms ↔ aligned check_5119c85ef7da_5 e :=
  aligned_iff check_5119c85ef7da_5 e
example : tests check_5119c85ef7da_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十七条（节选）　森林、林木、林地使用权的承包、租赁、转让、拍卖、划转等，按照国家有关规定执行。
单类引用要求核对
-/
def check_5119c85ef7da_17 : Rule :=
  ⟨"森林、林木、林地使用权的承包、租赁、转让、拍卖、划转等，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5119c85ef7da_17 (e : Evidence) :
    review check_5119c85ef7da_17 e = .conforms ↔ aligned check_5119c85ef7da_17 e :=
  aligned_iff check_5119c85ef7da_17 e
example : tests check_5119c85ef7da_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第二十条（节选）　利用财政性资金设立的科学技术计划项目所形成的专利成果，在合理期限内未实施且无正当理由的，有关部门按照国家规定可以无偿实施或者许可他人实施。
单类引用要求核对
-/
def check_be4e22bd5afe_20 : Rule :=
  ⟨"利用财政性资金设立的科学技术计划项目所形成的专利成果，在合理期限内未实施且无正当理由的，有关部门", "按照国家规定", .national, none, "可以无偿实施或者许可他人实施"⟩
theorem rule_be4e22bd5afe_20 (e : Evidence) :
    review check_be4e22bd5afe_20 e = .conforms ↔ aligned check_be4e22bd5afe_20 e :=
  aligned_iff check_be4e22bd5afe_20 e
example : tests check_be4e22bd5afe_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
