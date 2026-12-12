import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十三条（节选）　管理专利工作的部门和发展改革、教育、科技等部门应当建立专利技术转移机制，指导高等院校、科研机构与企业之间加强专利技术的转移和许可使用。
并列两项任务
-/
def check_a8fc664d59d5_13 : Rule := ⟨"管理专利工作的部门和发展改革、教育、科技等部门", "建立专利技术转移机制", "指导高等院校、科研机构与企业之间加强专利技术的转移和许可使用", []⟩
theorem rule_a8fc664d59d5_13 (x : Record) :
    review check_a8fc664d59d5_13 x = .missing ↔ gap check_a8fc664d59d5_13 x :=
  missing_iff check_a8fc664d59d5_13 x
example : tests check_a8fc664d59d5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第三十五条（节选）　省人民政府卫生健康、人力资源和社会保障等部门应当完善符合中医药岗位特点的中医药人才评价体系、激励体系和职业发展保障体系，加强中医药学科带头人、学术带头人、优秀中医临床人才、西学中人才和中青年技术骨干的培养。
并列两项任务
-/
def check_67c369af68a3_35 : Rule := ⟨"省人民政府卫生健康、人力资源和社会保障等部门", "完善符合中医药岗位特点的中医药人才评价体系、激励体系和职业发展保障体系", "加强中医药学科带头人、学术带头人、优秀中医临床人才、西学中人才和中青年技术骨干的培养", []⟩
theorem rule_67c369af68a3_35 (x : Record) :
    review check_67c369af68a3_35 x = .missing ↔ gap check_67c369af68a3_35 x :=
  missing_iff check_67c369af68a3_35 x
example : tests check_67c369af68a3_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第四十七条（节选）　学校应当健全校本教研制度，开展经常性教研活动，提高教师专业能力和课堂教学水平。
并列三项任务
-/
def check_94d3dd12bdde_47 : Rule := ⟨"学校", "健全校本教研制度", "开展经常性教研活动", ["提高教师专业能力和课堂教学水平"]⟩
theorem rule_94d3dd12bdde_47 (x : Record) :
    review check_94d3dd12bdde_47 x = .missing ↔ gap check_94d3dd12bdde_47 x :=
  missing_iff check_94d3dd12bdde_47 x
example : tests check_94d3dd12bdde_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第二十四条（节选）　县级以上人民政府应当建立健全乡村人才工作机制，落实人才培育、引进、使用、激励措施，鼓励和支持社会各方面为乡村人才提供教育培训、技术支持、创业指导等服务；
并列三项任务
-/
def check_27fb002d2d23_24 : Rule := ⟨"县级以上人民政府", "建立健全乡村人才工作机制", "落实人才培育、引进、使用、激励措施", ["鼓励和支持社会各方面为乡村人才提供教育培训、技术支持、创业指导等服务"]⟩
theorem rule_27fb002d2d23_24 (x : Record) :
    review check_27fb002d2d23_24 x = .missing ↔ gap check_27fb002d2d23_24 x :=
  missing_iff check_27fb002d2d23_24 x
example : tests check_27fb002d2d23_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第四十条（节选）　村民委员会应当健全村级议事协商制度，创新多层次基层议事协商形式，引导农村社会力量参与乡村治理。
并列三项任务
-/
def check_27fb002d2d23_40 : Rule := ⟨"村民委员会", "健全村级议事协商制度", "创新多层次基层议事协商形式", ["引导农村社会力量参与乡村治理"]⟩
theorem rule_27fb002d2d23_40 (x : Record) :
    review check_27fb002d2d23_40 x = .missing ↔ gap check_27fb002d2d23_40 x :=
  missing_iff check_27fb002d2d23_40 x
example : tests check_27fb002d2d23_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五十六条（节选）　县级以上人民政府应当采取措施，引导金融机构和地方金融组织依法创新金融产品和服务模式，推动新技术在农村金融领域推广运用，发展农村普惠金融；
并列四项任务
-/
def check_27fb002d2d23_56 : Rule := ⟨"县级以上人民政府", "采取措施", "引导金融机构和地方金融组织依法创新金融产品和服务模式", ["推动新技术在农村金融领域推广运用", "发展农村普惠金融"]⟩
theorem rule_27fb002d2d23_56 (x : Record) :
    review check_27fb002d2d23_56 x = .missing ↔ gap check_27fb002d2d23_56 x :=
  missing_iff check_27fb002d2d23_56 x
