import Std

/- 《南昌市城乡建设档案管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2019-04-24，施行日 2019-04-24
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市城乡建设档案管理条例»

/- 原文
第一条　为了加强城乡建设档案管理，发挥城乡建设档案在城乡规划、建设及其管理中的作用，根据《中华人民共和国档案法》《中华人民共和国城乡规划法》和其他有关法律、法规的规定，结合本市实际，制定本条例。\
-/

/- 立法目的。加强城建档案管理，发挥其在城乡规划、建设和管理中的作用。 -/
def article1Rule (strengthensManagement supportsPlanning supportsConstruction supportsAdministration : Bool) : Bool :=
  strengthensManagement && supportsPlanning && supportsConstruction && supportsAdministration

theorem archiveManagementPurpose (strengthensManagement supportsPlanning supportsConstruction supportsAdministration : Bool) : article1Rule strengthensManagement supportsPlanning supportsConstruction supportsAdministration = true → supportsAdministration = true := by
  cases supportsAdministration <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true true = true := by decide
example : article1Rule true true true false = false := by decide

/- 原文
第二条　本市城市、镇、乡、村庄规划区内的城乡建设档案（以下简称城建档案）的编制、接收、收集、整理、保管和利用，适用本条例。
本条例所称城建档案，是指在城乡规划、建设及其管理活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像、电子文件等各种载体的文件材料。\
-/

/- 档案定义。城乡规划、建设及其管理活动中直接形成且有保存价值的文件属于城建档案。 -/
def article2Rule (formedDirectly planningConstructionOrManagement preservationValue : Bool) : Bool :=
  formedDirectly && planningConstructionOrManagement && preservationValue

theorem archivePreservationValue (formedDirectly planningConstructionOrManagement preservationValue : Bool) : article2Rule formedDirectly planningConstructionOrManagement preservationValue = true → preservationValue = true := by
  cases preservationValue <;> simp [article2Rule, Bool.and_false]

example : article2Rule true true true = true := by decide
example : article2Rule true true false = false := by decide

/- 原文
第三条　市、县人民政府应当加强对城建档案管理工作的领导，将城建档案事业发展所需经费列入本级财政预算。\
-/

/- 经费预算。市、县政府加强领导并将档案事业发展经费列入本级预算。 -/
def article3Rule (leadsManagement includesBudgetFunding : Bool) : Bool :=
  leadsManagement && includesBudgetFunding

theorem archiveBudgetRequired (leadsManagement includesBudgetFunding : Bool) : article3Rule leadsManagement includesBudgetFunding = true → includesBudgetFunding = true := by
  cases includesBudgetFunding <;> simp [article3Rule, Bool.and_false]

example : article3Rule true true = true := by decide
example : article3Rule true false = false := by decide

/- 原文
第四条　市、县城建档案主管部门负责本行政区域内的城建档案管理工作，业务上接受同级档案行政管理部门的监督、指导。
市、县城建档案馆对城建档案实行集中管理。市城建档案馆负责东湖区、西湖区、青云谱区、青山湖区、湾里区、新建区的城建档案以及跨县（区）的城建档案的接收、收集、整理、保管和提供利用；县城建档案馆负责所辖区域内的城建档案的接收、收集、整理、保管和提供利用。\
-/

/- 市档案馆接收责任。市档案馆接收所列六区及跨县区的城建档案。 -/
def article4Rule (listedDistrict crossCounty : Bool) : Bool :=
  listedDistrict || crossCounty

theorem cityReceivesCrossCountyRecords (listedDistrict : Bool) : article4Rule listedDistrict true = true := by
  simp [article4Rule]

example : article4Rule false true = true := by decide
example : article4Rule false false = false := by decide

