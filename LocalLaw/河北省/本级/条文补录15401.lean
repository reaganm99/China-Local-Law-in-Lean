import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第二十七条（节选）　在承德避暑山庄及周围寺庙举办或者从事下列活动，应当经市人民政府文物行政部门同意，报相关部门批准，并在规定的时间、地点、范围内进行：（一）展览；（二）集会、大型宗教活动、文艺演出、体育比赛、培训或者其他有组织的群众性活动；（三）设置通讯、供电、供水、供气、排污等管线及设施；（四）勘察、测量或者设置监测、测量标志及设施；（五）拍摄电影、电视剧。
连续编号分项核对·列举事项的分项归属
-/
def check_110a8015eabd_27 : Rule :=
  ⟨"在承德避暑山庄及周围寺庙举办或者从事下列活动，应当经市人民政府文物行政部门同意，报相关部门批准，并在规定的时间、地点、范围内进行：", .candidate, ["展览", "集会、大型宗教活动、文艺演出、体育比赛、培训或者其他有组织的群众性活动", "设置通讯、供电、供水、供气、排污等管线及设施", "勘察、测量或者设置监测、测量标志及设施", "拍摄电影、电视剧"]⟩
theorem rule_110a8015eabd_27 (e : Evidence) :
    confirmed check_110a8015eabd_27 e = true ↔ e.sameCase = true ∧ e.common check_110a8015eabd_27.head = .yes ∧
      (∃ s ∈ check_110a8015eabd_27.items, matched check_110a8015eabd_27 e s = true) ∧
      (requiresAll check_110a8015eabd_27.mode = true → ∀ s ∈ check_110a8015eabd_27.items, accounted check_110a8015eabd_27 e s = true) :=
  confirmed_iff check_110a8015eabd_27 e
set_option maxRecDepth 4096 in
example : tests check_110a8015eabd_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第九条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入省人民代表大会会议议程的各项议案、报告的修改意见；（二）涉及解决代表本人及其亲属个人问题的；（三）代表本人的或者代转人民群众的申诉、控告和检举类来信的；（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_4a7ff8c618e2_9 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入省人民代表大会会议议程的各项议案、报告的修改意见", "涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_4a7ff8c618e2_9 (e : Evidence) :
    confirmed check_4a7ff8c618e2_9 e = true ↔ e.sameCase = true ∧ e.common check_4a7ff8c618e2_9.head = .yes ∧
      (∃ s ∈ check_4a7ff8c618e2_9.items, matched check_4a7ff8c618e2_9 e s = true) ∧
      (requiresAll check_4a7ff8c618e2_9.mode = true → ∀ s ∈ check_4a7ff8c618e2_9.items, accounted check_4a7ff8c618e2_9 e s = true) :=
  confirmed_iff check_4a7ff8c618e2_9 e
set_option maxRecDepth 4096 in
example : tests check_4a7ff8c618e2_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第四条（节选）　检察机关办理公益诉讼案件，可以通过以下方式收集证据、核实情况：（一）查阅、摘抄、复制有关行政执法卷宗材料；（二）约见行政执法部门负责人；（三）询问行政机关相关人员以及行政相对人、利害关系人、证人等；（四）收集书证、物证、视听资料、电子数据等证据；（五）咨询专业人员、相关部门或者行业协会等对专门性问题的意见；（六）委托鉴定、评估、审计、检验、检测、监测；（七）勘验物证和现场；（八）其他必要的调查方式。
连续编号分项核对·列举事项的分项归属
-/
def check_8d9f8ee866f8_4 : Rule :=
  ⟨"检察机关办理公益诉讼案件，可以通过以下方式收集证据、核实情况：", .candidate, ["查阅、摘抄、复制有关行政执法卷宗材料", "约见行政执法部门负责人", "询问行政机关相关人员以及行政相对人、利害关系人、证人等", "收集书证、物证、视听资料、电子数据等证据", "咨询专业人员、相关部门或者行业协会等对专门性问题的意见", "委托鉴定、评估、审计、检验、检测、监测", "勘验物证和现场", "其他必要的调查方式"]⟩
theorem rule_8d9f8ee866f8_4 (e : Evidence) :
    confirmed check_8d9f8ee866f8_4 e = true ↔ e.sameCase = true ∧ e.common check_8d9f8ee866f8_4.head = .yes ∧
      (∃ s ∈ check_8d9f8ee866f8_4.items, matched check_8d9f8ee866f8_4 e s = true) ∧
      (requiresAll check_8d9f8ee866f8_4.mode = true → ∀ s ∈ check_8d9f8ee866f8_4.items, accounted check_8d9f8ee866f8_4 e s = true) :=
  confirmed_iff check_8d9f8ee866f8_4 e
set_option maxRecDepth 4096 in
example : tests check_8d9f8ee866f8_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第四条（节选）　常务委员会对司法机关的下列工作实施监督：（一）遵守和执行宪法、法律、法规以及全国人民代表大会及其常务委员会、省人民代表大会及其常务委员会决议、决定情况；（二）司法机关之间和各司法机关内部监督制约机制的建立和落实情况；（三）省人民代表大会选举及其常务委员会任命的司法人员履行法定职责情况；（四）办理省人民代表大会代表提出的有关司法工作的建议、批评、意见情况；（五）办理公民、法人和其他组织申诉、控告或者检举情况；（六）司法责任追究情况；（七）依法需要监督的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_65abac0ec069_4 : Rule :=
  ⟨"常务委员会对司法机关的下列工作实施监督：", .candidate, ["遵守和执行宪法、法律、法规以及全国人民代表大会及其常务委员会、省人民代表大会及其常务委员会决议、决定情况", "司法机关之间和各司法机关内部监督制约机制的建立和落实情况", "省人民代表大会选举及其常务委员会任命的司法人员履行法定职责情况", "办理省人民代表大会代表提出的有关司法工作的建议、批评、意见情况", "办理公民、法人和其他组织申诉、控告或者检举情况", "司法责任追究情况", "依法需要监督的其他工作"]⟩
theorem rule_65abac0ec069_4 (e : Evidence) :
    confirmed check_65abac0ec069_4 e = true ↔ e.sameCase = true ∧ e.common check_65abac0ec069_4.head = .yes ∧
      (∃ s ∈ check_65abac0ec069_4.items, matched check_65abac0ec069_4 e s = true) ∧
      (requiresAll check_65abac0ec069_4.mode = true → ∀ s ∈ check_65abac0ec069_4.items, accounted check_65abac0ec069_4 e s = true) :=
  confirmed_iff check_65abac0ec069_4 e
set_option maxRecDepth 4096 in
example : tests check_65abac0ec069_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第五条（节选）　常务委员会依法采取下列方式对司法机关工作实施监督：（一）听取和审议专项工作报告；（二）对法律法规实施情况开展执法检查；（三）询问和质询；（四）特定问题调查；（五）撤职案的审议和决定；（六）法律、法规规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_65abac0ec069_5 : Rule :=
  ⟨"常务委员会依法采取下列方式对司法机关工作实施监督：", .candidate, ["听取和审议专项工作报告", "对法律法规实施情况开展执法检查", "询问和质询", "特定问题调查", "撤职案的审议和决定", "法律、法规规定的其他方式"]⟩
theorem rule_65abac0ec069_5 (e : Evidence) :
    confirmed check_65abac0ec069_5 e = true ↔ e.sameCase = true ∧ e.common check_65abac0ec069_5.head = .yes ∧
      (∃ s ∈ check_65abac0ec069_5.items, matched check_65abac0ec069_5 e s = true) ∧
      (requiresAll check_65abac0ec069_5.mode = true → ∀ s ∈ check_65abac0ec069_5.items, accounted check_65abac0ec069_5 e s = true) :=
  confirmed_iff check_65abac0ec069_5 e
set_option maxRecDepth 4096 in
example : tests check_65abac0ec069_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十三条（节选）　司法机关、司法人员对常务委员会的决议、决定、审议意见不予办理、故意拖延或者有其他阻挠、妨碍、抵制监督等行为的，常务委员会视情节轻重，分别作出以下处理：（一）责成司法机关说明情况并限期纠正；（二）责成司法机关依法对相关责任人作出处理；（三）对常务委员会任命的人员，依照法定程序免去或者撤销其职务。
连续编号分项核对·列举事项的分项归属
-/
def check_65abac0ec069_23 : Rule :=
  ⟨"司法机关、司法人员对常务委员会的决议、决定、审议意见不予办理、故意拖延或者有其他阻挠、妨碍、抵制监督等行为的，常务委员会视情节轻重，分别作出以下处理：", .candidate, ["责成司法机关说明情况并限期纠正", "责成司法机关依法对相关责任人作出处理", "对常务委员会任命的人员，依照法定程序免去或者撤销其职务"]⟩
theorem rule_65abac0ec069_23 (e : Evidence) :
    confirmed check_65abac0ec069_23 e = true ↔ e.sameCase = true ∧ e.common check_65abac0ec069_23.head = .yes ∧
      (∃ s ∈ check_65abac0ec069_23.items, matched check_65abac0ec069_23 e s = true) ∧
      (requiresAll check_65abac0ec069_23.mode = true → ∀ s ∈ check_65abac0ec069_23.items, accounted check_65abac0ec069_23 e s = true) :=
  confirmed_iff check_65abac0ec069_23 e
set_option maxRecDepth 4096 in
example : tests check_65abac0ec069_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第五条（节选）　省人民代表大会常务委员会根据有关规定和实际需要听取本级国家机关下列重大事项的报告，必要时可以作出决议、决定：（一）关于国民经济和社会发展计划、预算执行情况；（二）国民经济和社会发展规划纲要实施的中期评估情况；（三）关于国有资产管理情况、政府债务管理情况、预算执行和其他财政收支的审计及查出问题整改情况；（四）年度环境状况和环境保护目标完成情况；（五）省国土空间规划等重要规划的编制、修改及实施情况；（六）推进教育、科学技术、文化、医疗卫生、体育、社会保障等社会事业发展情况；（七）重大自然灾害和事故灾难、重大环境事件和公共卫生事件、重大社会安全事件等的应对处置情况及调查评估报告；（八）办理省人民代表大会代表所提议案及建议、批评和意见的情况；（九）依法应当向省人民代表大会常务委员会报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f9c78d68042c_5 : Rule :=
  ⟨"省人民代表大会常务委员会根据有关规定和实际需要听取本级国家机关下列重大事项的报告，必要时可以作出决议、决定：", .candidate, ["关于国民经济和社会发展计划、预算执行情况", "国民经济和社会发展规划纲要实施的中期评估情况", "关于国有资产管理情况、政府债务管理情况、预算执行和其他财政收支的审计及查出问题整改情况", "年度环境状况和环境保护目标完成情况", "省国土空间规划等重要规划的编制、修改及实施情况", "推进教育、科学技术、文化、医疗卫生、体育、社会保障等社会事业发展情况", "重大自然灾害和事故灾难、重大环境事件和公共卫生事件、重大社会安全事件等的应对处置情况及调查评估报告", "办理省人民代表大会代表所提议案及建议、批评和意见的情况", "依法应当向省人民代表大会常务委员会报告的其他重大事项"]⟩