example : tests check_27fb002d2d23_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五十九条（节选）　县级以上人民政府应当采取保费补贴等措施，支持保险机构适当增加保险品种，扩大农业保险覆盖面，促进农业保险发展；
并列四项任务
-/
def check_27fb002d2d23_59 : Rule := ⟨"县级以上人民政府", "采取保费补贴等措施", "支持保险机构适当增加保险品种", ["扩大农业保险覆盖面", "促进农业保险发展"]⟩
theorem rule_27fb002d2d23_59 (x : Record) :
    review check_27fb002d2d23_59 x = .missing ↔ gap check_27fb002d2d23_59 x :=
  missing_iff check_27fb002d2d23_59 x
example : tests check_27fb002d2d23_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第四十三条（节选）　人民法院应当强化执行难源头治理和执行案件流程关键节点管理，提高执行质效。
并列两项任务
-/
def check_b04f1925291a_43 : Rule := ⟨"人民法院", "强化执行难源头治理和执行案件流程关键节点管理", "提高执行质效", []⟩
theorem rule_b04f1925291a_43 (x : Record) :
    review check_b04f1925291a_43 x = .missing ↔ gap check_b04f1925291a_43 x :=
  missing_iff check_b04f1925291a_43 x
example : tests check_b04f1925291a_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第二十九条（节选）　供电企业应当配合政府完成老旧小区一户一表改造，改造费用由政府相关部门明确经费来源。
并列两项任务
-/
def check_ceb74e470c72_29 : Rule := ⟨"供电企业", "配合政府完成老旧小区一户一表改造", "改造费用由政府相关部门明确经费来源", []⟩
theorem rule_ceb74e470c72_29 (x : Record) :
    review check_ceb74e470c72_29 x = .missing ↔ gap check_ceb74e470c72_29 x :=
  missing_iff check_ceb74e470c72_29 x
example : tests check_ceb74e470c72_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十九条（节选）　政府设立的研究开发机构、高等院校和国有企业应当建立符合科技成果转化工作特点的职称评定、岗位管理和考核评价制度，完善收入分配激励约束机制。
并列两项任务
-/
def check_b231509666f4_19 : Rule := ⟨"政府设立的研究开发机构、高等院校和国有企业", "建立符合科技成果转化工作特点的职称评定、岗位管理和考核评价制度", "完善收入分配激励约束机制", []⟩
theorem rule_b231509666f4_19 (x : Record) :
    review check_b231509666f4_19 x = .missing ↔ gap check_b231509666f4_19 x :=
  missing_iff check_b231509666f4_19 x
example : tests check_b231509666f4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第五十八条（节选）　县级以上人民政府应当加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集和共享；
并列两项任务
-/
def check_cc23b9ca1c1b_58 : Rule := ⟨"县级以上人民政府", "加快推进养老服务领域社会信用体系建设", "加强养老服务信用信息的记录、归集和共享", []⟩
theorem rule_cc23b9ca1c1b_58 (x : Record) :
    review check_cc23b9ca1c1b_58 x = .missing ↔ gap check_cc23b9ca1c1b_58 x :=
  missing_iff check_cc23b9ca1c1b_58 x
example : tests check_cc23b9ca1c1b_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第四条（节选）　县级以上人民政府应当建立健全农村扶贫开发工作协调机制，统筹推进专项扶贫、行业扶贫和社会扶贫；
并列两项任务
-/
def check_d2f1038df957_4 : Rule := ⟨"县级以上人民政府", "建立健全农村扶贫开发工作协调机制", "统筹推进专项扶贫、行业扶贫和社会扶贫", []⟩
theorem rule_d2f1038df957_4 (x : Record) :
    review check_d2f1038df957_4 x = .missing ↔ gap check_d2f1038df957_4 x :=
  missing_iff check_d2f1038df957_4 x
example : tests check_d2f1038df957_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第八条（节选）　各级人民政府应当发挥本地资源优势，优化用能结构，提高新能源和可再生能源在农村能源消费中的比重；
并列三项任务
-/
def check_81a17cc5c82d_8 : Rule := ⟨"各级人民政府", "发挥本地资源优势", "优化用能结构", ["提高新能源和可再生能源在农村能源消费中的比重"]⟩
theorem rule_81a17cc5c82d_8 (x : Record) :
    review check_81a17cc5c82d_8 x = .missing ↔ gap check_81a17cc5c82d_8 x :=
  missing_iff check_81a17cc5c82d_8 x
example : tests check_81a17cc5c82d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十五条（节选）　生产经营单位和个人应当制定沼气、秸秆气安全事故应急预案，加强对维护人员沼气、秸秆气安全知识和技能的培训，并定期组织演练；
并列三项任务
-/
def check_81a17cc5c82d_25 : Rule := ⟨"生产经营单位和个人", "制定沼气、秸秆气安全事故应急预案", "加强对维护人员沼气、秸秆气安全知识和技能的培训", ["并定期组织演练"]⟩
theorem rule_81a17cc5c82d_25 (x : Record) :
    review check_81a17cc5c82d_25 x = .missing ↔ gap check_81a17cc5c82d_25 x :=
  missing_iff check_81a17cc5c82d_25 x