/- 原文
第五条　城建档案馆集中管理以下城市、镇规划区内的城建档案：
（一）工业、民用建筑工程档案，含工厂、城镇住宅、商业、机关、学校、社会公益事业及其他公共建筑工程档案；
（二）市政基础设施工程档案，含道路、广场、停车场、桥梁、涵洞、隧道、排水、照明、污水处理等工程档案及有关现状图；
（三）公用基础设施工程档案，含水源地、给水管网、再生水利用、燃气、热力、电力、电讯等工程档案及有关现状图；
（四）交通基础设施工程档案，含加油站、加气站、充电站、公共交通场站、长途客运场站、铁路运输站台、集装箱运输场站、国道和高速公路城市段、轨道交通、索道、缆车等工程档案及有关现状图；
（五）园林建设、风景名胜建设工程档案，含绿地、公园、动物园、植物园、古树名木保护和标志性设施、雕塑等工程档案；
（六）市容环境卫生设施建设工程档案，含公厕、垃圾压缩站、垃圾填埋场及其他重要环境卫生设施工程档案；
（七）防洪、抗震和人防工程档案；
（八）军事工程档案中，除军事禁区和军事管理区以外的穿越市区的地下管线走向和有关隐蔽工程的位置图；
（九）国家规定应当归档的其他城建档案。
城建档案馆集中管理以下乡、村庄规划区内的城建档案：
（一）乡镇企业建设工程档案；
（二）乡村公共设施建设工程档案；
（三）公益事业建设工程档案；
（四）村民住宅集中建设工程档案；
（五）乡、村庄规划区内国有土地上的其他建设工程档案。
-/

/- 乡村公益事业建设工程档案。乡、村庄规划区内的公益事业建设工程档案由城建档案馆集中管理。 -/
def article5Rule (ruralPlanningArea publicWelfareProject : Bool) : Bool :=
  ruralPlanningArea && publicWelfareProject

theorem ruralPublicWelfareArchiveScope (ruralPlanningArea publicWelfareProject : Bool) : article5Rule ruralPlanningArea publicWelfareProject = true → publicWelfareProject = true := by
  cases publicWelfareProject <;> simp [article5Rule, Bool.and_false]

example : article5Rule true true = true := by decide
example : article5Rule true false = false := by decide

/- 原文
第六条　建设工程档案由建设单位会同勘察、设计、施工、监理单位负责编制，并在建设工程竣工验收合格之日起三个月内向城建档案馆移交。\
停建、缓建的建设工程，建设工程档案暂由建设单位保管。\
建设单位被撤销的，建设工程档案应当向上级主管机构或者城建档案馆移交。\
国家、省重点建设项目依照国家和省有关规定组织验收和移交档案。\
-/

/- 工程档案移交。普通建设工程竣工验收合格之日起三个月内移交档案。 -/
def article6Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 3

theorem ordinaryArchiveHandoverLimit : article6Rule 4 = false := by
  decide

example : article6Rule 3 = true := by decide
example : article6Rule 4 = false := by decide

/- 原文
第七条　改建、扩建和重要部位维修的建设工程，建设单位应当会同设计、施工单位根据实际情况修改、补充原建设工程档案，并在建设工程竣工验收合格之日起三个月内将修改、补充的建设工程档案移交城建档案馆，其中结构和平面布置等改变的，应当重新编制建设工程档案。\
-/

/- 改扩建档案移交。改建、扩建和重要部位维修工程竣工验收合格之日起三个月内移交修改补充的档案。 -/
def article7Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 3

theorem modifiedArchiveHandoverLimit : article7Rule 4 = false := by
  decide

example : article7Rule 3 = true := by decide
example : article7Rule 4 = false := by decide

/- 原文
第九条　建设单位报送的建设工程档案应当包括建设工程准备阶段文件、监理文件、施工文件、竣工图和竣工验收文件。\
-/

/- 报送材料。报送档案包括准备阶段、监理、施工文件、竣工图和竣工验收文件。 -/
def article9Rule (preparation supervision construction asBuilt finalAcceptance : Bool) : Bool :=
  preparation && supervision && construction && asBuilt && finalAcceptance

theorem acceptanceRecordsRequired (preparation supervision construction asBuilt finalAcceptance : Bool) : article9Rule preparation supervision construction asBuilt finalAcceptance = true → finalAcceptance = true := by
  cases finalAcceptance <;> simp [article9Rule, Bool.and_false]

example : article9Rule true true true true true = true := by decide
example : article9Rule true true true true false = false := by decide

/- 原文
第十条　报送建设工程档案应当符合有关技术规范并遵守下列规定：\
（一）建设工程档案齐全；\
（二）建设工程档案内容真实、准确地反映工程建设活动和建设工程实际状况；\
（三）建设工程竣工图应当与建设工程实体相符，图样清晰，图表整洁，签字盖章手续完备；\
（四）建设工程档案已经按照有关规范整理立卷。
建设单位在报送建设工程纸质档案的同时，应当将声像档案、电子档案一并报送，电子档案应当与纸质档案一致。
市、县城建档案馆定期对建设单位报送城建档案工作进行指导。\
-/