theorem rule_f9c78d68042c_5 (e : Evidence) :
    confirmed check_f9c78d68042c_5 e = true ↔ e.sameCase = true ∧ e.common check_f9c78d68042c_5.head = .yes ∧
      (∃ s ∈ check_f9c78d68042c_5.items, matched check_f9c78d68042c_5 e s = true) ∧
      (requiresAll check_f9c78d68042c_5.mode = true → ∀ s ∈ check_f9c78d68042c_5.items, accounted check_f9c78d68042c_5 e s = true) :=
  confirmed_iff check_f9c78d68042c_5 e
set_option maxRecDepth 4096 in
example : tests check_f9c78d68042c_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十三条（节选）　企业下列人员应当由职工代表大会选举产生：（一）董事会和监事会中的职工代表；（二）职工代表大会主席团成员和专门委员会成员；（三）依法进入破产程序企业的债权人会议和债权人委员会中的职工代表；（四）企业与工会协商确定应当由职工代表大会民主选举产生的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_0137303619b7_13 : Rule :=
  ⟨"企业下列人员应当由职工代表大会选举产生：", .candidate, ["董事会和监事会中的职工代表", "职工代表大会主席团成员和专门委员会成员", "依法进入破产程序企业的债权人会议和债权人委员会中的职工代表", "企业与工会协商确定应当由职工代表大会民主选举产生的其他人员"]⟩
theorem rule_0137303619b7_13 (e : Evidence) :
    confirmed check_0137303619b7_13 e = true ↔ e.sameCase = true ∧ e.common check_0137303619b7_13.head = .yes ∧
      (∃ s ∈ check_0137303619b7_13.items, matched check_0137303619b7_13 e s = true) ∧
      (requiresAll check_0137303619b7_13.mode = true → ∀ s ∈ check_0137303619b7_13.items, accounted check_0137303619b7_13 e s = true) :=
  confirmed_iff check_0137303619b7_13 e
set_option maxRecDepth 4096 in
example : tests check_0137303619b7_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十四条（节选）　企业下列人员应当接受职工代表大会的民主评议：（一）董事会和监事会中的职工代表；（二）国有、集体及其控股企业的高级管理人员；（三）企业与工会协商确定应当接受职工代表大会民主评议的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_0137303619b7_14 : Rule :=
  ⟨"企业下列人员应当接受职工代表大会的民主评议：", .candidate, ["董事会和监事会中的职工代表", "国有、集体及其控股企业的高级管理人员", "企业与工会协商确定应当接受职工代表大会民主评议的其他人员"]⟩
theorem rule_0137303619b7_14 (e : Evidence) :
    confirmed check_0137303619b7_14 e = true ↔ e.sameCase = true ∧ e.common check_0137303619b7_14.head = .yes ∧
      (∃ s ∈ check_0137303619b7_14.items, matched check_0137303619b7_14 e s = true) ∧
      (requiresAll check_0137303619b7_14.mode = true → ∀ s ∈ check_0137303619b7_14.items, accounted check_0137303619b7_14 e s = true) :=
  confirmed_iff check_0137303619b7_14 e
set_option maxRecDepth 4096 in
example : tests check_0137303619b7_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第十三条（节选）　县级以上人民政府及其有关部门对下列科技成果转化项目及其产品，应当区分情况，采用政府采购、示范推广、资助研究开发、发放用户补贴、发布产业技术指南、利用科技企业孵化服务机构提供孵化服务等方式予以支持：（一）能够显著提高当地产业技术水平和经济效益的；（二）能够显著提高国家安全能力和公共安全水平的；（三）能够促进形成当地经济社会健康发展的新产业的；（四）能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的；（五）能够改善民生和提高公共健康水平的；（六）能够促进现代农业或者农村经济发展的；（七）能够加快少数民族地区、贫困地区经济社会发展的。
连续编号分项核对·列举事项的分项归属
-/
def check_71bf86719977_13 : Rule :=
  ⟨"县级以上人民政府及其有关部门对下列科技成果转化项目及其产品，应当区分情况，采用政府采购、示范推广、资助研究开发、发放用户补贴、发布产业技术指南、利用科技企业孵化服务机构提供孵化服务等方式予以支持：", .candidate, ["能够显著提高当地产业技术水平和经济效益的", "能够显著提高国家安全能力和公共安全水平的", "能够促进形成当地经济社会健康发展的新产业的", "能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的", "能够改善民生和提高公共健康水平的", "能够促进现代农业或者农村经济发展的", "能够加快少数民族地区、贫困地区经济社会发展的"]⟩
theorem rule_71bf86719977_13 (e : Evidence) :
    confirmed check_71bf86719977_13 e = true ↔ e.sameCase = true ∧ e.common check_71bf86719977_13.head = .yes ∧
      (∃ s ∈ check_71bf86719977_13.items, matched check_71bf86719977_13 e s = true) ∧
      (requiresAll check_71bf86719977_13.mode = true → ∀ s ∈ check_71bf86719977_13.items, accounted check_71bf86719977_13 e s = true) :=
  confirmed_iff check_71bf86719977_13 e
set_option maxRecDepth 4096 in
example : tests check_71bf86719977_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第三十五条（节选）　科技成果转化活动享受下列税收优惠政策：（一）经国家认定的高新技术企业减按百分之十五的税率征收企业所得税；（二）企业开发新技术、新产品、新工艺发生的研究开发费用，可以在计算应纳税所得额时加计扣除。
连续编号分项核对·列举事项的分项归属
-/
def check_71bf86719977_35 : Rule :=
  ⟨"科技成果转化活动享受下列税收优惠政策：", .candidate, ["经国家认定的高新技术企业减按百分之十五的税率征收企业所得税", "企业开发新技术、新产品、新工艺发生的研究开发费用，可以在计算应纳税所得额时加计扣除"]⟩
theorem rule_71bf86719977_35 (e : Evidence) :
    confirmed check_71bf86719977_35 e = true ↔ e.sameCase = true ∧ e.common check_71bf86719977_35.head = .yes ∧
      (∃ s ∈ check_71bf86719977_35.items, matched check_71bf86719977_35 e s = true) ∧
      (requiresAll check_71bf86719977_35.mode = true → ∀ s ∈ check_71bf86719977_35.items, accounted check_71bf86719977_35 e s = true) :=
  confirmed_iff check_71bf86719977_35 e
set_option maxRecDepth 4096 in
example : tests check_71bf86719977_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第十四条（节选）　劳动和社会保障监察机构对用人单位、就业服务机构及劳动者遵守劳动和社会保障法律、法规的下列情况实施监察：（一）招收、使用劳动者情况；（二）劳动合同、集体合同的订立、履行情况；（三）劳动者工作时间和休息休假情况；（四）女职工、未成年工劳动特殊保护情况；（五）支付劳动者工资报酬和最低工资情况；（六）社会保险登记、申报和缴费情况；（七）职业介绍、职业培训及职业技能鉴定情况；（八）承办境外承包工程、对外劳务合作、公民个人出境就业的机构维护境外就业人员合法权益情况；（九）建立和完善劳动和社会保障内部规章制度情况；（十）劳动和社会保障法律、法规规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_d625ad9909b8_14 : Rule :=
  ⟨"劳动和社会保障监察机构对用人单位、就业服务机构及劳动者遵守劳动和社会保障法律、法规的下列情况实施监察：", .candidate, ["招收、使用劳动者情况", "劳动合同、集体合同的订立、履行情况", "劳动者工作时间和休息休假情况", "女职工、未成年工劳动特殊保护情况", "支付劳动者工资报酬和最低工资情况", "社会保险登记、申报和缴费情况", "职业介绍、职业培训及职业技能鉴定情况", "承办境外承包工程、对外劳务合作、公民个人出境就业的机构维护境外就业人员合法权益情况", "建立和完善劳动和社会保障内部规章制度情况", "劳动和社会保障法律、法规规定的其他情况"]⟩
theorem rule_d625ad9909b8_14 (e : Evidence) :
    confirmed check_d625ad9909b8_14 e = true ↔ e.sameCase = true ∧ e.common check_d625ad9909b8_14.head = .yes ∧
      (∃ s ∈ check_d625ad9909b8_14.items, matched check_d625ad9909b8_14 e s = true) ∧
      (requiresAll check_d625ad9909b8_14.mode = true → ∀ s ∈ check_d625ad9909b8_14.items, accounted check_d625ad9909b8_14 e s = true) :=
  confirmed_iff check_d625ad9909b8_14 e
set_option maxRecDepth 4096 in
example : tests check_d625ad9909b8_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第二十一条（节选）　医调委主要承担以下工作职责：（一）受理、调查和调解医疗纠纷，提出调解意见；（二）向医疗机构提出预防医疗纠纷的建议；（三）定期向卫生健康、司法行政等部门报告医疗纠纷调解工作开展情况；（四）通过调解工作，宣传相关法律、法规、规章和医学知识；（五）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_fe38963de0b1_21 : Rule :=
  ⟨"医调委主要承担以下工作职责：", .role, ["受理、调查和调解医疗纠纷，提出调解意见", "向医疗机构提出预防医疗纠纷的建议", "定期向卫生健康、司法行政等部门报告医疗纠纷调解工作开展情况", "通过调解工作，宣传相关法律、法规、规章和医学知识", "法律、法规规定的其他职责"]⟩
theorem rule_fe38963de0b1_21 (e : Evidence) :
    confirmed check_fe38963de0b1_21 e = true ↔ e.sameCase = true ∧ e.common check_fe38963de0b1_21.head = .yes ∧
      (∃ s ∈ check_fe38963de0b1_21.items, matched check_fe38963de0b1_21 e s = true) ∧
      (requiresAll check_fe38963de0b1_21.mode = true → ∀ s ∈ check_fe38963de0b1_21.items, accounted check_fe38963de0b1_21 e s = true) :=
  confirmed_iff check_fe38963de0b1_21 e