example : tests check_81a17cc5c82d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十九条（节选）　有关人民政府应当采取保护措施，设立地理界标和警示标志。
并列两项任务
-/
def check_8a8a1fd97796_19 : Rule := ⟨"有关人民政府", "采取保护措施", "设立地理界标和警示标志", []⟩
theorem rule_8a8a1fd97796_19 (x : Record) :
    review check_8a8a1fd97796_19 x = .missing ↔ gap check_8a8a1fd97796_19 x :=
  missing_iff check_8a8a1fd97796_19 x
example : tests check_8a8a1fd97796_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第四条（节选）　法人、其他组织应当建立健全订立和履行合同的审批、登记、检查、考核、统计和档案等制度，加强对本单位合同的管理。
并列两项任务
-/
def check_997b5354c23e_4 : Rule := ⟨"法人、其他组织", "建立健全订立和履行合同的审批、登记、检查、考核、统计和档案等制度", "加强对本单位合同的管理", []⟩
theorem rule_997b5354c23e_4 (x : Record) :
    review check_997b5354c23e_4 x = .missing ↔ gap check_997b5354c23e_4 x :=
  missing_iff check_997b5354c23e_4 x
example : tests check_997b5354c23e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第十六条（节选）　公共服务场所的主管部门和管理人应当建立防范性骚扰的预防和干预机制，及时处理有关性骚扰的投诉，协助有关部门做好相关案件调查处置工作。
并列三项任务
-/
def check_572ccde5d809_16 : Rule := ⟨"公共服务场所的主管部门和管理人", "建立防范性骚扰的预防和干预机制", "及时处理有关性骚扰的投诉", ["协助有关部门做好相关案件调查处置工作"]⟩
theorem rule_572ccde5d809_16 (x : Record) :
    review check_572ccde5d809_16 x = .missing ↔ gap check_572ccde5d809_16 x :=
  missing_iff check_572ccde5d809_16 x
example : tests check_572ccde5d809_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十三条（节选）　企业、事业单位、社会组织应当建立健全职工（代表）大会以及其他形式的民主管理制度，保障职工依法行使民主选举、民主协商、民主决策、民主管理和民主监督权利。
并列两项任务
-/
def check_78619d819541_33 : Rule := ⟨"企业、事业单位、社会组织", "建立健全职工（代表）大会以及其他形式的民主管理制度", "保障职工依法行使民主选举、民主协商、民主决策、民主管理和民主监督权利", []⟩
theorem rule_78619d819541_33 (x : Record) :
    review check_78619d819541_33 x = .missing ↔ gap check_78619d819541_33 x :=
  missing_iff check_78619d819541_33 x
example : tests check_78619d819541_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第二十五条（节选）　寄宿制学校应当建立夜间值班和安全巡查制度，加强对未成年人宿舍的安全管理。
并列两项任务
-/
def check_48f5db816f89_25 : Rule := ⟨"寄宿制学校", "建立夜间值班和安全巡查制度", "加强对未成年人宿舍的安全管理", []⟩
theorem rule_48f5db816f89_25 (x : Record) :
    review check_48f5db816f89_25 x = .missing ↔ gap check_48f5db816f89_25 x :=
  missing_iff check_48f5db816f89_25 x
example : tests check_48f5db816f89_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十五条（节选）　其他人民团体和有关社会组织应当发挥各自优势，参与未成年人保护工作。
并列两项任务
-/
def check_48f5db816f89_35 : Rule := ⟨"其他人民团体和有关社会组织", "发挥各自优势", "参与未成年人保护工作", []⟩
theorem rule_48f5db816f89_35 (x : Record) :
    review check_48f5db816f89_35 x = .missing ↔ gap check_48f5db816f89_35 x :=
  missing_iff check_48f5db816f89_35 x
example : tests check_48f5db816f89_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十六条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当依法履行职责，保障未成年人合法权益。
并列两项任务
-/
def check_48f5db816f89_76 : Rule := ⟨"公安机关、人民检察院、人民法院和司法行政部门", "依法履行职责", "保障未成年人合法权益", []⟩
theorem rule_48f5db816f89_76 (x : Record) :
    review check_48f5db816f89_76 x = .missing ↔ gap check_48f5db816f89_76 x :=
  missing_iff check_48f5db816f89_76 x