/- 同步报送。纸质、声像、电子档案一并报送，电子档案与纸质档案一致。 -/
def article10Rule (paperSubmitted audiovisualSubmitted electronicSubmitted consistentCopies : Bool) : Bool :=
  paperSubmitted && audiovisualSubmitted && electronicSubmitted && consistentCopies

theorem electronicMatchesPaper (paperSubmitted audiovisualSubmitted electronicSubmitted consistentCopies : Bool) : article10Rule paperSubmitted audiovisualSubmitted electronicSubmitted consistentCopies = true → consistentCopies = true := by
  cases consistentCopies <;> simp [article10Rule, Bool.and_false]

example : article10Rule true true true true = true := by decide
example : article10Rule true true true false = false := by decide

/- 原文
第十三条　建设单位在申请办理建设工程规划许可证或者乡村建设规划许可证前，应当到城建档案馆查询施工地段地下建（构）筑物、地下管线工程档案，取得其现状资料。查询城建档案，不得收取费用。\
-/

/- 查询收费。查询城建档案不得收取费用。 -/
def article13Rule (fee : Nat) : Bool :=
  fee == 0

theorem archiveQueriesFree : article13Rule 1 = false := by
  decide

example : article13Rule 0 = true := by decide
example : article13Rule 1 = false := by decide

/- 原文
第十四条　城建档案馆应当建立健全城建档案的接收、收集、
整理、保管、统计、鉴定、保密和提供利用等管理制度。\
-/

/- 档案管理制度。档案馆应建立接收收集、整理保管、统计鉴定、保密和利用制度。 -/
def article14Rule (intake arrangement preservation statistics appraisal confidentiality access : Bool) : Bool :=
  intake && arrangement && preservation && statistics && appraisal && confidentiality && access

theorem archiveAccessSystemRequired (intake arrangement preservation statistics appraisal confidentiality access : Bool) : article14Rule intake arrangement preservation statistics appraisal confidentiality access = true → access = true := by
  cases access <;> simp [article14Rule, Bool.and_false]

example : article14Rule true true true true true true true = true := by decide
example : article14Rule true true true true true true false = false := by decide

/- 原文
第十五条　城建档案馆应当采取措施，保证城建档案的完好和安全。\
城建档案馆应当做好城建档案的防火、防盗、防虫、防潮、防霉、防鼠、防光、防尘、防磁、防有害气体等工作，保持库房适当的温度和湿度，及时抢救损坏和变质的城建档案。\
-/

/- 档案保存管理。档案馆保证档案完好，并及时抢救损坏和变质的档案。 -/
def article15Rule (keepsIntact timelyRescue : Bool) : Bool :=
  keepsIntact && timelyRescue

theorem damagedArchivesRescued (keepsIntact timelyRescue : Bool) : article15Rule keepsIntact timelyRescue = true → timelyRescue = true := by
  cases timelyRescue <;> simp [article15Rule, Bool.and_false]

example : article15Rule true true = true := by decide
example : article15Rule true false = false := by decide

/- 原文
第十六条　城建档案馆对需要永久保存的城建档案，应当采取光盘、磁盘及其他现代技术手段备份保存。
电子档案的存放，应当符合信息安全要求，具备载体存放环境，同时进行异地备份。\
-/

/- 永久档案备份。需永久保存的城建档案应采取技术手段备份保存。 -/
def article16Rule (permanent backedUp : Bool) : Bool :=
  !permanent || backedUp

theorem permanentArchivesNeedBackup : article16Rule true false = false := by
  decide

example : article16Rule true true = true := by decide
example : article16Rule true false = false := by decide

/- 原文
第十七条　城建档案馆应当充分利用城建档案信息资源，建立城建档案资料信息库、目录库，汇编城建档案综合信息，为社会提供城乡建设基础数据、城乡建设信息咨询和技术服务。\
城建档案馆应当定期向同级国家综合档案馆报送城建档案目录，县城建档案馆应当定期向市城建档案馆报送城建档案目录。\
-/