set_option maxRecDepth 4096 in
example : tests check_fe38963de0b1_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第三十九条（节选）　医疗损害鉴定机构作出的医疗损害鉴定意见应当载明并详细论述下列内容：（一）是否存在医疗损害以及损害程度；（二）是否存在医疗过错；（三）医疗过错与医疗损害是否存在因果关系；（四）医疗过错在医疗损害中的责任程度。
连续编号分项核对·列举事项的分项归属
-/
def check_fe38963de0b1_39 : Rule :=
  ⟨"医疗损害鉴定机构作出的医疗损害鉴定意见应当载明并详细论述下列内容：", .candidate, ["是否存在医疗损害以及损害程度", "是否存在医疗过错", "医疗过错与医疗损害是否存在因果关系", "医疗过错在医疗损害中的责任程度"]⟩
theorem rule_fe38963de0b1_39 (e : Evidence) :
    confirmed check_fe38963de0b1_39 e = true ↔ e.sameCase = true ∧ e.common check_fe38963de0b1_39.head = .yes ∧
      (∃ s ∈ check_fe38963de0b1_39.items, matched check_fe38963de0b1_39 e s = true) ∧
      (requiresAll check_fe38963de0b1_39.mode = true → ∀ s ∈ check_fe38963de0b1_39.items, accounted check_fe38963de0b1_39 e s = true) :=
  confirmed_iff check_fe38963de0b1_39 e
set_option maxRecDepth 4096 in
example : tests check_fe38963de0b1_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第四十八条（节选）　公安机关接到医疗纠纷警情后，应当按照下列规定进行处置：（一）立即组织警力赶赴现场，开展教育疏导，劝阻双方过激行为，经劝阻无效的，应当依法予以制止，控制事态扩大；（二）将扰乱正常医疗秩序等违反社会治安管理的人员带离现场调查，维护医疗秩序；（三）在医疗机构停尸、闹丧，经劝阻无效的，责令停止违法行为，并依法予以处置；（四）依法查处现场发生的违法犯罪行为。
连续编号分项核对·列举事项的分项归属
-/
def check_fe38963de0b1_48 : Rule :=
  ⟨"公安机关接到医疗纠纷警情后，应当按照下列规定进行处置：", .candidate, ["立即组织警力赶赴现场，开展教育疏导，劝阻双方过激行为，经劝阻无效的，应当依法予以制止，控制事态扩大", "将扰乱正常医疗秩序等违反社会治安管理的人员带离现场调查，维护医疗秩序", "在医疗机构停尸、闹丧，经劝阻无效的，责令停止违法行为，并依法予以处置", "依法查处现场发生的违法犯罪行为"]⟩
theorem rule_fe38963de0b1_48 (e : Evidence) :
    confirmed check_fe38963de0b1_48 e = true ↔ e.sameCase = true ∧ e.common check_fe38963de0b1_48.head = .yes ∧
      (∃ s ∈ check_fe38963de0b1_48.items, matched check_fe38963de0b1_48 e s = true) ∧
      (requiresAll check_fe38963de0b1_48.mode = true → ∀ s ∈ check_fe38963de0b1_48.items, accounted check_fe38963de0b1_48 e s = true) :=
  confirmed_iff check_fe38963de0b1_48 e
set_option maxRecDepth 4096 in
example : tests check_fe38963de0b1_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十条（节选）　经营者不得在商品或者包装、装潢上对商品质量作下列引人误解的虚假表示：（一）伪造、冒用认证标志、名优标志、特殊行业标志等质量标志，使用失效、被取消的质量标志；（二）伪造、冒用质量检验合格证明、许可证号、准产证号、商品条码标记或者监制单位；（三）伪造厂名或者伪造、冒用、虚假标注商品的生产地、加工地；（四）虚假标注商品的规格、等级、性能、用途、数量、制作成份和含量；（五）虚假或者模糊标注商品的生产日期、保质期、安全使用期、失效日期；（六）仿造或者销售、使用仿造的防伪标识；（七）擅自使用他人商品上的特殊标识；（八）法律、法规规定应当标明的内容不予标明。
连续编号分项核对·列举禁令的行为命中
-/
def check_6cd6b81ec9d7_10 : Rule :=
  ⟨"经营者不得在商品或者包装、装潢上对商品质量作下列引人误解的虚假表示：", .prohibited, ["伪造、冒用认证标志、名优标志、特殊行业标志等质量标志，使用失效、被取消的质量标志", "伪造、冒用质量检验合格证明、许可证号、准产证号、商品条码标记或者监制单位", "伪造厂名或者伪造、冒用、虚假标注商品的生产地、加工地", "虚假标注商品的规格、等级、性能、用途、数量、制作成份和含量", "虚假或者模糊标注商品的生产日期、保质期、安全使用期、失效日期", "仿造或者销售、使用仿造的防伪标识", "擅自使用他人商品上的特殊标识", "法律、法规规定应当标明的内容不予标明"]⟩
theorem rule_6cd6b81ec9d7_10 (e : Evidence) :
    confirmed check_6cd6b81ec9d7_10 e = true ↔ e.sameCase = true ∧ e.common check_6cd6b81ec9d7_10.head = .yes ∧
      (∃ s ∈ check_6cd6b81ec9d7_10.items, matched check_6cd6b81ec9d7_10 e s = true) ∧
      (requiresAll check_6cd6b81ec9d7_10.mode = true → ∀ s ∈ check_6cd6b81ec9d7_10.items, accounted check_6cd6b81ec9d7_10 e s = true) :=
  confirmed_iff check_6cd6b81ec9d7_10 e
set_option maxRecDepth 4096 in
example : tests check_6cd6b81ec9d7_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十六条（节选）　经营者之间、经营者组织和行业组织不得通过协议、倡议、通知、纪要或者其他手段，实施下列限制或者妨碍公平竞争的联合行为：（一）限定价格或者约定其他不合理的经营条件；（二）分割商品市场；（三）拒绝购买、销售商品或者提供、接受服务。
连续编号分项核对·列举禁令的行为命中
-/
def check_6cd6b81ec9d7_26 : Rule :=
  ⟨"经营者之间、经营者组织和行业组织不得通过协议、倡议、通知、纪要或者其他手段，实施下列限制或者妨碍公平竞争的联合行为：", .prohibited, ["限定价格或者约定其他不合理的经营条件", "分割商品市场", "拒绝购买、销售商品或者提供、接受服务"]⟩
theorem rule_6cd6b81ec9d7_26 (e : Evidence) :
    confirmed check_6cd6b81ec9d7_26 e = true ↔ e.sameCase = true ∧ e.common check_6cd6b81ec9d7_26.head = .yes ∧
      (∃ s ∈ check_6cd6b81ec9d7_26.items, matched check_6cd6b81ec9d7_26 e s = true) ∧
      (requiresAll check_6cd6b81ec9d7_26.mode = true → ∀ s ∈ check_6cd6b81ec9d7_26.items, accounted check_6cd6b81ec9d7_26 e s = true) :=
  confirmed_iff check_6cd6b81ec9d7_26 e
set_option maxRecDepth 4096 in
example : tests check_6cd6b81ec9d7_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十一条（节选）　有下列情形的，县级以上各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整；（二）涉及重要法律、法规实施；（三）涉及人民群众切身利益和社会普遍关注的重大问题；（四）上级人民代表大会及其常务委员会要求开展专项审查；（五）发现某一领域或者某一类别的规范性文件存在共性问题；（六）其他需要进行专项审查的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_947ea75fd192_21 : Rule :=
  ⟨"有下列情形的，县级以上各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：", .candidate, ["涉及党中央决策部署、国家重大改革和政策调整", "涉及重要法律、法规实施", "涉及人民群众切身利益和社会普遍关注的重大问题", "上级人民代表大会及其常务委员会要求开展专项审查", "发现某一领域或者某一类别的规范性文件存在共性问题", "其他需要进行专项审查的情形"]⟩
theorem rule_947ea75fd192_21 (e : Evidence) :
    confirmed check_947ea75fd192_21 e = true ↔ e.sameCase = true ∧ e.common check_947ea75fd192_21.head = .yes ∧
      (∃ s ∈ check_947ea75fd192_21.items, matched check_947ea75fd192_21 e s = true) ∧
      (requiresAll check_947ea75fd192_21.mode = true → ∀ s ∈ check_947ea75fd192_21.items, accounted check_947ea75fd192_21 e s = true) :=
  confirmed_iff check_947ea75fd192_21 e
set_option maxRecDepth 4096 in
example : tests check_947ea75fd192_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十五条（节选）　对规范性文件进行审查，应当审查规范性文件是否存在下列情形：（一）与党中央的重大决策部署和国家重大改革方向不一致；（二）违反《中华人民共和国立法法》规定，对只能由法律规定的事项作出规定；（三）违反法定程序；（四）违反授权决定，超出授权范围；（五）超越权限，限制或者剥夺公民、法人和其他组织合法权利，增加公民、法人和其他组织义务；（六）违法设定行政许可、行政处罚、行政强制，或者对上位法设定的行政许可、行政处罚、行政强制违法作出调整和改变；（七）与上位法的规定不一致，或者与上位法的立法目的、原则相违背，旨在抵消、改变或者规避法律、法规的规定；（八）同上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触；（九）同一层级的规范性文件之间对同一事项的规定不一致，影响规范性文件适用；（十）采取的措施与其目的不符合比例原则；（十一）明显违背社会主义核心价值观和公序良俗；（十二）因现实情况发生重大变化而不宜继续施行的情形；（十三）其他违反法律法规或者明显不适当的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_947ea75fd192_25 : Rule :=
  ⟨"对规范性文件进行审查，应当审查规范性文件是否存在下列情形：", .candidate, ["与党中央的重大决策部署和国家重大改革方向不一致", "违反《中华人民共和国立法法》规定，对只能由法律规定的事项作出规定", "违反法定程序", "违反授权决定，超出授权范围", "超越权限，限制或者剥夺公民、法人和其他组织合法权利，增加公民、法人和其他组织义务", "违法设定行政许可、行政处罚、行政强制，或者对上位法设定的行政许可、行政处罚、行政强制违法作出调整和改变", "与上位法的规定不一致，或者与上位法的立法目的、原则相违背，旨在抵消、改变或者规避法律、法规的规定", "同上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触", "同一层级的规范性文件之间对同一事项的规定不一致，影响规范性文件适用", "采取的措施与其目的不符合比例原则", "明显违背社会主义核心价值观和公序良俗", "因现实情况发生重大变化而不宜继续施行的情形", "其他违反法律法规或者明显不适当的情形"]⟩