example : tests check_48f5db816f89_76 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第八条（节选）　省人民政府应当加大公益林保护支持力度，完善重点生态功能区转移支付政策，加强对重点生态功能区转移支付资金的管理，落实各项补助资金。
并列四项任务
-/
def check_f705b04fed9c_8 : Rule := ⟨"省人民政府", "加大公益林保护支持力度", "完善重点生态功能区转移支付政策", ["加强对重点生态功能区转移支付资金的管理", "落实各项补助资金"]⟩
theorem rule_f705b04fed9c_8 (x : Record) :
    review check_f705b04fed9c_8 x = .missing ↔ gap check_f705b04fed9c_8 x :=
  missing_iff check_f705b04fed9c_8 x
example : tests check_f705b04fed9c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十七条（节选）　省、市林业行政部门应当帮助民族自治地方制定林业发展规划，调整林业结构，扶持林业产业化经营，增加林业保护、建设的资金投入。
并列四项任务
-/
def check_7db03e26753f_17 : Rule := ⟨"省、市林业行政部门", "帮助民族自治地方制定林业发展规划", "调整林业结构", ["扶持林业产业化经营", "增加林业保护、建设的资金投入"]⟩
theorem rule_7db03e26753f_17 (x : Record) :
    review check_7db03e26753f_17 x = .missing ↔ gap check_7db03e26753f_17 x :=
  missing_iff check_7db03e26753f_17 x
example : tests check_7db03e26753f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十八条（节选）　省和市、州水行政部门及有关部门应当帮助民族自治地方做好大中型水利水电工程项目的申报立项工作，加大民族自治地方主要江河水电资源的开发力度。
并列两项任务
-/
def check_7db03e26753f_18 : Rule := ⟨"省和市、州水行政部门及有关部门", "帮助民族自治地方做好大中型水利水电工程项目的申报立项工作", "加大民族自治地方主要江河水电资源的开发力度", []⟩
theorem rule_7db03e26753f_18 (x : Record) :
    review check_7db03e26753f_18 x = .missing ↔ gap check_7db03e26753f_18 x :=
  missing_iff check_7db03e26753f_18 x
example : tests check_7db03e26753f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十六条（节选）　省、市教育行政部门应当帮助民族自治地方办好各级各类学校，发展普通高中教育、职业教育、成人教育和现代远程教育；
并列两项任务
-/
def check_7db03e26753f_26 : Rule := ⟨"省、市教育行政部门", "帮助民族自治地方办好各级各类学校", "发展普通高中教育、职业教育、成人教育和现代远程教育", []⟩
theorem rule_7db03e26753f_26 (x : Record) :
    review check_7db03e26753f_26 x = .missing ↔ gap check_7db03e26753f_26 x :=
  missing_iff check_7db03e26753f_26 x
example : tests check_7db03e26753f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十九条（节选）　各级人民政府应当加强节水型社会建设，推动发展节水型农业、工业和服务业，开展节约用水宣传教育，提高全民节约用水意识；
并列四项任务
-/
def check_0c3c655e3f95_39 : Rule := ⟨"各级人民政府", "加强节水型社会建设", "推动发展节水型农业、工业和服务业", ["开展节约用水宣传教育", "提高全民节约用水意识"]⟩
theorem rule_0c3c655e3f95_39 (x : Record) :
    review check_0c3c655e3f95_39 x = .missing ↔ gap check_0c3c655e3f95_39 x :=
  missing_iff check_0c3c655e3f95_39 x
example : tests check_0c3c655e3f95_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第五条（节选）　各级人民政府应当加强湿地保护宣传教育，普及湿地保护法律法规和科学知识；
并列两项任务
-/
def check_33c0bf768101_5 : Rule := ⟨"各级人民政府", "加强湿地保护宣传教育", "普及湿地保护法律法规和科学知识", []⟩
theorem rule_33c0bf768101_5 (x : Record) :
    review check_33c0bf768101_5 x = .missing ↔ gap check_33c0bf768101_5 x :=
  missing_iff check_33c0bf768101_5 x
example : tests check_33c0bf768101_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第十六条（节选）　县级以上人民政府应当培育和创建具有本地特色的劳务品牌，提升劳务市场竞争力；
并列两项任务
-/
def check_dfe0c77d9a1e_16 : Rule := ⟨"县级以上人民政府", "培育和创建具有本地特色的劳务品牌", "提升劳务市场竞争力", []⟩
theorem rule_dfe0c77d9a1e_16 (x : Record) :
    review check_dfe0c77d9a1e_16 x = .missing ↔ gap check_dfe0c77d9a1e_16 x :=
  missing_iff check_dfe0c77d9a1e_16 x