/- 县档案馆目录报送。县城建档案馆定期报送目录给同级国家综合档案馆和市城建档案馆。 -/
def article17Rule (sentRegularlyToSameLevel sentRegularlyToCity : Bool) : Bool :=
  sentRegularlyToSameLevel && sentRegularlyToCity

theorem countyCatalogueSentToCity (sentRegularlyToSameLevel sentRegularlyToCity : Bool) : article17Rule sentRegularlyToSameLevel sentRegularlyToCity = true → sentRegularlyToCity = true := by
  cases sentRegularlyToCity <;> simp [article17Rule, Bool.and_false]

example : article17Rule true true = true := by decide
example : article17Rule true false = false := by decide

/- 原文
第十九条　市、县人民政府应当将城建档案信息化建设纳入电子政务和政府信息化建设平台，实现信息共享。\
-/

/- 档案信息化。市县政府将档案信息化纳入电子政务和政府信息化建设平台，并实现共享。 -/
def article19Rule (includedInGovernmentPlatform shared : Bool) : Bool :=
  includedInGovernmentPlatform && shared

theorem archiveInformationSharing (includedInGovernmentPlatform shared : Bool) : article19Rule includedInGovernmentPlatform shared = true → shared = true := by
  cases shared <;> simp [article19Rule, Bool.and_false]

example : article19Rule true true = true := by decide
example : article19Rule true false = false := by decide

/- 原文
第二十二条　任何单位或者个人利用城建档案，应当遵
守有关规定，不得涂改、伪造、损毁、丢失城建档案。\
-/

/- 利用档案要求。利用者应遵守有关规定，禁止涂改、伪造、损毁或丢失档案。 -/
def article22Rule (followsRules noAlteration noForgery noDestruction noLoss : Bool) : Bool :=
  followsRules && noAlteration && noForgery && noDestruction && noLoss

theorem archiveUsePreventsLoss (followsRules noAlteration noForgery noDestruction noLoss : Bool) : article22Rule followsRules noAlteration noForgery noDestruction noLoss = true → noLoss = true := by
  cases noLoss <;> simp [article22Rule, Bool.and_false]

example : article22Rule true true true true true = true := by decide
example : article22Rule true true true true false = false := by decide

/- 原文
第二十三条　保管、利用城建档案，应当执行有关保密的法律、法规的规定，不得泄露应当保密的城建档案内容。\
-/

/- 保密义务。保管、利用城建档案不得泄露依法应当保密的内容。 -/
def article23Rule (mustKeepSecret disclosed : Bool) : Bool :=
  !mustKeepSecret || !disclosed

theorem confidentialDisclosureForbidden : article23Rule true true = false := by
  decide

example : article23Rule true false = true := by decide
example : article23Rule true true = false := by decide

/- 原文
第二十五条　违反本条例规定，有下列情形之一的，由档案行政管理部门、有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：\
（一）涂改、伪造、损毁、丢失城建档案的；
（二）不按照国家规定开放城建档案的；
（三）城建档案管理人员玩忽职守、滥用职权、徇私舞弊的。\
-/

/- 处分事由。所列事由包括涂改等档案行为、未按国家规定开放、档案管理人员失职或滥权徇私。 -/
def article25Rule (archiveTampering improperClosure staffMisconduct : Bool) : Bool :=
  archiveTampering || improperClosure || staffMisconduct

theorem failureToOpenIsListed : article25Rule false true false = true := by
  decide

example : article25Rule false true false = true := by decide
example : article25Rule false false false = false := by decide

/- 原文
第二十七条　本条例自公布之日起施行。2006年3月1日南昌市第十二届人民代表大会常务委员会第四十二次会议通过，2006年3月30日江西省第十届人民代表大会常务委员会第二十次会议批准的《南昌市城市建设档案管理条例》同时废止。
南昌市人大常委会办公厅 2019年4月24日印发
-/

/- 施行日。按日期顺序编码，档案所示施行日为20190424。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article27Rule (day : Nat) : Bool :=
  20190424 ≤ day

theorem archivesRegulationStarts : article27Rule 20190424 = true := by
  decide

example : article27Rule 20190424 = true := by decide
example : article27Rule 20190423 = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市城乡建设档案管理条例»