theorem rule_947ea75fd192_25 (e : Evidence) :
    confirmed check_947ea75fd192_25 e = true ↔ e.sameCase = true ∧ e.common check_947ea75fd192_25.head = .yes ∧
      (∃ s ∈ check_947ea75fd192_25.items, matched check_947ea75fd192_25 e s = true) ∧
      (requiresAll check_947ea75fd192_25.mode = true → ∀ s ∈ check_947ea75fd192_25.items, accounted check_947ea75fd192_25 e s = true) :=
  confirmed_iff check_947ea75fd192_25 e
set_option maxRecDepth 4096 in
example : tests check_947ea75fd192_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第三十条（节选）　对发展规划实施情况的监督重点是：（一）发展规划实施应当符合党中央和省委的建议精神，贯彻落实省人民代表大会决议要求；（二）主要目标和指标完成情况、重大战略任务和重大工程项目进展情况应当符合发展规划进度安排；（三）发展规划实施情况的监测评估报告应当深入分析存在的主要困难和问题及其原因，对未达到预期进度的指标和任务应当作出说明和解释，提出切实可行的政策措施，推动发展规划顺利完成。
连续编号分项核对·列举事项的分项归属
-/
def check_d0deee9a156b_30 : Rule :=
  ⟨"对发展规划实施情况的监督重点是：", .candidate, ["发展规划实施应当符合党中央和省委的建议精神，贯彻落实省人民代表大会决议要求", "主要目标和指标完成情况、重大战略任务和重大工程项目进展情况应当符合发展规划进度安排", "发展规划实施情况的监测评估报告应当深入分析存在的主要困难和问题及其原因，对未达到预期进度的指标和任务应当作出说明和解释，提出切实可行的政策措施，推动发展规划顺利完成"]⟩
theorem rule_d0deee9a156b_30 (e : Evidence) :
    confirmed check_d0deee9a156b_30 e = true ↔ e.sameCase = true ∧ e.common check_d0deee9a156b_30.head = .yes ∧
      (∃ s ∈ check_d0deee9a156b_30.items, matched check_d0deee9a156b_30 e s = true) ∧
      (requiresAll check_d0deee9a156b_30.mode = true → ∀ s ∈ check_d0deee9a156b_30.items, accounted check_d0deee9a156b_30 e s = true) :=
  confirmed_iff check_d0deee9a156b_30 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第三十七条（节选）　省人民代表大会常务委员会可以根据以下情况，听取省人民政府关于重大经济事项的专项工作报告：（一）中央和省委提出重大经济工作要求；（二）国家和本省出台重大经济政策；（三）国家宏观调控政策调整对本省经济形势形成重大影响；（四）发生重大自然灾害或者给国家财产、集体财产、人民群众生命财产造成严重损失的重大事件；（五）其他有必要报告的重大经济事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d0deee9a156b_37 : Rule :=
  ⟨"省人民代表大会常务委员会可以根据以下情况，听取省人民政府关于重大经济事项的专项工作报告：", .candidate, ["中央和省委提出重大经济工作要求", "国家和本省出台重大经济政策", "国家宏观调控政策调整对本省经济形势形成重大影响", "发生重大自然灾害或者给国家财产、集体财产、人民群众生命财产造成严重损失的重大事件", "其他有必要报告的重大经济事项"]⟩
theorem rule_d0deee9a156b_37 (e : Evidence) :
    confirmed check_d0deee9a156b_37 e = true ↔ e.sameCase = true ∧ e.common check_d0deee9a156b_37.head = .yes ∧
      (∃ s ∈ check_d0deee9a156b_37.items, matched check_d0deee9a156b_37 e s = true) ∧
      (requiresAll check_d0deee9a156b_37.mode = true → ∀ s ∈ check_d0deee9a156b_37.items, accounted check_d0deee9a156b_37 e s = true) :=
  confirmed_iff check_d0deee9a156b_37 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第五十三条（节选）　生产经营单位的从业人员享有下列权利：（一）了解作业场所和工作岗位存在的危险因素、防范措施以及事故应急措施；（二）对安全生产工作提出建议，对存在的问题提出批评、检举、控告；（三）拒绝违章指挥和强令冒险作业；（四）发现直接危及人身安全的紧急情况时，有权停止作业或者在采取可能的应急措施后撤离作业场所；（五）获得并使用符合国家标准或者行业标准的劳动防护用品；（六）因生产安全事故受到损害，除依法享有工伤保险外，依照有关民事法律尚有获得赔偿的权利的，有权提出赔偿要求。
连续编号分项核对·列举事项的分项归属
-/
def check_16c5d607e5bb_53 : Rule :=
  ⟨"生产经营单位的从业人员享有下列权利：", .candidate, ["了解作业场所和工作岗位存在的危险因素、防范措施以及事故应急措施", "对安全生产工作提出建议，对存在的问题提出批评、检举、控告", "拒绝违章指挥和强令冒险作业", "发现直接危及人身安全的紧急情况时，有权停止作业或者在采取可能的应急措施后撤离作业场所", "获得并使用符合国家标准或者行业标准的劳动防护用品", "因生产安全事故受到损害，除依法享有工伤保险外，依照有关民事法律尚有获得赔偿的权利的，有权提出赔偿要求"]⟩
theorem rule_16c5d607e5bb_53 (e : Evidence) :
    confirmed check_16c5d607e5bb_53 e = true ↔ e.sameCase = true ∧ e.common check_16c5d607e5bb_53.head = .yes ∧
      (∃ s ∈ check_16c5d607e5bb_53.items, matched check_16c5d607e5bb_53 e s = true) ∧
      (requiresAll check_16c5d607e5bb_53.mode = true → ∀ s ∈ check_16c5d607e5bb_53.items, accounted check_16c5d607e5bb_53 e s = true) :=
  confirmed_iff check_16c5d607e5bb_53 e
set_option maxRecDepth 4096 in
example : tests check_16c5d607e5bb_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十九条（节选）　常务委员会在下列情况下，可以根据需要组织跟踪检查：（一）带有全局性、长期性的重大问题；（二）执法检查中发现的重大问题；（三）承办单位对常务委员会审议意见研究处理和整改不力的。
连续编号分项核对·列举事项的分项归属
-/
def check_8d5e0ad5b425_39 : Rule :=
  ⟨"常务委员会在下列情况下，可以根据需要组织跟踪检查：", .candidate, ["带有全局性、长期性的重大问题", "执法检查中发现的重大问题", "承办单位对常务委员会审议意见研究处理和整改不力的"]⟩
theorem rule_8d5e0ad5b425_39 (e : Evidence) :
    confirmed check_8d5e0ad5b425_39 e = true ↔ e.sameCase = true ∧ e.common check_8d5e0ad5b425_39.head = .yes ∧
      (∃ s ∈ check_8d5e0ad5b425_39.items, matched check_8d5e0ad5b425_39 e s = true) ∧
      (requiresAll check_8d5e0ad5b425_39.mode = true → ∀ s ∈ check_8d5e0ad5b425_39.items, accounted check_8d5e0ad5b425_39 e s = true) :=
  confirmed_iff check_8d5e0ad5b425_39 e
set_option maxRecDepth 4096 in
example : tests check_8d5e0ad5b425_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第九条（节选）　下列情形，应当以普通话为基本用语：（一）国家机关、社会团体、企业事业单位的公务活动用语；（二）幼儿园、学校及其他教育机构的教育教学和校园用语；（三）广播电台和电视台的播音、主持、采访用语，电影、电视剧和话剧的用语，汉语文音像制品和有声电子出版物的用语；（四）公共服务行业直接面向公众的服务用语；（五）各类会议、展览及其他大型群体性活动的工作用语。
连续编号分项核对·列举事项的分项归属
-/
def check_e8c2bda906c2_9 : Rule :=
  ⟨"下列情形，应当以普通话为基本用语：", .candidate, ["国家机关、社会团体、企业事业单位的公务活动用语", "幼儿园、学校及其他教育机构的教育教学和校园用语", "广播电台和电视台的播音、主持、采访用语，电影、电视剧和话剧的用语，汉语文音像制品和有声电子出版物的用语", "公共服务行业直接面向公众的服务用语", "各类会议、展览及其他大型群体性活动的工作用语"]⟩
theorem rule_e8c2bda906c2_9 (e : Evidence) :
    confirmed check_e8c2bda906c2_9 e = true ↔ e.sameCase = true ∧ e.common check_e8c2bda906c2_9.head = .yes ∧
      (∃ s ∈ check_e8c2bda906c2_9.items, matched check_e8c2bda906c2_9 e s = true) ∧
      (requiresAll check_e8c2bda906c2_9.mode = true → ∀ s ∈ check_e8c2bda906c2_9.items, accounted check_e8c2bda906c2_9 e s = true) :=
  confirmed_iff check_e8c2bda906c2_9 e
set_option maxRecDepth 4096 in
example : tests check_e8c2bda906c2_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十条（节选）　1954年1月1日以后出生的下列人员的普通话水平，应当根据国家行业主管部门的规定，分别达到以下等级标准：（一）国家机关、社会团体、事业单位工作人员为三级甲等以上，其中省、设区的市、市辖区的国家机关、社会团体、事业单位工作人员为二级乙等以上；（二）幼儿园、学校及其他教育机构的工作人员为三级甲等以上，其中教师及管理人员为二级乙等以上，汉语文教师为二级甲等以上，语音教师为一级乙等以上；（三）高等学校、中等职业学校的学生为二级乙等以上，其中中文、外语、文艺、传媒、旅游等与口语表达密切相关专业的学生为二级甲等以上；（四）广播电台和电视台的播音员、节目主持人及影视话剧演员为一级乙等以上，其中省级广播电台和电视台的播音员、节目主持人为一级甲等；（五）公共服务行业的广播员、解说员、话务员、导游员等特殊岗位人员为二级甲等以上，其他直接面向公众服务的工作人员为三级甲等以上。
连续编号分项核对·列举事项的分项归属
-/
def check_e8c2bda906c2_10 : Rule :=
  ⟨"1954年1月1日以后出生的下列人员的普通话水平，应当根据国家行业主管部门的规定，分别达到以下等级标准：", .candidate, ["国家机关、社会团体、事业单位工作人员为三级甲等以上，其中省、设区的市、市辖区的国家机关、社会团体、事业单位工作人员为二级乙等以上", "幼儿园、学校及其他教育机构的工作人员为三级甲等以上，其中教师及管理人员为二级乙等以上，汉语文教师为二级甲等以上，语音教师为一级乙等以上", "高等学校、中等职业学校的学生为二级乙等以上，其中中文、外语、文艺、传媒、旅游等与口语表达密切相关专业的学生为二级甲等以上", "广播电台和电视台的播音员、节目主持人及影视话剧演员为一级乙等以上，其中省级广播电台和电视台的播音员、节目主持人为一级甲等", "公共服务行业的广播员、解说员、话务员、导游员等特殊岗位人员为二级甲等以上，其他直接面向公众服务的工作人员为三级甲等以上"]⟩