example : tests check_dfe0c77d9a1e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第四十九条（节选）　铁路护路联防机构应当组织实施和监督指导铁路护路联防工作，开展铁路沿线治安整治活动，管理专职铁路护路联防队伍，防范和制止危害铁路安全的行为。
并列四项任务
-/
def check_977271dc10d2_49 : Rule := ⟨"铁路护路联防机构", "组织实施和监督指导铁路护路联防工作", "开展铁路沿线治安整治活动", ["管理专职铁路护路联防队伍", "防范和制止危害铁路安全的行为"]⟩
theorem rule_977271dc10d2_49 (x : Record) :
    review check_977271dc10d2_49 x = .missing ↔ gap check_977271dc10d2_49 x :=
  missing_iff check_977271dc10d2_49 x
example : tests check_977271dc10d2_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十七条（节选）　省人民政府自然资源部门应当建立开发区工业用地保障机制，优先保障开发区主导产业特别是先进制造业合理用地，探索增加混合产业用地供给。
并列三项任务
-/
def check_a2f21c192f35_17 : Rule := ⟨"省人民政府自然资源部门", "建立开发区工业用地保障机制", "优先保障开发区主导产业特别是先进制造业合理用地", ["探索增加混合产业用地供给"]⟩
theorem rule_a2f21c192f35_17 (x : Record) :
    review check_a2f21c192f35_17 x = .missing ↔ gap check_a2f21c192f35_17 x :=
  missing_iff check_a2f21c192f35_17 x
example : tests check_a2f21c192f35_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第三十条（节选）　发展改革、数据主管部门应当做好规划组织实施工作，统筹协调推进数据产业发展；
并列两项任务
-/
def check_178da1c14f8d_30 : Rule := ⟨"发展改革、数据主管部门", "做好规划组织实施工作", "统筹协调推进数据产业发展", []⟩
theorem rule_178da1c14f8d_30 (x : Record) :
    review check_178da1c14f8d_30 x = .missing ↔ gap check_178da1c14f8d_30 x :=
  missing_iff check_178da1c14f8d_30 x
example : tests check_178da1c14f8d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十七条（节选）　通信、网信等有关部门应当加快新一代固定宽带网络、移动通信网络等信息网络基础设施建设，提高移动物联网物联接入能力。
并列两项任务
-/
def check_178da1c14f8d_47 : Rule := ⟨"通信、网信等有关部门", "加快新一代固定宽带网络、移动通信网络等信息网络基础设施建设", "提高移动物联网物联接入能力", []⟩
theorem rule_178da1c14f8d_47 (x : Record) :
    review check_178da1c14f8d_47 x = .missing ↔ gap check_178da1c14f8d_47 x :=
  missing_iff check_178da1c14f8d_47 x
example : tests check_178da1c14f8d_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十六条（节选）　发展改革、市场监管等主管部门应当建立健全守信激励和失信惩戒机制，规范信用信息的归集、存储和使用。
并列两项任务
-/
def check_7b990d1ddba2_36 : Rule := ⟨"发展改革、市场监管等主管部门", "建立健全守信激励和失信惩戒机制", "规范信用信息的归集、存储和使用", []⟩
theorem rule_7b990d1ddba2_36 (x : Record) :
    review check_7b990d1ddba2_36 x = .missing ↔ gap check_7b990d1ddba2_36 x :=
  missing_iff check_7b990d1ddba2_36 x
example : tests check_7b990d1ddba2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十五条（节选）　各级林木种苗管理机构应当加强技术指导，提供技术服务。
并列两项任务
-/
def check_72699bfb0296_15 : Rule := ⟨"各级林木种苗管理机构", "加强技术指导", "提供技术服务", []⟩
theorem rule_72699bfb0296_15 (x : Record) :
    review check_72699bfb0296_15 x = .missing ↔ gap check_72699bfb0296_15 x :=
  missing_iff check_72699bfb0296_15 x
example : tests check_72699bfb0296_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第三十七条（节选）　省、市（州）人民政府标准化行政主管部门应当运用大数据、互联网、人工智能等信息化手段，优化标准化工作流程，提供便利的标准文献信息查询公共服务。
并列三项任务
-/
def check_b3cc62ac21d0_37 : Rule := ⟨"省、市（州）人民政府标准化行政主管部门", "运用大数据、互联网、人工智能等信息化手段", "优化标准化工作流程", ["提供便利的标准文献信息查询公共服务"]⟩
theorem rule_b3cc62ac21d0_37 (x : Record) :
    review check_b3cc62ac21d0_37 x = .missing ↔ gap check_b3cc62ac21d0_37 x :=
  missing_iff check_b3cc62ac21d0_37 x