theorem rule_e8c2bda906c2_10 (e : Evidence) :
    confirmed check_e8c2bda906c2_10 e = true ↔ e.sameCase = true ∧ e.common check_e8c2bda906c2_10.head = .yes ∧
      (∃ s ∈ check_e8c2bda906c2_10.items, matched check_e8c2bda906c2_10 e s = true) ∧
      (requiresAll check_e8c2bda906c2_10.mode = true → ∀ s ∈ check_e8c2bda906c2_10.items, accounted check_e8c2bda906c2_10 e s = true) :=
  confirmed_iff check_e8c2bda906c2_10 e
set_option maxRecDepth 4096 in
example : tests check_e8c2bda906c2_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十一条（节选）　下列情形，应当以规范汉字为基本用字：（一）国家机关、社会团体、企业事业单位的名称、公文、公务印章和公务用名片的用字；（二）幼儿园、学校及其他教育机构的教育教学用字；（三）各类广告、告示、标志牌、指示牌、名称牌、标语牌、招牌、会标的用字；（四）报纸、期刊、图书、音像制品等印刷、电子出版物的用字；（五）影视屏幕和网站用字；（六）在境内销售的商品的包装、说明用字；（七）地名、公共设施的名称用字；（八）公共服务行业的服务用字。
连续编号分项核对·列举事项的分项归属
-/
def check_e8c2bda906c2_11 : Rule :=
  ⟨"下列情形，应当以规范汉字为基本用字：", .candidate, ["国家机关、社会团体、企业事业单位的名称、公文、公务印章和公务用名片的用字", "幼儿园、学校及其他教育机构的教育教学用字", "各类广告、告示、标志牌、指示牌、名称牌、标语牌、招牌、会标的用字", "报纸、期刊、图书、音像制品等印刷、电子出版物的用字", "影视屏幕和网站用字", "在境内销售的商品的包装、说明用字", "地名、公共设施的名称用字", "公共服务行业的服务用字"]⟩
theorem rule_e8c2bda906c2_11 (e : Evidence) :
    confirmed check_e8c2bda906c2_11 e = true ↔ e.sameCase = true ∧ e.common check_e8c2bda906c2_11.head = .yes ∧
      (∃ s ∈ check_e8c2bda906c2_11.items, matched check_e8c2bda906c2_11 e s = true) ∧
      (requiresAll check_e8c2bda906c2_11.mode = true → ∀ s ∈ check_e8c2bda906c2_11.items, accounted check_e8c2bda906c2_11 e s = true) :=
  confirmed_iff check_e8c2bda906c2_11 e
set_option maxRecDepth 4096 in
example : tests check_e8c2bda906c2_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第五条（节选）　村民委员会的职责：（一）遵守宪法、法律、法规和国家的政策，遵守并组织实施村民自治章程、村规民约；（二）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；（三）尊重并支持集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益；（四）依法管理本村属于村农民集体所有的土地、林木、水利设施和其他财产，管理村级财务，教育和引导村民合理利用自然资源，保护和改善生态环境；（五）宣传宪法、法律、法规和国家政策，教育和推动村民履行依法应尽的义务，爱护公共财产；（六）发展本村的教育、文化、卫生、体育等事业，普及科技知识，促进男女平等，做好人口和计划生育工作；（七）办理公共事务和公益事业，支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设；（八）对村民进行爱国主义、社会主义、集体主义教育，促进邻里之间、村与村之间、民族之间的团结互助，开展破除迷信、移风易俗等多种形式的社会主义精神文明建设活动；（九）调解民间纠纷，协助维护社会治安，维护本村的稳定；（十）向人民政府及其有关部门反映村民的意见、要求，并提出建议；（十一）执行村民会议、村民代表会议的决定、决议；（十二）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_63a381afcc3f_5 : Rule :=
  ⟨"村民委员会的职责：", .role, ["遵守宪法、法律、法规和国家的政策，遵守并组织实施村民自治章程、村规民约", "支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展", "尊重并支持集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益", "依法管理本村属于村农民集体所有的土地、林木、水利设施和其他财产，管理村级财务，教育和引导村民合理利用自然资源，保护和改善生态环境", "宣传宪法、法律、法规和国家政策，教育和推动村民履行依法应尽的义务，爱护公共财产", "发展本村的教育、文化、卫生、体育等事业，普及科技知识，促进男女平等，做好人口和计划生育工作", "办理公共事务和公益事业，支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设", "对村民进行爱国主义、社会主义、集体主义教育，促进邻里之间、村与村之间、民族之间的团结互助，开展破除迷信、移风易俗等多种形式的社会主义精神文明建设活动", "调解民间纠纷，协助维护社会治安，维护本村的稳定", "向人民政府及其有关部门反映村民的意见、要求，并提出建议", "执行村民会议、村民代表会议的决定、决议", "法律、法规规定的其他职责"]⟩
theorem rule_63a381afcc3f_5 (e : Evidence) :
    confirmed check_63a381afcc3f_5 e = true ↔ e.sameCase = true ∧ e.common check_63a381afcc3f_5.head = .yes ∧
      (∃ s ∈ check_63a381afcc3f_5.items, matched check_63a381afcc3f_5 e s = true) ∧
      (requiresAll check_63a381afcc3f_5.mode = true → ∀ s ∈ check_63a381afcc3f_5.items, accounted check_63a381afcc3f_5 e s = true) :=
  confirmed_iff check_63a381afcc3f_5 e
set_option maxRecDepth 4096 in
example : tests check_63a381afcc3f_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十五条（节选）　机动车在不影响其他车辆正常行驶时，可以借道或者变道行驶，但应当遵守下列规定：（一）让所借车道行驶的车辆先行；（二）依次按顺序行驶，不得频繁变更车道；（三）应当在慢速车道行驶的车辆，在不妨碍快速车道的车辆正常行驶时，允许借道超车，但超车后立即返回原车道；（四）左右两侧车道的车辆向同一车道变更时，左侧车道的车辆让右侧车道的车辆先行；（五）快速车道行驶的车辆低于规定的最低时速行驶的，及时变更到慢速车道行驶。
连续编号分项核对·列举事项的分项归属
-/
def check_50416c5d08e1_25 : Rule :=
  ⟨"机动车在不影响其他车辆正常行驶时，可以借道或者变道行驶，但应当遵守下列规定：", .candidate, ["让所借车道行驶的车辆先行", "依次按顺序行驶，不得频繁变更车道", "应当在慢速车道行驶的车辆，在不妨碍快速车道的车辆正常行驶时，允许借道超车，但超车后立即返回原车道", "左右两侧车道的车辆向同一车道变更时，左侧车道的车辆让右侧车道的车辆先行", "快速车道行驶的车辆低于规定的最低时速行驶的，及时变更到慢速车道行驶"]⟩
theorem rule_50416c5d08e1_25 (e : Evidence) :
    confirmed check_50416c5d08e1_25 e = true ↔ e.sameCase = true ∧ e.common check_50416c5d08e1_25.head = .yes ∧
      (∃ s ∈ check_50416c5d08e1_25.items, matched check_50416c5d08e1_25 e s = true) ∧
      (requiresAll check_50416c5d08e1_25.mode = true → ∀ s ∈ check_50416c5d08e1_25.items, accounted check_50416c5d08e1_25 e s = true) :=
  confirmed_iff check_50416c5d08e1_25 e
set_option maxRecDepth 4096 in
example : tests check_50416c5d08e1_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第七十九条（节选）　下列行为由公安机关交通管理部门依照本办法的规定处罚：（一）违反本办法第四十一条第三项，明知机动车驾驶人饮酒乘坐机动车的，处以警告或者二十元罚款；（二）违反本办法第二十二条，机动车驾驶人未取得通行证件在限制通行的区域或者路段通行的，处以一百元罚款；（三）违反本办法第六条第七项，安装、使用影响道路交通安全的光电设备、高音喇叭、大功率音响等装置的，处以二百元罚款，并可以强制拆除、收缴其装置；（四）违反本办法第十九条，擅自设置或者撤除道路临时停车泊位，或者在停车泊位设置停车障碍的，处以二百元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_50416c5d08e1_79 : Rule :=
  ⟨"下列行为由公安机关交通管理部门依照本办法的规定处罚：", .candidate, ["违反本办法第四十一条第三项，明知机动车驾驶人饮酒乘坐机动车的，处以警告或者二十元罚款", "违反本办法第二十二条，机动车驾驶人未取得通行证件在限制通行的区域或者路段通行的，处以一百元罚款", "违反本办法第六条第七项，安装、使用影响道路交通安全的光电设备、高音喇叭、大功率音响等装置的，处以二百元罚款，并可以强制拆除、收缴其装置", "违反本办法第十九条，擅自设置或者撤除道路临时停车泊位，或者在停车泊位设置停车障碍的，处以二百元罚款"]⟩
theorem rule_50416c5d08e1_79 (e : Evidence) :
    confirmed check_50416c5d08e1_79 e = true ↔ e.sameCase = true ∧ e.common check_50416c5d08e1_79.head = .yes ∧
      (∃ s ∈ check_50416c5d08e1_79.items, matched check_50416c5d08e1_79 e s = true) ∧
      (requiresAll check_50416c5d08e1_79.mode = true → ∀ s ∈ check_50416c5d08e1_79.items, accounted check_50416c5d08e1_79 e s = true) :=
  confirmed_iff check_50416c5d08e1_79 e