example : tests check_b3cc62ac21d0_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十七条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案管理工作机制，统筹处理本单位、本系统、本行业档案工作重大问题和重要事项；
并列两项任务
-/
def check_bc9a48e43f00_17 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立健全档案管理工作机制", "统筹处理本单位、本系统、本行业档案工作重大问题和重要事项", []⟩
theorem rule_bc9a48e43f00_17 (x : Record) :
    review check_bc9a48e43f00_17 x = .missing ↔ gap check_bc9a48e43f00_17 x :=
  missing_iff check_bc9a48e43f00_17 x
example : tests check_bc9a48e43f00_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第二十一条（节选）　新闻出版、广播电视、文化和旅游等部门应当建立健全法治文化作品创作扶持机制，支持优秀法治文化作品的创作生产。
并列两项任务
-/
def check_6c35e2814077_21 : Rule := ⟨"新闻出版、广播电视、文化和旅游等部门", "建立健全法治文化作品创作扶持机制", "支持优秀法治文化作品的创作生产", []⟩
theorem rule_6c35e2814077_21 (x : Record) :
    review check_6c35e2814077_21 x = .missing ↔ gap check_6c35e2814077_21 x :=
  missing_iff check_6c35e2814077_21 x
example : tests check_6c35e2814077_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十二条（节选）　瓶装燃气经营者应当加强对燃气充装、运输、配送车辆的安全管理和送气服务人员的培训，完善配送服务规范。
并列两项任务
-/
def check_35cd305b4b5f_32 : Rule := ⟨"瓶装燃气经营者", "加强对燃气充装、运输、配送车辆的安全管理和送气服务人员的培训", "完善配送服务规范", []⟩
theorem rule_35cd305b4b5f_32 (x : Record) :
    review check_35cd305b4b5f_32 x = .missing ↔ gap check_35cd305b4b5f_32 x :=
  missing_iff check_35cd305b4b5f_32 x
example : tests check_35cd305b4b5f_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第十三条（节选）　供水单位应当建立健全生活饮用水卫生管理制度，配备专（兼）职人员负责日常卫生管理工作。
并列两项任务
-/
def check_793aa82f8cb6_13 : Rule := ⟨"供水单位", "建立健全生活饮用水卫生管理制度", "配备专（兼）职人员负责日常卫生管理工作", []⟩
theorem rule_793aa82f8cb6_13 (x : Record) :
    review check_793aa82f8cb6_13 x = .missing ↔ gap check_793aa82f8cb6_13 x :=
  missing_iff check_793aa82f8cb6_13 x
example : tests check_793aa82f8cb6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第四十一条（节选）　接到举报的有关部门应当及时处理并对举报人的相关信息予以保密，保护举报人的合法权益。
并列两项任务
-/
def check_85c5596222b0_41 : Rule := ⟨"接到举报的有关部门", "及时处理并对举报人的相关信息予以保密", "保护举报人的合法权益", []⟩
theorem rule_85c5596222b0_41 (x : Record) :
    review check_85c5596222b0_41 x = .missing ↔ gap check_85c5596222b0_41 x :=
  missing_iff check_85c5596222b0_41 x
example : tests check_85c5596222b0_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第十条（节选）　县级以上人民政府及有关部门应当鼓励支持作品创作和传播，引导权利人依法进行著作权登记；
并列两项任务
-/
def check_564b468649c5_10 : Rule := ⟨"县级以上人民政府及有关部门", "鼓励支持作品创作和传播", "引导权利人依法进行著作权登记", []⟩
theorem rule_564b468649c5_10 (x : Record) :
    review check_564b468649c5_10 x = .missing ↔ gap check_564b468649c5_10 x :=
  missing_iff check_564b468649c5_10 x
example : tests check_564b468649c5_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第十二条（节选）　县级以上人民政府及有关部门应当推进商标品牌建设，支持企业制定符合自身发展特点的商标战略，培育高知名度的商标品牌；
并列三项任务
-/
def check_564b468649c5_12 : Rule := ⟨"县级以上人民政府及有关部门", "推进商标品牌建设", "支持企业制定符合自身发展特点的商标战略", ["培育高知名度的商标品牌"]⟩
theorem rule_564b468649c5_12 (x : Record) :
    review check_564b468649c5_12 x = .missing ↔ gap check_564b468649c5_12 x :=
  missing_iff check_564b468649c5_12 x
example : tests check_564b468649c5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三十三条（节选）　负有知识产权管理职责的部门、人民法院、人民检察院、公安机关、司法行政部门应当建立健全知识产权行政执法与司法衔接机制，完善信息共享、线索通报、典型案例研讨、协调配合等会商工作制度。
并列两项任务
-/
def check_564b468649c5_33 : Rule := ⟨"负有知识产权管理职责的部门、人民法院、人民检察院、公安机关、司法行政部门", "建立健全知识产权行政执法与司法衔接机制", "完善信息共享、线索通报、典型案例研讨、协调配合等会商工作制度", []⟩
theorem rule_564b468649c5_33 (x : Record) :
    review check_564b468649c5_33 x = .missing ↔ gap check_564b468649c5_33 x :=
  missing_iff check_564b468649c5_33 x
example : tests check_564b468649c5_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第五十条（节选）　负有知识产权管理职责的部门应当建立健全知识产权违法行为投诉、举报机制，鼓励社会公众对知识产权违法行为进行投诉、举报；
并列两项任务
-/
def check_564b468649c5_50 : Rule := ⟨"负有知识产权管理职责的部门", "建立健全知识产权违法行为投诉、举报机制", "鼓励社会公众对知识产权违法行为进行投诉、举报", []⟩
theorem rule_564b468649c5_50 (x : Record) :
    review check_564b468649c5_50 x = .missing ↔ gap check_564b468649c5_50 x :=
  missing_iff check_564b468649c5_50 x
example : tests check_564b468649c5_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第六条（节选）　省人民政府应当加大对流域综合治理项目、水利工程管护和节水工作的各项投入，保障流域综合治理目标的实现。
并列两项任务
-/
def check_ae6cbba6408a_6 : Rule := ⟨"省人民政府", "加大对流域综合治理项目、水利工程管护和节水工作的各项投入", "保障流域综合治理目标的实现", []⟩
theorem rule_ae6cbba6408a_6 (x : Record) :
    review check_ae6cbba6408a_6 x = .missing ↔ gap check_ae6cbba6408a_6 x :=
  missing_iff check_ae6cbba6408a_6 x
example : tests check_ae6cbba6408a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第十三条（节选）　省人民政府科学技术行政部门应当建立多渠道选题机制，鼓励科学技术人员围绕非共识、新兴和交叉学科等方向进行自由探索；
并列两项任务
-/
def check_f2dfcc3c08bb_13 : Rule := ⟨"省人民政府科学技术行政部门", "建立多渠道选题机制", "鼓励科学技术人员围绕非共识、新兴和交叉学科等方向进行自由探索", []⟩
theorem rule_f2dfcc3c08bb_13 (x : Record) :
    review check_f2dfcc3c08bb_13 x = .missing ↔ gap check_f2dfcc3c08bb_13 x :=
  missing_iff check_f2dfcc3c08bb_13 x
example : tests check_f2dfcc3c08bb_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第九条（节选）　工会、共青团、妇联等群团组织应当发挥各自优势，组织开展红色资源保护传承相关工作。
并列两项任务
-/
def check_746700117999_9 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自优势", "组织开展红色资源保护传承相关工作", []⟩
theorem rule_746700117999_9 (x : Record) :
    review check_746700117999_9 x = .missing ↔ gap check_746700117999_9 x :=
  missing_iff check_746700117999_9 x
example : tests check_746700117999_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第二十四条（节选）　市（州）、县（市、区）人民政府应当整合社会资源，制定鼓励政策，扶持农村互助老人幸福院和城镇社区老年人日间照料中心等建设。
并列三项任务
-/
def check_7f384622ee36_24 : Rule := ⟨"市（州）、县（市、区）人民政府", "整合社会资源", "制定鼓励政策", ["扶持农村互助老人幸福院和城镇社区老年人日间照料中心等建设"]⟩
theorem rule_7f384622ee36_24 (x : Record) :
    review check_7f384622ee36_24 x = .missing ↔ gap check_7f384622ee36_24 x :=
  missing_iff check_7f384622ee36_24 x
example : tests check_7f384622ee36_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十二条（节选）　职业学校应当设立毕业生就业指导服务机构，开展职业指导、创业培训和就业服务。
并列两项任务
-/
def check_19d7ba6ff740_22 : Rule := ⟨"职业学校", "设立毕业生就业指导服务机构", "开展职业指导、创业培训和就业服务", []⟩
theorem rule_19d7ba6ff740_22 (x : Record) :
    review check_19d7ba6ff740_22 x = .missing ↔ gap check_19d7ba6ff740_22 x :=
  missing_iff check_19d7ba6ff740_22 x