set_option maxRecDepth 4096 in
example : tests check_50416c5d08e1_79 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第八十二条（节选）　公安机关交通管理部门及其交通警察不依法履行职责，有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予处分：（一）对依法应当处罚的交通安全违法行为不予处罚或者滥用职权违法处罚的；（二）接到交通事故报告后，隐瞒不报或者不及时处置导致事故后果扩大的；（三）擅离职守，不履行执勤职责的；（四）对依法应当告知、公示、听证的事项，不告知、公示、听证的。
连续编号分项核对·择一事由的触发
-/
def check_50416c5d08e1_82 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察不依法履行职责，有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予处分：", .reason, ["对依法应当处罚的交通安全违法行为不予处罚或者滥用职权违法处罚的", "接到交通事故报告后，隐瞒不报或者不及时处置导致事故后果扩大的", "擅离职守，不履行执勤职责的", "对依法应当告知、公示、听证的事项，不告知、公示、听证的"]⟩
theorem rule_50416c5d08e1_82 (e : Evidence) :
    confirmed check_50416c5d08e1_82 e = true ↔ e.sameCase = true ∧ e.common check_50416c5d08e1_82.head = .yes ∧
      (∃ s ∈ check_50416c5d08e1_82.items, matched check_50416c5d08e1_82 e s = true) ∧
      (requiresAll check_50416c5d08e1_82.mode = true → ∀ s ∈ check_50416c5d08e1_82.items, accounted check_50416c5d08e1_82 e s = true) :=
  confirmed_iff check_50416c5d08e1_82 e
set_option maxRecDepth 4096 in
example : tests check_50416c5d08e1_82 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十九条（节选）　社区（村）卫生服务机构应当为居家老年人提供下列服务：（一）为六十五周岁以上的老年人建立健康档案，按照有关规定提供定期免费体检服务以及疾病预防、伤害预防、自救、自我保健等健康指导；（二）开展社区（村）家庭医生签约式服务，对老年人常见病、慢性病进行综合管理，开展医疗、护理、康复服务指导；（三）提供优先就诊和与其他医疗机构之间的双向转诊等服务；（四）根据需要与居家养老服务组织开展合作，为老年人提供医疗卫生服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_4a5cec0e75f6_19 : Rule :=
  ⟨"社区（村）卫生服务机构应当为居家老年人提供下列服务：", .duty, ["为六十五周岁以上的老年人建立健康档案，按照有关规定提供定期免费体检服务以及疾病预防、伤害预防、自救、自我保健等健康指导", "开展社区（村）家庭医生签约式服务，对老年人常见病、慢性病进行综合管理，开展医疗、护理、康复服务指导", "提供优先就诊和与其他医疗机构之间的双向转诊等服务", "根据需要与居家养老服务组织开展合作，为老年人提供医疗卫生服务"]⟩
theorem rule_4a5cec0e75f6_19 (e : Evidence) :
    confirmed check_4a5cec0e75f6_19 e = true ↔ e.sameCase = true ∧ e.common check_4a5cec0e75f6_19.head = .yes ∧
      (∃ s ∈ check_4a5cec0e75f6_19.items, matched check_4a5cec0e75f6_19 e s = true) ∧
      (requiresAll check_4a5cec0e75f6_19.mode = true → ∀ s ∈ check_4a5cec0e75f6_19.items, accounted check_4a5cec0e75f6_19 e s = true) :=
  confirmed_iff check_4a5cec0e75f6_19 e
set_option maxRecDepth 4096 in
example : tests check_4a5cec0e75f6_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第十五条（节选）　工会劳动法律监督的主要事项有：（一）劳动合同订立、履行、变更、解除和终止情况；（二）集体协商制度建立、运行情况和集体合同签订、履行情况；（三）劳动报酬、加班工资支付和最低工资标准落实情况；（四）参加社会保险、缴纳社会保险费及缴存住房公积金情况；（五）安全生产、职业危害防护等劳动安全卫生情况；（六）女职工、未成年工和残疾职工特殊权益保护情况；（七）职工教育培训及其经费提取、使用情况；（八）职工大会、职工代表大会等民主管理制度建立及执行情况；（九）涉及职工切身利益的规章制度的制定、修改及执行情况；（十）法律法规规定的其他有关情况。
连续编号分项核对·列举事项的分项归属
-/
def check_2d720dfe8d41_15 : Rule :=
  ⟨"工会劳动法律监督的主要事项有：", .candidate, ["劳动合同订立、履行、变更、解除和终止情况", "集体协商制度建立、运行情况和集体合同签订、履行情况", "劳动报酬、加班工资支付和最低工资标准落实情况", "参加社会保险、缴纳社会保险费及缴存住房公积金情况", "安全生产、职业危害防护等劳动安全卫生情况", "女职工、未成年工和残疾职工特殊权益保护情况", "职工教育培训及其经费提取、使用情况", "职工大会、职工代表大会等民主管理制度建立及执行情况", "涉及职工切身利益的规章制度的制定、修改及执行情况", "法律法规规定的其他有关情况"]⟩
theorem rule_2d720dfe8d41_15 (e : Evidence) :
    confirmed check_2d720dfe8d41_15 e = true ↔ e.sameCase = true ∧ e.common check_2d720dfe8d41_15.head = .yes ∧
      (∃ s ∈ check_2d720dfe8d41_15.items, matched check_2d720dfe8d41_15 e s = true) ∧
      (requiresAll check_2d720dfe8d41_15.mode = true → ∀ s ∈ check_2d720dfe8d41_15.items, accounted check_2d720dfe8d41_15 e s = true) :=
  confirmed_iff check_2d720dfe8d41_15 e
set_option maxRecDepth 4096 in
example : tests check_2d720dfe8d41_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四条（节选）　平安建设的主要任务包括：（一）维护国家政治安全；（二）防范和有效化解社会风险、矛盾纠纷；（三）健全社会治安整体防控体系和公共安全体系；（四）预防和依法打击各类违法犯罪行为；（五）加强安全生产、应急管理和消防安全；（六）加强网络综合治理；（七）加强基层社会治理；（八）国家和本省规定的其他平安建设任务。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_64f30e7d3c81_4 : Rule :=
  ⟨"平安建设的主要任务包括：", .role, ["维护国家政治安全", "防范和有效化解社会风险、矛盾纠纷", "健全社会治安整体防控体系和公共安全体系", "预防和依法打击各类违法犯罪行为", "加强安全生产、应急管理和消防安全", "加强网络综合治理", "加强基层社会治理", "国家和本省规定的其他平安建设任务"]⟩
theorem rule_64f30e7d3c81_4 (e : Evidence) :
    confirmed check_64f30e7d3c81_4 e = true ↔ e.sameCase = true ∧ e.common check_64f30e7d3c81_4.head = .yes ∧
      (∃ s ∈ check_64f30e7d3c81_4.items, matched check_64f30e7d3c81_4 e s = true) ∧
      (requiresAll check_64f30e7d3c81_4.mode = true → ∀ s ∈ check_64f30e7d3c81_4.items, accounted check_64f30e7d3c81_4 e s = true) :=
  confirmed_iff check_64f30e7d3c81_4 e
set_option maxRecDepth 4096 in
example : tests check_64f30e7d3c81_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第六条（节选）　县级以上人民政府征兵办公室负责组织实施本行政区域的征兵工作，承担本级征兵工作领导小组下列日常工作：（一）宣传、贯彻征兵工作法律法规和政策；（二）制定、实施征兵工作方案、计划；（三）依法组织实施体格检查、政治考核、役前教育、审定新兵、交接运输和接收退回人员工作；（四）协调督促兵役机关和有关部门落实征兵工作领导小组决定，及时履行征兵工作职责；（五）接受、处理征兵工作中的咨询、投诉、举报；（六）总结推广征兵工作先进经验和典型做法，提出加强和改进征兵工作意见建议；（七）其他征兵工作有关事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e6db9c955604_6 : Rule :=
  ⟨"县级以上人民政府征兵办公室负责组织实施本行政区域的征兵工作，承担本级征兵工作领导小组下列日常工作：", .candidate, ["宣传、贯彻征兵工作法律法规和政策", "制定、实施征兵工作方案、计划", "依法组织实施体格检查、政治考核、役前教育、审定新兵、交接运输和接收退回人员工作", "协调督促兵役机关和有关部门落实征兵工作领导小组决定，及时履行征兵工作职责", "接受、处理征兵工作中的咨询、投诉、举报", "总结推广征兵工作先进经验和典型做法，提出加强和改进征兵工作意见建议", "其他征兵工作有关事项"]⟩
theorem rule_e6db9c955604_6 (e : Evidence) :
    confirmed check_e6db9c955604_6 e = true ↔ e.sameCase = true ∧ e.common check_e6db9c955604_6.head = .yes ∧
      (∃ s ∈ check_e6db9c955604_6.items, matched check_e6db9c955604_6 e s = true) ∧
      (requiresAll check_e6db9c955604_6.mode = true → ∀ s ∈ check_e6db9c955604_6.items, accounted check_e6db9c955604_6 e s = true) :=
  confirmed_iff check_e6db9c955604_6 e
set_option maxRecDepth 4096 in
example : tests check_e6db9c955604_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十六条（节选）　志愿服务活动中发生人身损害、财产损失等损害的，按照下列情形分别处理：（一）志愿者因志愿服务组织过错受到损害的，由志愿服务组织依法承担民事责任；（二）志愿者因志愿服务对象或者第三人过错受到损害的，由志愿服务对象或者第三人依法承担民事责任；志愿服务组织应当协助志愿者向志愿服务对象或者第三人追究法律责任；（三）志愿者因不可抗力受到损害的，志愿服务组织可以给予适当补偿。
连续编号分项核对·列举事项的分项归属
-/
def check_7e0768fe959d_46 : Rule :=
  ⟨"志愿服务活动中发生人身损害、财产损失等损害的，按照下列情形分别处理：", .candidate, ["志愿者因志愿服务组织过错受到损害的，由志愿服务组织依法承担民事责任", "志愿者因志愿服务对象或者第三人过错受到损害的，由志愿服务对象或者第三人依法承担民事责任；志愿服务组织应当协助志愿者向志愿服务对象或者第三人追究法律责任", "志愿者因不可抗力受到损害的，志愿服务组织可以给予适当补偿"]⟩