example : tests check_19d7ba6ff740_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第五条（节选）　企业、事业单位、社会组织应当保障职工代表大会依法行使职权，执行职工代表大会的决议、决定等，接受职工代表大会和职工代表的民主监督。
并列三项任务
-/
def check_90463e8bf2b2_5 : Rule := ⟨"企业、事业单位、社会组织", "保障职工代表大会依法行使职权", "执行职工代表大会的决议、决定等", ["接受职工代表大会和职工代表的民主监督"]⟩
theorem rule_90463e8bf2b2_5 (x : Record) :
    review check_90463e8bf2b2_5 x = .missing ↔ gap check_90463e8bf2b2_5 x :=
  missing_iff check_90463e8bf2b2_5 x
example : tests check_90463e8bf2b2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第八条（节选）　省、市（州）人民政府应当支持防震减灾科学技术研究，推广应用先进的科学技术成果，提高防震减灾科技水平。
并列三项任务
-/
def check_6f8d478bc6cb_8 : Rule := ⟨"省、市（州）人民政府", "支持防震减灾科学技术研究", "推广应用先进的科学技术成果", ["提高防震减灾科技水平"]⟩
theorem rule_6f8d478bc6cb_8 (x : Record) :
    review check_6f8d478bc6cb_8 x = .missing ↔ gap check_6f8d478bc6cb_8 x :=
  missing_iff check_6f8d478bc6cb_8 x
example : tests check_6f8d478bc6cb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府及其有关部门应当完善国有陇剧院团（演出团体）体制机制，支持其创新发展，提升创演质量、管理水平和服务效能。
并列三项任务
-/
def check_41afca0ff24d_10 : Rule := ⟨"省人民政府和陇剧流传、分布的相关市、县（区）人民政府及其有关部门", "完善国有陇剧院团（演出团体）体制机制", "支持其创新发展", ["提升创演质量、管理水平和服务效能"]⟩
theorem rule_41afca0ff24d_10 (x : Record) :
    review check_41afca0ff24d_10 x = .missing ↔ gap check_41afca0ff24d_10 x :=
  missing_iff check_41afca0ff24d_10 x
example : tests check_41afca0ff24d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十九条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门应当开展陇剧编剧、导演、作曲、表演、舞美、评论等优秀陇剧人才的选拔培养，建立陇剧人才库。
并列两项任务
-/
def check_41afca0ff24d_19 : Rule := ⟨"省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "开展陇剧编剧、导演、作曲、表演、舞美、评论等优秀陇剧人才的选拔培养", "建立陇剧人才库", []⟩
theorem rule_41afca0ff24d_19 (x : Record) :
    review check_41afca0ff24d_19 x = .missing ↔ gap check_41afca0ff24d_19 x :=
  missing_iff check_41afca0ff24d_19 x
example : tests check_41afca0ff24d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第二十三条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门应当加强陇剧剧目表演、历史档案、文献资料等文化数字基础设施和服务平台建设，建立陇剧资源数据库和信息共享交流网络平台。
并列两项任务
-/
def check_41afca0ff24d_23 : Rule := ⟨"省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "加强陇剧剧目表演、历史档案、文献资料等文化数字基础设施和服务平台建设", "建立陇剧资源数据库和信息共享交流网络平台", []⟩
theorem rule_41afca0ff24d_23 (x : Record) :
    review check_41afca0ff24d_23 x = .missing ↔ gap check_41afca0ff24d_23 x :=
  missing_iff check_41afca0ff24d_23 x
example : tests check_41afca0ff24d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第六条（节选）　管委会、麦积区人民政府和风景名胜区内的镇人民政府应当指导村民委员会组织制定村规民约，鼓励村民参与风景名胜区保护工作。
并列两项任务
-/
def check_d24f97614274_6 : Rule := ⟨"管委会、麦积区人民政府和风景名胜区内的镇人民政府", "指导村民委员会组织制定村规民约", "鼓励村民参与风景名胜区保护工作", []⟩
theorem rule_d24f97614274_6 (x : Record) :
    review check_d24f97614274_6 x = .missing ↔ gap check_d24f97614274_6 x :=
  missing_iff check_d24f97614274_6 x
example : tests check_d24f97614274_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第五十六条（节选）　临夏州、兰州市、白银市人民政府应当加强水运污染防治工作，制定船舶码头污染防治计划，统筹建设船舶污染物接收转运处置设施；
并列三项任务
-/
def check_480693c61ae8_56 : Rule := ⟨"临夏州、兰州市、白银市人民政府", "加强水运污染防治工作", "制定船舶码头污染防治计划", ["统筹建设船舶污染物接收转运处置设施"]⟩
theorem rule_480693c61ae8_56 (x : Record) :
    review check_480693c61ae8_56 x = .missing ↔ gap check_480693c61ae8_56 x :=
  missing_iff check_480693c61ae8_56 x
example : tests check_480693c61ae8_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