theorem rule_7e0768fe959d_46 (e : Evidence) :
    confirmed check_7e0768fe959d_46 e = true ↔ e.sameCase = true ∧ e.common check_7e0768fe959d_46.head = .yes ∧
      (∃ s ∈ check_7e0768fe959d_46.items, matched check_7e0768fe959d_46 e s = true) ∧
      (requiresAll check_7e0768fe959d_46.mode = true → ∀ s ∈ check_7e0768fe959d_46.items, accounted check_7e0768fe959d_46 e s = true) :=
  confirmed_iff check_7e0768fe959d_46 e
set_option maxRecDepth 4096 in
example : tests check_7e0768fe959d_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十六条（节选）　公民应当文明就医，自觉遵守下列规定：（一）尊重和理解医护人员，配合开展诊疗活动；（二）依法、有序、文明处理医疗纠纷，不得以任何理由扰乱正常诊疗秩序；（三）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_011995cd4a72_16 : Rule :=
  ⟨"公民应当文明就医，自觉遵守下列规定：", .duty, ["尊重和理解医护人员，配合开展诊疗活动", "依法、有序、文明处理医疗纠纷，不得以任何理由扰乱正常诊疗秩序", "法律、法规的其他规定"]⟩
theorem rule_011995cd4a72_16 (e : Evidence) :
    confirmed check_011995cd4a72_16 e = true ↔ e.sameCase = true ∧ e.common check_011995cd4a72_16.head = .yes ∧
      (∃ s ∈ check_011995cd4a72_16.items, matched check_011995cd4a72_16 e s = true) ∧
      (requiresAll check_011995cd4a72_16.mode = true → ∀ s ∈ check_011995cd4a72_16.items, accounted check_011995cd4a72_16 e s = true) :=
  confirmed_iff check_011995cd4a72_16 e
set_option maxRecDepth 4096 in
example : tests check_011995cd4a72_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十七条（节选）　法律援助服务采取下列形式：（一）法律咨询、代拟法律文书；（二）刑事辩护与代理；（三）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（四）值班律师法律帮助；（五）劳动争议调解与仲裁代理；（六）法律、法规、规章规定的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_78fa0e06bc4f_17 : Rule :=
  ⟨"法律援助服务采取下列形式：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_78fa0e06bc4f_17 (e : Evidence) :
    confirmed check_78fa0e06bc4f_17 e = true ↔ e.sameCase = true ∧ e.common check_78fa0e06bc4f_17.head = .yes ∧
      (∃ s ∈ check_78fa0e06bc4f_17.items, matched check_78fa0e06bc4f_17 e s = true) ∧
      (requiresAll check_78fa0e06bc4f_17.mode = true → ∀ s ∈ check_78fa0e06bc4f_17.items, accounted check_78fa0e06bc4f_17 e s = true) :=
  confirmed_iff check_78fa0e06bc4f_17 e
set_option maxRecDepth 4096 in
example : tests check_78fa0e06bc4f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十四条（节选）　公安机关应当履行下列消防工作职责：（一）根据消防救援需要，对事故现场及周边实行交通管制；（二）协助维护消防救援现场秩序、保护火灾事故现场、控制火灾肇事嫌疑人；（三）查处职权范围内消防违法行为；（四）按照有关规定参与火灾事故调查处理工作；（五）其他依法应当履行的消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_7f6d626aee9b_14 : Rule :=
  ⟨"公安机关应当履行下列消防工作职责：", .role, ["根据消防救援需要，对事故现场及周边实行交通管制", "协助维护消防救援现场秩序、保护火灾事故现场、控制火灾肇事嫌疑人", "查处职权范围内消防违法行为", "按照有关规定参与火灾事故调查处理工作", "其他依法应当履行的消防工作职责"]⟩
theorem rule_7f6d626aee9b_14 (e : Evidence) :
    confirmed check_7f6d626aee9b_14 e = true ↔ e.sameCase = true ∧ e.common check_7f6d626aee9b_14.head = .yes ∧
      (∃ s ∈ check_7f6d626aee9b_14.items, matched check_7f6d626aee9b_14 e s = true) ∧
      (requiresAll check_7f6d626aee9b_14.mode = true → ∀ s ∈ check_7f6d626aee9b_14.items, accounted check_7f6d626aee9b_14 e s = true) :=
  confirmed_iff check_7f6d626aee9b_14 e
set_option maxRecDepth 4096 in
example : tests check_7f6d626aee9b_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第五条（节选）　本省实行下列爱国卫生制度：（一）周末卫生活动制度；（二）爱国卫生月制度，每年四月为爱国卫生月；（三）城市和城镇各单位实行门前包卫生、包绿化、包秩序和门内卫生达标责任制度；（四）在规定的公共场所内禁止吸烟制度；（五）全民爱国卫生义务劳动制度；（六）省人民政府规定的其他爱国卫生制度。
连续编号分项核对·列举事项的分项归属
-/
def check_b40629d06a8d_5 : Rule :=
  ⟨"本省实行下列爱国卫生制度：", .candidate, ["周末卫生活动制度", "爱国卫生月制度，每年四月为爱国卫生月", "城市和城镇各单位实行门前包卫生、包绿化、包秩序和门内卫生达标责任制度", "在规定的公共场所内禁止吸烟制度", "全民爱国卫生义务劳动制度", "省人民政府规定的其他爱国卫生制度"]⟩
theorem rule_b40629d06a8d_5 (e : Evidence) :
    confirmed check_b40629d06a8d_5 e = true ↔ e.sameCase = true ∧ e.common check_b40629d06a8d_5.head = .yes ∧
      (∃ s ∈ check_b40629d06a8d_5.items, matched check_b40629d06a8d_5 e s = true) ∧
      (requiresAll check_b40629d06a8d_5.mode = true → ∀ s ∈ check_b40629d06a8d_5.items, accounted check_b40629d06a8d_5 e s = true) :=
  confirmed_iff check_b40629d06a8d_5 e
set_option maxRecDepth 4096 in
example : tests check_b40629d06a8d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十一条（节选）　城市市区和县城内的下列公共场所禁止吸烟：（一）医疗保健机构的候诊区、诊疗区、病房区的室内场所；（二）学校、托幼机构的教学场所和其他未成年人集中活动的室内场所；（三）会议室、影剧院、音乐厅、影视厅、歌舞厅、游艺厅、体育馆、博物馆、展览馆、图书馆、文化馆、档案馆等场所；（四）车站、港口、机场的旅客等候室、售票厅和公共交通工具的车厢、船舱、机舱内；（五）设区的市人民政府规定的其他公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_b40629d06a8d_21 : Rule :=
  ⟨"城市市区和县城内的下列公共场所禁止吸烟：", .prohibited, ["医疗保健机构的候诊区、诊疗区、病房区的室内场所", "学校、托幼机构的教学场所和其他未成年人集中活动的室内场所", "会议室、影剧院、音乐厅、影视厅、歌舞厅、游艺厅、体育馆、博物馆、展览馆、图书馆、文化馆、档案馆等场所", "车站、港口、机场的旅客等候室、售票厅和公共交通工具的车厢、船舱、机舱内", "设区的市人民政府规定的其他公共场所"]⟩
theorem rule_b40629d06a8d_21 (e : Evidence) :
    confirmed check_b40629d06a8d_21 e = true ↔ e.sameCase = true ∧ e.common check_b40629d06a8d_21.head = .yes ∧
      (∃ s ∈ check_b40629d06a8d_21.items, matched check_b40629d06a8d_21 e s = true) ∧
      (requiresAll check_b40629d06a8d_21.mode = true → ∀ s ∈ check_b40629d06a8d_21.items, accounted check_b40629d06a8d_21 e s = true) :=
  confirmed_iff check_b40629d06a8d_21 e
set_option maxRecDepth 4096 in
example : tests check_b40629d06a8d_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第七十条（节选）　违反本条例规定，企业事业单位和其他生产经营者有下列行为之一的，受到罚款处罚，被责令改正拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：（一）未依法取得排污许可证排放污染物的；（二）超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的；（三）未按照国家和本省的要求建设、安装、使用防治污染设施直接排放污染物的；（四）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式排放污染物的;(五)法律法规规定的其他实施按日连续处罚的行为。
连续编号分项核对·择一事由的触发
-/
def check_11bc839b1335_70 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者有下列行为之一的，受到罚款处罚，被责令改正拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：", .reason, ["未依法取得排污许可证排放污染物的", "超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的", "未按照国家和本省的要求建设、安装、使用防治污染设施直接排放污染物的", "通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式排放污染物的", "法律法规规定的其他实施按日连续处罚的行为"]⟩
theorem rule_11bc839b1335_70 (e : Evidence) :
    confirmed check_11bc839b1335_70 e = true ↔ e.sameCase = true ∧ e.common check_11bc839b1335_70.head = .yes ∧
      (∃ s ∈ check_11bc839b1335_70.items, matched check_11bc839b1335_70 e s = true) ∧
      (requiresAll check_11bc839b1335_70.mode = true → ∀ s ∈ check_11bc839b1335_70.items, accounted check_11bc839b1335_70 e s = true) :=
  confirmed_iff check_11bc839b1335_70 e
set_option maxRecDepth 4096 in
example : tests check_11bc839b1335_70 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十二条（节选）　信用主体的下列信息应当纳入公共信用信息目录：（一）公共管理和服务中反映信用主体基本情况的登记类信息；（二）行政许可、行政处罚、行政强制、行政确认、行政检查、行政征收、行政奖励、行政给付等行政行为中反映信用主体信用状况的信息；（三）拒不履行生效法律文书的信息；（四）法律法规授权的具有管理公共事务和服务职能的组织在履行职责过程中产生或者掌握的信用主体受表彰奖励以及参加社会公益、志愿服务等信息；（五）其他依法应当纳入目录管理的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_c80fa973b298_12 : Rule :=
  ⟨"信用主体的下列信息应当纳入公共信用信息目录：", .candidate, ["公共管理和服务中反映信用主体基本情况的登记类信息", "行政许可、行政处罚、行政强制、行政确认、行政检查、行政征收、行政奖励、行政给付等行政行为中反映信用主体信用状况的信息", "拒不履行生效法律文书的信息", "法律法规授权的具有管理公共事务和服务职能的组织在履行职责过程中产生或者掌握的信用主体受表彰奖励以及参加社会公益、志愿服务等信息", "其他依法应当纳入目录管理的信息"]⟩
theorem rule_c80fa973b298_12 (e : Evidence) :
    confirmed check_c80fa973b298_12 e = true ↔ e.sameCase = true ∧ e.common check_c80fa973b298_12.head = .yes ∧
      (∃ s ∈ check_c80fa973b298_12.items, matched check_c80fa973b298_12 e s = true) ∧
      (requiresAll check_c80fa973b298_12.mode = true → ∀ s ∈ check_c80fa973b298_12.items, accounted check_c80fa973b298_12 e s = true) :=
  confirmed_iff check_c80fa973b298_12 e
set_option maxRecDepth 4096 in
example : tests check_c80fa973b298_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十一条（节选）　有下列行为之一的，处五日以上至十五日拘留，可以单处或者并处一千五百元以上至三千元罚款：（一）参与赌博，一场赌资在二千元以上的；（二）因赌博受治安管理处罚后又参与赌博的。
连续编号分项核对·择一事由的触发
-/
def check_993d59fb52a0_11 : Rule :=
  ⟨"有下列行为之一的，处五日以上至十五日拘留，可以单处或者并处一千五百元以上至三千元罚款：", .reason, ["参与赌博，一场赌资在二千元以上的", "因赌博受治安管理处罚后又参与赌博的"]⟩
theorem rule_993d59fb52a0_11 (e : Evidence) :
    confirmed check_993d59fb52a0_11 e = true ↔ e.sameCase = true ∧ e.common check_993d59fb52a0_11.head = .yes ∧
      (∃ s ∈ check_993d59fb52a0_11.items, matched check_993d59fb52a0_11 e s = true) ∧
      (requiresAll check_993d59fb52a0_11.mode = true → ∀ s ∈ check_993d59fb52a0_11.items, accounted check_993d59fb52a0_11 e s = true) :=
  confirmed_iff check_993d59fb52a0_11 e
set_option maxRecDepth 4096 in
example : tests check_993d59fb52a0_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第六条（节选）　从事下列活动应当使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编播广播、电视节目，传输信息；（三）制作、发布广告；（四）制定标准、检定规程、技术文件；（五）出版发行出版物；（六）印刷票据、票证、账册；（七）出具检测、检验数据；（八）生产、销售商品，标注商品标识，编制产品使用说明书；（九）国家和本省规定应当使用国家法定计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_e319d6a5d829_6 : Rule :=
  ⟨"从事下列活动应当使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "编播广播、电视节目，传输信息", "制作、发布广告", "制定标准、检定规程、技术文件", "出版发行出版物", "印刷票据、票证、账册", "出具检测、检验数据", "生产、销售商品，标注商品标识，编制产品使用说明书", "国家和本省规定应当使用国家法定计量单位的其他活动"]⟩
theorem rule_e319d6a5d829_6 (e : Evidence) :
    confirmed check_e319d6a5d829_6 e = true ↔ e.sameCase = true ∧ e.common check_e319d6a5d829_6.head = .yes ∧
      (∃ s ∈ check_e319d6a5d829_6.items, matched check_e319d6a5d829_6 e s = true) ∧
      (requiresAll check_e319d6a5d829_6.mode = true → ∀ s ∈ check_e319d6a5d829_6.items, accounted check_e319d6a5d829_6 e s = true) :=
  confirmed_iff check_e319d6a5d829_6 e
set_option maxRecDepth 4096 in
example : tests check_e319d6a5d829_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十六条（节选）　县级以上人民政府退役军人工作主管部门应当加强对退役军人就业创业的宣传、组织、协调等工作，会同有关部门采取下列措施开展指导和服务工作，帮助退役军人就业创业：（一）向退役军人宣传就业创业有关政策，提供咨询服务；（二）搭建就业平台，发布就业信息，组织退役军人专场招聘活动；（三）组织企业家、专家学者等成立退役军人就业创业指导团队，提供就业创业指导；（四）运用现代化信息手段，动态掌握退役军人培训就业需求和就业创业情况，有针对性地提供服务；（五）其他促进退役军人就业创业的措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_9542cafb405c_36 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门应当加强对退役军人就业创业的宣传、组织、协调等工作，会同有关部门采取下列措施开展指导和服务工作，帮助退役军人就业创业：", .duty, ["向退役军人宣传就业创业有关政策，提供咨询服务", "搭建就业平台，发布就业信息，组织退役军人专场招聘活动", "组织企业家、专家学者等成立退役军人就业创业指导团队，提供就业创业指导", "运用现代化信息手段，动态掌握退役军人培训就业需求和就业创业情况，有针对性地提供服务", "其他促进退役军人就业创业的措施"]⟩
theorem rule_9542cafb405c_36 (e : Evidence) :
    confirmed check_9542cafb405c_36 e = true ↔ e.sameCase = true ∧ e.common check_9542cafb405c_36.head = .yes ∧
      (∃ s ∈ check_9542cafb405c_36.items, matched check_9542cafb405c_36 e s = true) ∧
      (requiresAll check_9542cafb405c_36.mode = true → ∀ s ∈ check_9542cafb405c_36.items, accounted check_9542cafb405c_36 e s = true) :=
  confirmed_iff check_9542cafb405c_36 e
set_option maxRecDepth 4096 in
example : tests check_9542cafb405c_36 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十七条（节选）　审查社会保险基金预算的重点包括下列内容：（一）各项基金收支安排、财政补助和预算平衡的情况；（二）预算安排贯彻落实社会保障政策的情况；（三）执行基本养老保险、工伤保险、失业保险、医疗保险等相关统筹政策的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_7de628630cf4_17 : Rule :=
  ⟨"审查社会保险基金预算的重点包括下列内容：", .candidate, ["各项基金收支安排、财政补助和预算平衡的情况", "预算安排贯彻落实社会保障政策的情况", "执行基本养老保险、工伤保险、失业保险、医疗保险等相关统筹政策的情况"]⟩
theorem rule_7de628630cf4_17 (e : Evidence) :
    confirmed check_7de628630cf4_17 e = true ↔ e.sameCase = true ∧ e.common check_7de628630cf4_17.head = .yes ∧
      (∃ s ∈ check_7de628630cf4_17.items, matched check_7de628630cf4_17 e s = true) ∧
      (requiresAll check_7de628630cf4_17.mode = true → ∀ s ∈ check_7de628630cf4_17.items, accounted check_7de628630cf4_17 e s = true) :=
  confirmed_iff check_7de628630cf4_17 e
set_option maxRecDepth 4096 in
example : tests check_7de628630cf4_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第三十七条（节选）　县级以上人民政府应当在预算草案、预算调整方案、决算草案以及相关报告中编报有关政府债务的内容：（一）在预算草案及报告中，应当包括上一年度本地区和本级政府债券发行、资金使用和偿还、债务风险情况，本年度本级举借政府债务的主要用途、偿债计划等情况；（二）预算执行情况报告应当包括本地区和本级政府债券发行、使用和管理、偿还以及风险管控情况，重大建设项目的实施进度和资金拨付使用情况；（三）在预算调整方案及报告中，应当包括政府债务限额使用及预算调整情况，政府举借债务的必要性和合法性，本地区和本级政府债务总体规模、结构和风险情况，本级政府债券资金主要使用方向、项目安排、偿债计划等情况；（四）在决算草案及报告中，应当包括政府债务规模、期限、结构、使用、偿还、风险等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_7de628630cf4_37 : Rule :=
  ⟨"县级以上人民政府应当在预算草案、预算调整方案、决算草案以及相关报告中编报有关政府债务的内容：", .candidate, ["在预算草案及报告中，应当包括上一年度本地区和本级政府债券发行、资金使用和偿还、债务风险情况，本年度本级举借政府债务的主要用途、偿债计划等情况", "预算执行情况报告应当包括本地区和本级政府债券发行、使用和管理、偿还以及风险管控情况，重大建设项目的实施进度和资金拨付使用情况", "在预算调整方案及报告中，应当包括政府债务限额使用及预算调整情况，政府举借债务的必要性和合法性，本地区和本级政府债务总体规模、结构和风险情况，本级政府债券资金主要使用方向、项目安排、偿债计划等情况", "在决算草案及报告中，应当包括政府债务规模、期限、结构、使用、偿还、风险等情况"]⟩
theorem rule_7de628630cf4_37 (e : Evidence) :
    confirmed check_7de628630cf4_37 e = true ↔ e.sameCase = true ∧ e.common check_7de628630cf4_37.head = .yes ∧
      (∃ s ∈ check_7de628630cf4_37.items, matched check_7de628630cf4_37 e s = true) ∧
      (requiresAll check_7de628630cf4_37.mode = true → ∀ s ∈ check_7de628630cf4_37.items, accounted check_7de628630cf4_37 e s = true) :=
  confirmed_iff check_7de628630cf4_37 e
set_option maxRecDepth 4096 in
example : tests check_7de628630cf4_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五条（节选）　各级人民政府在预防未成年人犯罪方面的职责是：（一）制定预防未成年人犯罪工作规划；（二）组织有关部门和单位开展预防未成年人犯罪工作；（三）为预防未成年人犯罪工作提供政策支持和经费保障，将相关经费纳入本级财政预算；（四）对有关法律、法规实施情况和工作规划执行情况进行检查；（五）组织开展预防未成年人犯罪宣传教育；（六）其他预防未成年人犯罪工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_b7359f663cf3_5 : Rule :=
  ⟨"各级人民政府在预防未成年人犯罪方面的职责是：", .role, ["制定预防未成年人犯罪工作规划", "组织有关部门和单位开展预防未成年人犯罪工作", "为预防未成年人犯罪工作提供政策支持和经费保障，将相关经费纳入本级财政预算", "对有关法律、法规实施情况和工作规划执行情况进行检查", "组织开展预防未成年人犯罪宣传教育", "其他预防未成年人犯罪工作职责"]⟩
theorem rule_b7359f663cf3_5 (e : Evidence) :
    confirmed check_b7359f663cf3_5 e = true ↔ e.sameCase = true ∧ e.common check_b7359f663cf3_5.head = .yes ∧
      (∃ s ∈ check_b7359f663cf3_5.items, matched check_b7359f663cf3_5 e s = true) ∧
      (requiresAll check_b7359f663cf3_5.mode = true → ∀ s ∈ check_b7359f663cf3_5.items, accounted check_b7359f663cf3_5 e s = true) :=
  confirmed_iff check_b7359f663cf3_5 e
set_option maxRecDepth 4096 in
example : tests check_b7359f663cf3_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
