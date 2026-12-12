import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第六条（节选）　管委会依法履行以下职责：（一）组织编制、实施示范区国民经济和社会发展规划、国土空间规划、产业发展规划等；（二）负责示范区内发展改革、经济和信息化、教育、科技、民政、财政、人力资源和社会保障、生态环境保护、住房和城乡建设、交通运输、水务、商务、文化、卫生和计划生育、知识产权、市场监督管理、审计、国有资产、安全生产、体育、统计、外事侨务、人防、城市综合管理等工作；（三）依法对示范区的土地进行管理，并负责土地及地上建筑的征收和补偿工作；（四）负责审批、管理示范区内的投资项目；（五）为示范区各类主体创新创业提供政策支持和公共服务；（六）履行本条例以及省、市人民政府赋予的其他职责。
清单职责适用
-/
def check_db4bbb9103b7_6 : Rule := ⟨.responsibility, "管委会依法履行以下职责：", ["组织编制、实施示范区国民经济和社会发展规划、国土空间规划、产业发展规划等", "负责示范区内发展改革、经济和信息化、教育、科技、民政、财政、人力资源和社会保障、生态环境保护、住房和城乡建设、交通运输、水务、商务、文化、卫生和计划生育、知识产权、市场监督管理、审计、国有资产、安全生产、体育、统计、外事侨务、人防、城市综合管理等工作", "依法对示范区的土地进行管理，并负责土地及地上建筑的征收和补偿工作", "负责审批、管理示范区内的投资项目", "为示范区各类主体创新创业提供政策支持和公共服务", "履行本条例以及省、市人民政府赋予的其他职责"]⟩
theorem rule_db4bbb9103b7_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_db4bbb9103b7_6.items[k]? = some s) (a : eligible e s) :
    review check_db4bbb9103b7_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_db4bbb9103b7_6 e k s h a
example : tests check_db4bbb9103b7_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第七条（节选）　经营者进行价格活动，享有以下权利：（一）依法自主制定属于市场调节的价格；（二）在县级以上人民政府价格主管部门和其他有关部门（以下简称政府定价机构）规定的幅度内制定价格；（三）向政府定价机构提出制定或者调整价格的建议；（四）从政府定价机构获取有关价格信息；（五）检举、控告侵犯合法价格权益的行为；（六）法律、法规赋予的其他价格权利。
清单权利适用
-/
def check_6de1381e0511_7 : Rule := ⟨.right, "经营者进行价格活动，享有以下权利：", ["依法自主制定属于市场调节的价格", "在县级以上人民政府价格主管部门和其他有关部门（以下简称政府定价机构）规定的幅度内制定价格", "向政府定价机构提出制定或者调整价格的建议", "从政府定价机构获取有关价格信息", "检举、控告侵犯合法价格权益的行为", "法律、法规赋予的其他价格权利"]⟩
theorem rule_6de1381e0511_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_6de1381e0511_7.items[k]? = some s) (a : eligible e s) :
    review check_6de1381e0511_7 e (k+1) = resolve .right (e.acted s) :=
  applicable check_6de1381e0511_7 e k s h a
example : tests check_6de1381e0511_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第八条（节选）　经营者进行价格活动，应当履行以下义务：（一）执行政府定价以及政府定价机构依法制定的价格行为规范；（二）按照规定明码标价，真实明确标示品名、产地、规格、等级、计价单位、价格或者服务项目、收费标准等；（三）配合政府定价机构开展成本调查、成本监审、价格监测、价格认定等工作，如实提供价格统计信息和会计凭证、账簿、报表等有关资料；（四）执行法定的价格干预措施；（五）法律、法规规定的其他价格义务。
清单义务适用
-/
def check_6de1381e0511_8 : Rule := ⟨.duty, "经营者进行价格活动，应当履行以下义务：", ["执行政府定价以及政府定价机构依法制定的价格行为规范", "按照规定明码标价，真实明确标示品名、产地、规格、等级、计价单位、价格或者服务项目、收费标准等", "配合政府定价机构开展成本调查、成本监审、价格监测、价格认定等工作，如实提供价格统计信息和会计凭证、账簿、报表等有关资料", "执行法定的价格干预措施", "法律、法规规定的其他价格义务"]⟩
theorem rule_6de1381e0511_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_6de1381e0511_8.items[k]? = some s) (a : eligible e s) :
    review check_6de1381e0511_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6de1381e0511_8 e k s h a
example : tests check_6de1381e0511_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十四条（节选）　企业职工代表大会行使下列职权：（一）听取企业关于生产经营管理、履行集体合同等情况的报告；（二）讨论并与企业协商确定有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项；（三）审议通过集体合同草案以及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（四）监督企业执行劳动法律法规、履行集体合同和劳动合同、厂务公开和执行职工代表大会决议、决定以及办理职工代表大会提案的情况；（五）选举产生董事会、监事会中的职工代表和参加平等协商的职工代表；（六）推荐先进生产者和劳动模范候选人；（七）法律、法规规定的其他职权。
清单职权适用
-/
def check_b9e68fa0a43b_14 : Rule := ⟨.power, "企业职工代表大会行使下列职权：", ["听取企业关于生产经营管理、履行集体合同等情况的报告", "讨论并与企业协商确定有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项", "审议通过集体合同草案以及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "监督企业执行劳动法律法规、履行集体合同和劳动合同、厂务公开和执行职工代表大会决议、决定以及办理职工代表大会提案的情况", "选举产生董事会、监事会中的职工代表和参加平等协商的职工代表", "推荐先进生产者和劳动模范候选人", "法律、法规规定的其他职权"]⟩
theorem rule_b9e68fa0a43b_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9e68fa0a43b_14.items[k]? = some s) (a : eligible e s) :
    review check_b9e68fa0a43b_14 e (k+1) = resolve .power (e.acted s) :=
  applicable check_b9e68fa0a43b_14 e k s h a
example : tests check_b9e68fa0a43b_14 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十五条（节选）　国有企业、集体企业及其控股企业职工代表大会除行使本条例第十四条规定的职权外，还行使下列职权：（一）听取和审议企业生产经营发展规划、技术引进、基本建设等重大事项，企业改制、重组、破产、裁员实施方案以及财务预决算等情况报告，提出意见和建议；（二）审议通过工资调整、奖金分配、生活福利和改制、重组、破产企业的职工安置等方案；（三）评议、监督企业中高级管理人员，提出奖惩和任免建议。
清单职权适用
-/
def check_b9e68fa0a43b_15 : Rule := ⟨.power, "国有企业、集体企业及其控股企业职工代表大会除行使本条例第十四条规定的职权外，还行使下列职权：", ["听取和审议企业生产经营发展规划、技术引进、基本建设等重大事项，企业改制、重组、破产、裁员实施方案以及财务预决算等情况报告，提出意见和建议", "审议通过工资调整、奖金分配、生活福利和改制、重组、破产企业的职工安置等方案", "评议、监督企业中高级管理人员，提出奖惩和任免建议"]⟩
theorem rule_b9e68fa0a43b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9e68fa0a43b_15.items[k]? = some s) (a : eligible e s) :
    review check_b9e68fa0a43b_15 e (k+1) = resolve .power (e.acted s) :=
  applicable check_b9e68fa0a43b_15 e k s h a
example : tests check_b9e68fa0a43b_15 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第二十一条（节选）　厂务公开可以采取下列形式：（一）向职工代表大会报告；（二）设立固定的厂务公开栏公布；（三）通过企业情况发布会、企业内部媒体公布；（四）便于职工知晓的其他形式。
清单许可适用
-/
def check_b9e68fa0a43b_21 : Rule := ⟨.option, "厂务公开可以采取下列形式：", ["向职工代表大会报告", "设立固定的厂务公开栏公布", "通过企业情况发布会、企业内部媒体公布", "便于职工知晓的其他形式"]⟩
theorem rule_b9e68fa0a43b_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9e68fa0a43b_21.items[k]? = some s) (a : eligible e s) :
    review check_b9e68fa0a43b_21 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b9e68fa0a43b_21 e k s h a
example : tests check_b9e68fa0a43b_21 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第八条（节选）　县级以上人民政府司法行政主管部门负责本行政区域内公共法律服务的管理和监督工作，依法履行以下职责：（一）宣传贯彻公共法律服务法律法规和政策，落实公共法律服务各项制度和措施；（二）统筹城乡公共法律服务资源配置，加强公共法律服务设施建设，推进基本公共法律服务均衡发展；（三）优化公共法律服务工作流程；（四）监督公共法律服务机构和服务人员；（五）加强公共法律服务人才队伍建设；（六）与公共法律服务相关的其他工作。
清单职责适用
-/
def check_bd33d7233293_8 : Rule := ⟨.responsibility, "县级以上人民政府司法行政主管部门负责本行政区域内公共法律服务的管理和监督工作，依法履行以下职责：", ["宣传贯彻公共法律服务法律法规和政策，落实公共法律服务各项制度和措施", "统筹城乡公共法律服务资源配置，加强公共法律服务设施建设，推进基本公共法律服务均衡发展", "优化公共法律服务工作流程", "监督公共法律服务机构和服务人员", "加强公共法律服务人才队伍建设", "与公共法律服务相关的其他工作"]⟩
theorem rule_bd33d7233293_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_bd33d7233293_8.items[k]? = some s) (a : eligible e s) :
    review check_bd33d7233293_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_bd33d7233293_8 e k s h a
example : tests check_bd33d7233293_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十七条（节选）　土地承包经营权证应当包括以下内容：（一）名称和编号；（二）发证机关及日期；（三）发包方、承包方代表及承包经营权共有人情况；（四）承包期限和起止日期；（五）承包土地名称、坐落、面积、用途；（六）其他应当注明的事项。
清单义务适用
-/
def check_5f82e110aae9_47 : Rule := ⟨.duty, "土地承包经营权证应当包括以下内容：", ["名称和编号", "发证机关及日期", "发包方、承包方代表及承包经营权共有人情况", "承包期限和起止日期", "承包土地名称、坐落、面积、用途", "其他应当注明的事项"]⟩
theorem rule_5f82e110aae9_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f82e110aae9_47.items[k]? = some s) (a : eligible e s) :
    review check_5f82e110aae9_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5f82e110aae9_47 e k s h a
example : tests check_5f82e110aae9_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十九条（节选）　办理土地承包经营权变更申请应当提交以下材料：（一）变更的书面请求；（二）原承包合同、已变更的承包合同原件及其他证明材料。
清单义务适用
-/
def check_5f82e110aae9_49 : Rule := ⟨.duty, "办理土地承包经营权变更申请应当提交以下材料：", ["变更的书面请求", "原承包合同、已变更的承包合同原件及其他证明材料"]⟩
theorem rule_5f82e110aae9_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f82e110aae9_49.items[k]? = some s) (a : eligible e s) :
    review check_5f82e110aae9_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5f82e110aae9_49 e k s h a
example : tests check_5f82e110aae9_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十七条（节选）　有关单位接到家庭暴力的投诉、反映或者求助后，应当开展下列工作：（一）劝阻和制止家庭暴力行为，对加害人进行批评教育和法治教育；（二）根据工作职责，提供家庭纠纷调解、婚姻家庭关系调适、心理辅导等服务；（三）根据受害人实际情况，积极协助报案、医疗救治、伤情鉴定、庇护救助、法律援助等，及时转介到有关部门或者机构。
清单义务适用
-/
def check_6a402c77fa88_17 : Rule := ⟨.duty, "有关单位接到家庭暴力的投诉、反映或者求助后，应当开展下列工作：", ["劝阻和制止家庭暴力行为，对加害人进行批评教育和法治教育", "根据工作职责，提供家庭纠纷调解、婚姻家庭关系调适、心理辅导等服务", "根据受害人实际情况，积极协助报案、医疗救治、伤情鉴定、庇护救助、法律援助等，及时转介到有关部门或者机构"]⟩
theorem rule_6a402c77fa88_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a402c77fa88_17.items[k]? = some s) (a : eligible e s) :
    review check_6a402c77fa88_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a402c77fa88_17 e k s h a
example : tests check_6a402c77fa88_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第二十九条（节选）　临时庇护场所应当做好下列工作：（一）根据性别、年龄实行分类分区救助，妥善安排食宿，保护受害人隐私；（二）协调社会工作服务机构、心理咨询机构等对受害人进行需求评估，提供个性化服务；（三）协调卫生健康、司法行政等相关部门、人民法院和社会组织，为受害人提供医疗救助、司法救助、法律援助等转介服务。
清单义务适用
-/
def check_6a402c77fa88_29 : Rule := ⟨.duty, "临时庇护场所应当做好下列工作：", ["根据性别、年龄实行分类分区救助，妥善安排食宿，保护受害人隐私", "协调社会工作服务机构、心理咨询机构等对受害人进行需求评估，提供个性化服务", "协调卫生健康、司法行政等相关部门、人民法院和社会组织，为受害人提供医疗救助、司法救助、法律援助等转介服务"]⟩
theorem rule_6a402c77fa88_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a402c77fa88_29.items[k]? = some s) (a : eligible e s) :
    review check_6a402c77fa88_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a402c77fa88_29 e k s h a
example : tests check_6a402c77fa88_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第十四条（节选）　地方金融组织应当依法规范经营，禁止从事下列活动：（一）非法集资、非法吸收存款或者变相吸收存款；（二）出借、出租经营资格；（三）超出核准业务范围开展金融业务；（四）非法受托投资、自营或者受托发放贷款；（五）国家和省规定的禁止从事的其他活动。
清单禁止适用
-/
def check_4f44de9d7fdf_14 : Rule := ⟨.prohibition, "地方金融组织应当依法规范经营，禁止从事下列活动：", ["非法集资、非法吸收存款或者变相吸收存款", "出借、出租经营资格", "超出核准业务范围开展金融业务", "非法受托投资、自营或者受托发放贷款", "国家和省规定的禁止从事的其他活动"]⟩
theorem rule_4f44de9d7fdf_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f44de9d7fdf_14.items[k]? = some s) (a : eligible e s) :
    review check_4f44de9d7fdf_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_4f44de9d7fdf_14 e k s h a
example : tests check_4f44de9d7fdf_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十八条（节选）　城市道路保洁作业应当遵守下列防尘规定：（一）在城市主要道路和其他有条件的地方推广使用清洁动力机械化清扫等低尘作业方式；（二）城市生活垃圾、建筑余土、下水道的清疏污泥应当及时清运，不得在道路上堆积；（三）合理安排城市道路的洒水频次和时段。
清单义务适用
-/
def check_5be3f7717b57_58 : Rule := ⟨.duty, "城市道路保洁作业应当遵守下列防尘规定：", ["在城市主要道路和其他有条件的地方推广使用清洁动力机械化清扫等低尘作业方式", "城市生活垃圾、建筑余土、下水道的清疏污泥应当及时清运，不得在道路上堆积", "合理安排城市道路的洒水频次和时段"]⟩
theorem rule_5be3f7717b57_58 (e : Evidence) (k : Nat) (s : String)
    (h : check_5be3f7717b57_58.items[k]? = some s) (a : eligible e s) :
    review check_5be3f7717b57_58 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5be3f7717b57_58 e k s h a
example : tests check_5be3f7717b57_58 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第二十三条（节选）　宗教活动场所管理组织应当履行以下职责：（一）团结和引导信教公民爱国守法，维护国家安全、民族团结、宗教和睦，维护信教公民合法权益，抵制非法传教；（二）建立健全本场所管理制度；（三）安排本场所的宗教活动，处理日常事务，定期公布财务管理情况；（四）保护和维护本场所的建筑、文物、园林等，做好安全、消防、卫生等工作，维护正常秩序；（五）防范和处理突发事件，并及时向相关部门报告；（六）法律、法规、规章规定的其他职责。
清单义务适用
-/
def check_eb60720ae008_23 : Rule := ⟨.duty, "宗教活动场所管理组织应当履行以下职责：", ["团结和引导信教公民爱国守法，维护国家安全、民族团结、宗教和睦，维护信教公民合法权益，抵制非法传教", "建立健全本场所管理制度", "安排本场所的宗教活动，处理日常事务，定期公布财务管理情况", "保护和维护本场所的建筑、文物、园林等，做好安全、消防、卫生等工作，维护正常秩序", "防范和处理突发事件，并及时向相关部门报告", "法律、法规、规章规定的其他职责"]⟩
theorem rule_eb60720ae008_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb60720ae008_23.items[k]? = some s) (a : eligible e s) :
    review check_eb60720ae008_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb60720ae008_23 e k s h a
example : tests check_eb60720ae008_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第四条（节选）　居民会议由本居住地区内十八周岁以上的居民组成，在遵守宪法、法律和法规的前提下，行使下列职责：（一）听取并审议居民委员会的工作报告和工作计划；（二）讨论决定本居住地区居民的公共事务事宜和公益事业的发展规划及其资金筹集办法；（三）听取并审议居民委员会财务收支情况报告，讨论决定从居民委员会的经济收入中给予居民委员会成员生活补贴的标准；（四）选举、撤换居民委员会成员；（五）制订、修改居民公约和有关规章制度；（六）改变或撤销居民委员会不适当的决定；（七）讨论决定涉及本居民委员会全体居民利益的其它重要事项。
清单职责适用
-/
def check_8fce6ce59e44_4 : Rule := ⟨.responsibility, "居民会议由本居住地区内十八周岁以上的居民组成，在遵守宪法、法律和法规的前提下，行使下列职责：", ["听取并审议居民委员会的工作报告和工作计划", "讨论决定本居住地区居民的公共事务事宜和公益事业的发展规划及其资金筹集办法", "听取并审议居民委员会财务收支情况报告，讨论决定从居民委员会的经济收入中给予居民委员会成员生活补贴的标准", "选举、撤换居民委员会成员", "制订、修改居民公约和有关规章制度", "改变或撤销居民委员会不适当的决定", "讨论决定涉及本居民委员会全体居民利益的其它重要事项"]⟩
theorem rule_8fce6ce59e44_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_8fce6ce59e44_4.items[k]? = some s) (a : eligible e s) :
    review check_8fce6ce59e44_4 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_8fce6ce59e44_4 e k s h a
example : tests check_8fce6ce59e44_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第十三条（节选）　村民会议行使下列职权：（一）依法制定和修订村民自治章程、村规民约，并报乡级人民政府备案；（二）讨论决定本村的发展规划和村民委员会年度工作计划以及有关公共事务、公益事业的重大事项和重大财务收支计划；（三）听取审议村民委员会、村务监督委员会的年度工作报告、财务收支情况报告，评议村民委员会和村务监督委员会成员的工作；（四）撤销或者变更村民代表会议不适当的决定；（五）撤销或者变更村民委员会不适当的决定；（六）讨论决定涉及村民利益的有关事项。
清单职权适用
-/
def check_d83a689ed2cf_13 : Rule := ⟨.power, "村民会议行使下列职权：", ["依法制定和修订村民自治章程、村规民约，并报乡级人民政府备案", "讨论决定本村的发展规划和村民委员会年度工作计划以及有关公共事务、公益事业的重大事项和重大财务收支计划", "听取审议村民委员会、村务监督委员会的年度工作报告、财务收支情况报告，评议村民委员会和村务监督委员会成员的工作", "撤销或者变更村民代表会议不适当的决定", "撤销或者变更村民委员会不适当的决定", "讨论决定涉及村民利益的有关事项"]⟩
theorem rule_d83a689ed2cf_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_d83a689ed2cf_13.items[k]? = some s) (a : eligible e s) :
    review check_d83a689ed2cf_13 e (k+1) = resolve .power (e.acted s) :=
  applicable check_d83a689ed2cf_13 e k s h a
example : tests check_d83a689ed2cf_13 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二十六条（节选）　村务监督委员会主要履行以下职责：（一）监督村级事务民主决策；（二）督促村民委员会建立健全村民自治的各项制度；（三）监督村民委员会落实村民会议或者村民代表会议决定的事项；（四）参与制定村集体的财务计划和各项财务管理制度；（五）检查、审核财务账目及相关的经济活动事项；（六）监督村集体经济负责人和财会人员执行财务制度、遵守财经纪律的情况；（七）监督本办法第二十一条所列村务公开事项的实施情况；（八）反映村民的合理意见、建议并督促村民委员会及时办理。
清单职责适用
-/
def check_d83a689ed2cf_26 : Rule := ⟨.responsibility, "村务监督委员会主要履行以下职责：", ["监督村级事务民主决策", "督促村民委员会建立健全村民自治的各项制度", "监督村民委员会落实村民会议或者村民代表会议决定的事项", "参与制定村集体的财务计划和各项财务管理制度", "检查、审核财务账目及相关的经济活动事项", "监督村集体经济负责人和财会人员执行财务制度、遵守财经纪律的情况", "监督本办法第二十一条所列村务公开事项的实施情况", "反映村民的合理意见、建议并督促村民委员会及时办理"]⟩
theorem rule_d83a689ed2cf_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_d83a689ed2cf_26.items[k]? = some s) (a : eligible e s) :
    review check_d83a689ed2cf_26 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d83a689ed2cf_26 e k s h a
example : tests check_d83a689ed2cf_26 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第七条（节选）　从事婚检的医疗保健机构必须具备以下条件：（一）分别设置男、女婚检室，配备相应的常规和专科检查设备；（二）有获得《母婴保健技术考核合格证书》的男、女婚检医师和技术人员。
清单义务适用
-/
def check_55aa4e3a1c75_7 : Rule := ⟨.duty, "从事婚检的医疗保健机构必须具备以下条件：", ["分别设置男、女婚检室，配备相应的常规和专科检查设备", "有获得《母婴保健技术考核合格证书》的男、女婚检医师和技术人员"]⟩
theorem rule_55aa4e3a1c75_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_55aa4e3a1c75_7.items[k]? = some s) (a : eligible e s) :
    review check_55aa4e3a1c75_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_55aa4e3a1c75_7 e k s h a
example : tests check_55aa4e3a1c75_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十条（节选）　任何单位和个人不得从事下列可能造成水土流失的活动：（一）开垦、开发植物保护带或者在二十五度以上陡坡地开垦种植农作；（二）在崩塌、滑坡危险区和泥石流易发区开垦、取土、挖砂、开矿、采石、伐木；（三）在水土流失重点预防区和重点治理区从事铲草皮、挖树蔸、滥挖药材等破坏地表及地表植被的活动；（四）擅自占用、损坏水土保持设施；（五）其他可能造成水土流失的活动。
清单禁止适用
-/
def check_278d154d3bcf_10 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列可能造成水土流失的活动：", ["开垦、开发植物保护带或者在二十五度以上陡坡地开垦种植农作", "在崩塌、滑坡危险区和泥石流易发区开垦、取土、挖砂、开矿、采石、伐木", "在水土流失重点预防区和重点治理区从事铲草皮、挖树蔸、滥挖药材等破坏地表及地表植被的活动", "擅自占用、损坏水土保持设施", "其他可能造成水土流失的活动"]⟩
theorem rule_278d154d3bcf_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_278d154d3bcf_10.items[k]? = some s) (a : eligible e s) :
    review check_278d154d3bcf_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_278d154d3bcf_10 e k s h a
example : tests check_278d154d3bcf_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十八条（节选）　机关、团体、企业事业单位以及其他组织应当做好本单位人员的交通安全教育和车辆管理工作，建立健全内部交通安全责任制，履行下列义务：（一）确定专人组织实施内部交通安全管理工作，建立本单位车辆的使用、保养、维修、报废制度，依法办理机动车道路交通事故责任强制保险；（二）教育本单位人员遵守道路交通安全规定，建立对本单位车辆驾驶人行车安全的考核制度。
清单义务适用
-/
def check_c95c89e21102_58 : Rule := ⟨.duty, "机关、团体、企业事业单位以及其他组织应当做好本单位人员的交通安全教育和车辆管理工作，建立健全内部交通安全责任制，履行下列义务：", ["确定专人组织实施内部交通安全管理工作，建立本单位车辆的使用、保养、维修、报废制度，依法办理机动车道路交通事故责任强制保险", "教育本单位人员遵守道路交通安全规定，建立对本单位车辆驾驶人行车安全的考核制度"]⟩
theorem rule_c95c89e21102_58 (e : Evidence) (k : Nat) (s : String)
    (h : check_c95c89e21102_58.items[k]? = some s) (a : eligible e s) :
    review check_c95c89e21102_58 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c95c89e21102_58 e k s h a
example : tests check_c95c89e21102_58 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十五条（节选）　集会、游行、示威的负责人，在集会、游行、示威中应当履行以下职责：（一）佩戴明显标志，负责主持集会、游行、示威，随时保持与人民警察现场负责人联系，保证集会、游行、示威活动依法进行；（二）负责维护集会、游行、示威的秩序，必要时还应指定专人佩戴统一标志，协助人民警察维持秩序，严格防止其他人员加入；（三）及时制止违法犯罪活动，协助人民警察将违法犯罪分子强行带离现场；（四）负责宣布中止或结束集会、游行、示威，解散参加人员。
清单义务适用
-/
def check_f5ce9bba9c43_15 : Rule := ⟨.duty, "集会、游行、示威的负责人，在集会、游行、示威中应当履行以下职责：", ["佩戴明显标志，负责主持集会、游行、示威，随时保持与人民警察现场负责人联系，保证集会、游行、示威活动依法进行", "负责维护集会、游行、示威的秩序，必要时还应指定专人佩戴统一标志，协助人民警察维持秩序，严格防止其他人员加入", "及时制止违法犯罪活动，协助人民警察将违法犯罪分子强行带离现场", "负责宣布中止或结束集会、游行、示威，解散参加人员"]⟩
theorem rule_f5ce9bba9c43_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_f5ce9bba9c43_15.items[k]? = some s) (a : eligible e s) :
    review check_f5ce9bba9c43_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f5ce9bba9c43_15 e k s h a
example : tests check_f5ce9bba9c43_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第十六条（节选）　县级以上人民政府教育行政主管部门应当履行以下职责：（一）指导学校、幼儿园开展家庭教育指导服务工作，督促学校、幼儿园建立家长学校；（二）推进家庭教育学科建设专业化、科学化，鼓励有条件的大中专院校设置家庭教育相关专业，支持大中专院校开设家庭教育相关课程，完善课程和教材体系，开展家庭教育理论和应用研究；（三）加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和及时干预机制；（四）配合推进村（居）民委员会家长学校建设以及网上家长学校建设；（五）将学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，依法实施教育督导。
清单义务适用
-/
def check_ab603a8d45d2_16 : Rule := ⟨.duty, "县级以上人民政府教育行政主管部门应当履行以下职责：", ["指导学校、幼儿园开展家庭教育指导服务工作，督促学校、幼儿园建立家长学校", "推进家庭教育学科建设专业化、科学化，鼓励有条件的大中专院校设置家庭教育相关专业，支持大中专院校开设家庭教育相关课程，完善课程和教材体系，开展家庭教育理论和应用研究", "加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和及时干预机制", "配合推进村（居）民委员会家长学校建设以及网上家长学校建设", "将学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，依法实施教育督导"]⟩
theorem rule_ab603a8d45d2_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab603a8d45d2_16.items[k]? = some s) (a : eligible e s) :
    review check_ab603a8d45d2_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ab603a8d45d2_16 e k s h a
example : tests check_ab603a8d45d2_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十一条（节选）　建设工程发包应当具备以下条件：（一）发包单位必须是依法成立的能够承担民事责任的法人或者其他组织；（二）已经依法办理工程立项审批、核准或者备案手续；（三）已经依法取得建设规划许可证；（四）有满足施工需要的资金安排、施工图纸及技术资料；（五）有保证工程质量和安全的具体措施；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_6f4ef5f0be3e_11 : Rule := ⟨.duty, "建设工程发包应当具备以下条件：", ["发包单位必须是依法成立的能够承担民事责任的法人或者其他组织", "已经依法办理工程立项审批、核准或者备案手续", "已经依法取得建设规划许可证", "有满足施工需要的资金安排、施工图纸及技术资料", "有保证工程质量和安全的具体措施", "法律、法规规定的其他条件"]⟩
theorem rule_6f4ef5f0be3e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f4ef5f0be3e_11.items[k]? = some s) (a : eligible e s) :
    review check_6f4ef5f0be3e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6f4ef5f0be3e_11 e k s h a
example : tests check_6f4ef5f0be3e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十三条（节选）　禁止从事下列承揽业务行为：（一）未取得资质证书承揽业务，或者超越资质等级许可范围承揽业务；（二）以转让、出租、出借资质证书或者提供图章图签等方式，允许他人以本单位的名义承揽业务；（三）采用贿赂、提供回扣等不正当手段承揽业务；（四）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_6f4ef5f0be3e_13 : Rule := ⟨.prohibition, "禁止从事下列承揽业务行为：", ["未取得资质证书承揽业务，或者超越资质等级许可范围承揽业务", "以转让、出租、出借资质证书或者提供图章图签等方式，允许他人以本单位的名义承揽业务", "采用贿赂、提供回扣等不正当手段承揽业务", "法律、法规禁止的其他行为"]⟩
theorem rule_6f4ef5f0be3e_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f4ef5f0be3e_13.items[k]? = some s) (a : eligible e s) :
    review check_6f4ef5f0be3e_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6f4ef5f0be3e_13 e k s h a
example : tests check_6f4ef5f0be3e_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第六条（节选）　开发区管理机构作为开发区所在地人民政府的派出机关，依法履行以下职责：（一）宣传、贯彻执行有关法律、法规，制定和实施开发区各项管理制度；（二）负责组织实施全省开发区总体发展规划、市（州）开发区发展规划，编制开发区综合发展规划和有关专项规划；（三）依法或者根据授权对开发区权限范围内的投资建设项目进行审批、核准、备案；（四）协调落实区域内基础设施和公共服务设施的建设和管理；（五）发布公共信息，为企业和相关机构提供指导、咨询和服务；（六）健全招商引资制度，建立招商引资服务体系；（七）协调解决企业发展中存在的难题；（八）协助落实各项监管责任；（九）法律、法规规定的其他职责。
清单职责适用
-/
def check_6bc1d3a5fdd7_6 : Rule := ⟨.responsibility, "开发区管理机构作为开发区所在地人民政府的派出机关，依法履行以下职责：", ["宣传、贯彻执行有关法律、法规，制定和实施开发区各项管理制度", "负责组织实施全省开发区总体发展规划、市（州）开发区发展规划，编制开发区综合发展规划和有关专项规划", "依法或者根据授权对开发区权限范围内的投资建设项目进行审批、核准、备案", "协调落实区域内基础设施和公共服务设施的建设和管理", "发布公共信息，为企业和相关机构提供指导、咨询和服务", "健全招商引资制度，建立招商引资服务体系", "协调解决企业发展中存在的难题", "协助落实各项监管责任", "法律、法规规定的其他职责"]⟩
theorem rule_6bc1d3a5fdd7_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_6bc1d3a5fdd7_6.items[k]? = some s) (a : eligible e s) :
    review check_6bc1d3a5fdd7_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_6bc1d3a5fdd7_6 e k s h a
example : tests check_6bc1d3a5fdd7_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十二条（节选）　志愿者应当履行以下义务：（一）遵守志愿服务组织的章程和管理制度；（二）提供真实、准确的个人信息；（三）履行志愿服务承诺或者协议约定，完成志愿服务活动；（四）尊重志愿服务对象的意愿、人格和个人隐私；（五）法律、法规规定的其他义务。
清单义务适用
-/
def check_2ea001829bc1_12 : Rule := ⟨.duty, "志愿者应当履行以下义务：", ["遵守志愿服务组织的章程和管理制度", "提供真实、准确的个人信息", "履行志愿服务承诺或者协议约定，完成志愿服务活动", "尊重志愿服务对象的意愿、人格和个人隐私", "法律、法规规定的其他义务"]⟩
theorem rule_2ea001829bc1_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ea001829bc1_12.items[k]? = some s) (a : eligible e s) :
    review check_2ea001829bc1_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2ea001829bc1_12 e k s h a
example : tests check_2ea001829bc1_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十五条（节选）　志愿服务组织应当履行以下职责：（一）制定志愿服务计划并组织实施；（二）发布志愿服务信息；（三）负责志愿者的招募、注册、激励、评价等工作；（四）对志愿者进行志愿服务知识、技能培训和安全教育；（五）为志愿者提供必要的条件和保障，帮助解决与志愿服务活动相关的实际困难；（六）依法筹集、管理和使用志愿服务经费、物资等；（七）根据志愿者的要求，如实出具志愿服务证明；（八）组织开展志愿服务的宣传、交流与合作；（九）法律、法规和志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_2ea001829bc1_15 : Rule := ⟨.duty, "志愿服务组织应当履行以下职责：", ["制定志愿服务计划并组织实施", "发布志愿服务信息", "负责志愿者的招募、注册、激励、评价等工作", "对志愿者进行志愿服务知识、技能培训和安全教育", "为志愿者提供必要的条件和保障，帮助解决与志愿服务活动相关的实际困难", "依法筹集、管理和使用志愿服务经费、物资等", "根据志愿者的要求，如实出具志愿服务证明", "组织开展志愿服务的宣传、交流与合作", "法律、法规和志愿服务组织章程规定的其他职责"]⟩
theorem rule_2ea001829bc1_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ea001829bc1_15.items[k]? = some s) (a : eligible e s) :
    review check_2ea001829bc1_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2ea001829bc1_15 e k s h a
example : tests check_2ea001829bc1_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十二条（节选）　书面志愿服务协议应当包括以下内容：（一）志愿服务的时间、地点、内容和方式；（二）当事人的权利与义务；（三）志愿服务的基本保障条件和风险防范措施；（四）协议的变更和解除；（五）法律责任和争议解决方式；（六）其他需要明确的事项。
清单义务适用
-/
def check_2ea001829bc1_22 : Rule := ⟨.duty, "书面志愿服务协议应当包括以下内容：", ["志愿服务的时间、地点、内容和方式", "当事人的权利与义务", "志愿服务的基本保障条件和风险防范措施", "协议的变更和解除", "法律责任和争议解决方式", "其他需要明确的事项"]⟩
theorem rule_2ea001829bc1_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ea001829bc1_22.items[k]? = some s) (a : eligible e s) :
    review check_2ea001829bc1_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2ea001829bc1_22 e k s h a
example : tests check_2ea001829bc1_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十三条（节选）　综合档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：（一）收集本馆分管范围内的档案；（二）按照规定整理、保管档案，开展档案信息化建设；（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为社会各方面利用档案资源提供服务；（四）开展档案宣传教育；（五）对档案移交进馆单位开展业务指导和咨询服务；（六）对所在行政区域内档案馆开展业务指导；（七）完成档案主管部门按照规定委托的有关工作；（八）法律、法规规定的其他职责。
清单义务适用
-/
def check_068a878dedaa_13 : Rule := ⟨.duty, "综合档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：", ["收集本馆分管范围内的档案", "按照规定整理、保管档案，开展档案信息化建设", "依法向社会开放档案，并采取各种形式研究、开发档案资源，为社会各方面利用档案资源提供服务", "开展档案宣传教育", "对档案移交进馆单位开展业务指导和咨询服务", "对所在行政区域内档案馆开展业务指导", "完成档案主管部门按照规定委托的有关工作", "法律、法规规定的其他职责"]⟩
theorem rule_068a878dedaa_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_068a878dedaa_13.items[k]? = some s) (a : eligible e s) :
    review check_068a878dedaa_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_068a878dedaa_13 e k s h a
example : tests check_068a878dedaa_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十二条（节选）　森林资源流转合同应当包括以下主要内容：（一）流转双方的名称（姓名）、住所；（二）流转森林资源的权属性质；（三）流转森林资源的现状，包括地点、四至边界、面积（附地形图）、林种、树种、蓄积量或者株数等；（四）流转的起止日期；（五）流转森林资源的经营方向、林木采伐利用方式和造林责任；（六）森林资源再流转的条件和程序；（七）合同期满时地上附着物及相关设施的处置；（八）森林资源保有量的要求；（九）流转双方的权利和义务；（十）流转价款、付款方式和时限；（十一）违约责任；（十二）争议解决方式。
清单义务适用
-/
def check_e2a8a2e390c8_12 : Rule := ⟨.duty, "森林资源流转合同应当包括以下主要内容：", ["流转双方的名称（姓名）、住所", "流转森林资源的权属性质", "流转森林资源的现状，包括地点、四至边界、面积（附地形图）、林种、树种、蓄积量或者株数等", "流转的起止日期", "流转森林资源的经营方向、林木采伐利用方式和造林责任", "森林资源再流转的条件和程序", "合同期满时地上附着物及相关设施的处置", "森林资源保有量的要求", "流转双方的权利和义务", "流转价款、付款方式和时限", "违约责任", "争议解决方式"]⟩
theorem rule_e2a8a2e390c8_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2a8a2e390c8_12.items[k]? = some s) (a : eligible e s) :
    review check_e2a8a2e390c8_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e2a8a2e390c8_12 e k s h a
example : tests check_e2a8a2e390c8_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六十二条（节选）　省和汉江流域县级以上人民政府生态环境等主管部门应当依法公开下列信息：（一）水环境保护相关规划、水功能区划及相应的水环境质量标准、水污染物排放标准及总量控制指标；（二）饮用水水源监测情况；（三）水质水量监测点位分布及监测预警信息；（四）排污口设置情况；（五）对实行排污许可管理的企业事业单位和其他生产经营者开展监督监测情况；（六）突发水环境事件及应对情况；（七）水环境质量目标责任和考核评价情况；（八）法律法规规定的其他应当公开的信息。
清单义务适用
-/
def check_c678db679fa1_62 : Rule := ⟨.duty, "省和汉江流域县级以上人民政府生态环境等主管部门应当依法公开下列信息：", ["水环境保护相关规划、水功能区划及相应的水环境质量标准、水污染物排放标准及总量控制指标", "饮用水水源监测情况", "水质水量监测点位分布及监测预警信息", "排污口设置情况", "对实行排污许可管理的企业事业单位和其他生产经营者开展监督监测情况", "突发水环境事件及应对情况", "水环境质量目标责任和考核评价情况", "法律法规规定的其他应当公开的信息"]⟩
theorem rule_c678db679fa1_62 (e : Evidence) (k : Nat) (s : String)
    (h : check_c678db679fa1_62.items[k]? = some s) (a : eligible e s) :
    review check_c678db679fa1_62 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c678db679fa1_62 e k s h a
example : tests check_c678db679fa1_62 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第九条（节选）　河道采砂规划应当包括以下内容：（一）砂石砂质、分布、储量，可利用砂石总量与补给分析；（二）采砂影响分析评价；（三）禁采区、可采区；（四）禁采期、可采期；（五）年度采砂控制总量、开采范围和开采高程；（六）采砂船舶（机具）的种类、控制数量和开采方式；（七）沿河两岸临时堆砂场的控制数量及布局；（八）弃料处理和河道清理、修复；（九）规划实施与管理。
清单义务适用
-/
def check_4eae8bf072a2_9 : Rule := ⟨.duty, "河道采砂规划应当包括以下内容：", ["砂石砂质、分布、储量，可利用砂石总量与补给分析", "采砂影响分析评价", "禁采区、可采区", "禁采期、可采期", "年度采砂控制总量、开采范围和开采高程", "采砂船舶（机具）的种类、控制数量和开采方式", "沿河两岸临时堆砂场的控制数量及布局", "弃料处理和河道清理、修复", "规划实施与管理"]⟩
theorem rule_4eae8bf072a2_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_4eae8bf072a2_9.items[k]? = some s) (a : eligible e s) :
    review check_4eae8bf072a2_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4eae8bf072a2_9 e k s h a
example : tests check_4eae8bf072a2_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十六条（节选）　消防安全重点单位除应当履行本条例第十五条规定的职责外，还应当履行下列消防安全职责：（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；（三）实行每日防火巡查，并建立巡查记录；（四）对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练。
清单义务适用
-/
def check_0292a1a33743_16 : Rule := ⟨.duty, "消防安全重点单位除应当履行本条例第十五条规定的职责外，还应当履行下列消防安全职责：", ["确定消防安全管理人，组织实施本单位的消防安全管理工作", "建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理", "实行每日防火巡查，并建立巡查记录", "对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练"]⟩
theorem rule_0292a1a33743_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_0292a1a33743_16.items[k]? = some s) (a : eligible e s) :
    review check_0292a1a33743_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0292a1a33743_16 e k s h a
example : tests check_0292a1a33743_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第二十二条（节选）　业主大会会议筹备组应当做好以下工作：（一）确认业主身份、业主人数以及业主所有的专有部分面积；（二）确定首次业主大会会议召开的时间、地点、形式、内容以及表决规则；（三）起草业主公约或者管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；（四）提出首届业主委员会委员候选人名单；（五）首次业主大会会议的其他准备工作。
清单义务适用
-/
def check_298c3d502484_22 : Rule := ⟨.duty, "业主大会会议筹备组应当做好以下工作：", ["确认业主身份、业主人数以及业主所有的专有部分面积", "确定首次业主大会会议召开的时间、地点、形式、内容以及表决规则", "起草业主公约或者管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则", "提出首届业主委员会委员候选人名单", "首次业主大会会议的其他准备工作"]⟩
theorem rule_298c3d502484_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_298c3d502484_22.items[k]? = some s) (a : eligible e s) :
    review check_298c3d502484_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_298c3d502484_22 e k s h a
example : tests check_298c3d502484_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十二条（节选）　任何单位和个人不得从事下列阻挠或者危害电力设施建设的行为：（一）非法侵占电力设施建设项目依法征用的土地；（二）涂改、移动、损坏、拔除电力设施建设的测量标桩和标记；（三）破坏、封堵施工道路，截断施工水源或者电源；（四）强行承揽电力设施建设工程；（五）其他阻挠或者危害电力设施建设的行为。
清单禁止适用
-/
def check_1bdfdbe77caf_22 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列阻挠或者危害电力设施建设的行为：", ["非法侵占电力设施建设项目依法征用的土地", "涂改、移动、损坏、拔除电力设施建设的测量标桩和标记", "破坏、封堵施工道路，截断施工水源或者电源", "强行承揽电力设施建设工程", "其他阻挠或者危害电力设施建设的行为"]⟩
theorem rule_1bdfdbe77caf_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_1bdfdbe77caf_22.items[k]? = some s) (a : eligible e s) :
    review check_1bdfdbe77caf_22 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_1bdfdbe77caf_22 e k s h a
example : tests check_1bdfdbe77caf_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十条（节选）　电梯制造单位应当对电梯安全性能负责，保证其符合法律、法规、特种设备安全技术规范及相关标准的要求，并履行下列义务：（一）明确电梯质量保证期限，在质量保证期限内存在质量问题的，负责免费修理、更换，消除安全隐患；（二）对电梯安全运行情况进行跟踪调查和了解，对电梯维护保养单位或者使用管理单位在维护保养、安全运行方面存在的问题，提出改进建议；（三）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、依法予以召回，告知电梯使用管理单位，并向省人民政府市场监督管理部门报告；（四）不得通过设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养；（五）法律、法规规定的其他义务。
清单义务适用
-/
def check_12ea15f0c5c4_10 : Rule := ⟨.duty, "电梯制造单位应当对电梯安全性能负责，保证其符合法律、法规、特种设备安全技术规范及相关标准的要求，并履行下列义务：", ["明确电梯质量保证期限，在质量保证期限内存在质量问题的，负责免费修理、更换，消除安全隐患", "对电梯安全运行情况进行跟踪调查和了解，对电梯维护保养单位或者使用管理单位在维护保养、安全运行方面存在的问题，提出改进建议", "因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、依法予以召回，告知电梯使用管理单位，并向省人民政府市场监督管理部门报告", "不得通过设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养", "法律、法规规定的其他义务"]⟩
theorem rule_12ea15f0c5c4_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_12ea15f0c5c4_10.items[k]? = some s) (a : eligible e s) :
    review check_12ea15f0c5c4_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_12ea15f0c5c4_10 e k s h a
example : tests check_12ea15f0c5c4_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第八条（节选）　石家河遗址保护管理机构负责遗址日常保护管理，具体履行以下职责：（一）建立健全保护管理规章制度和档案资料；（二）实施相关保护规划；（三）配合开展考古工作；（四）组织遗址内出土文物的征集、收藏和展示，开展学术研究和交流；（五）对涉及遗址的规划和建设项目提出意见；（六）管理石家河考古遗址公园和遗址博物馆；（七）组织开展遗址保护的日常巡查、监测和应急演练；（八）法律、法规规定的其他工作。
清单职责适用
-/
def check_a11a0060db5d_8 : Rule := ⟨.responsibility, "石家河遗址保护管理机构负责遗址日常保护管理，具体履行以下职责：", ["建立健全保护管理规章制度和档案资料", "实施相关保护规划", "配合开展考古工作", "组织遗址内出土文物的征集、收藏和展示，开展学术研究和交流", "对涉及遗址的规划和建设项目提出意见", "管理石家河考古遗址公园和遗址博物馆", "组织开展遗址保护的日常巡查、监测和应急演练", "法律、法规规定的其他工作"]⟩
theorem rule_a11a0060db5d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_a11a0060db5d_8.items[k]? = some s) (a : eligible e s) :
    review check_a11a0060db5d_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_a11a0060db5d_8 e k s h a
example : tests check_a11a0060db5d_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第二十七条（节选）　对守信信用主体依法可以采取下列激励措施：（一）在行政管理和公共服务过程中给予支持和便利；（二）在财政支持、政府采购、政府投资项目招标、国有土地出让、融资信贷、媒体推介、荣誉评选等活动中，列为优先选择对象；（三）国家规定的其他激励措施。
清单许可适用
-/
def check_6b9207781be9_27 : Rule := ⟨.option, "对守信信用主体依法可以采取下列激励措施：", ["在行政管理和公共服务过程中给予支持和便利", "在财政支持、政府采购、政府投资项目招标、国有土地出让、融资信贷、媒体推介、荣誉评选等活动中，列为优先选择对象", "国家规定的其他激励措施"]⟩
theorem rule_6b9207781be9_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b9207781be9_27.items[k]? = some s) (a : eligible e s) :
    review check_6b9207781be9_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6b9207781be9_27 e k s h a
example : tests check_6b9207781be9_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第二十八条（节选）　对失信信用主体在国家规定的期限内依法可以采取下列惩戒措施：（一）在行政监管中列为重点核查对象；（二）取消已经享受的行政便利措施；（三）限制申请财政资金或者政策支持；（四）国家规定的其他惩戒措施。
清单许可适用
-/
def check_6b9207781be9_28 : Rule := ⟨.option, "对失信信用主体在国家规定的期限内依法可以采取下列惩戒措施：", ["在行政监管中列为重点核查对象", "取消已经享受的行政便利措施", "限制申请财政资金或者政策支持", "国家规定的其他惩戒措施"]⟩
theorem rule_6b9207781be9_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b9207781be9_28.items[k]? = some s) (a : eligible e s) :
    review check_6b9207781be9_28 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6b9207781be9_28 e k s h a
example : tests check_6b9207781be9_28 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三十条（节选）　对纳入严重失信名单的信用主体，依法可以采取下列特别惩戒措施：（一）限制从事特定行业或者项目；（二）限制任职资格；（三）限制从事特殊市场交易；（四）限制授予荣誉和融资信贷；（五）限制高消费以及有关消费；（六）限制出境；（七）法律、行政法规规定的其他特别惩戒措施。
清单许可适用
-/
def check_6b9207781be9_30 : Rule := ⟨.option, "对纳入严重失信名单的信用主体，依法可以采取下列特别惩戒措施：", ["限制从事特定行业或者项目", "限制任职资格", "限制从事特殊市场交易", "限制授予荣誉和融资信贷", "限制高消费以及有关消费", "限制出境", "法律、行政法规规定的其他特别惩戒措施"]⟩
theorem rule_6b9207781be9_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b9207781be9_30.items[k]? = some s) (a : eligible e s) :
    review check_6b9207781be9_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6b9207781be9_30 e k s h a
example : tests check_6b9207781be9_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第二十四条（节选）　新建、扩建、改建建设工程应当符合下列抗震设防要求：（一）一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求；（二）重大建设工程和可能发生严重次生灾害的建设工程应当按照国家、省有关规定进行地震安全性评价，并根据经审定的地震安全性评价报告确定抗震设防要求；（三）位于地震动参数区划分界线8公里区域和地震研究程度、资料详细程度较差地区的建设工程，应当进行地震动参数复核，并根据地震动参数复核结果确定抗震设防要求；（四）学校、医院、商场、体育场馆等人员密集场所的建设工程，应当按照国家有关规定，高于当地房屋建筑的抗震设防要求进行设计和施工。
清单义务适用
-/
def check_2a344d7569b3_24 : Rule := ⟨.duty, "新建、扩建、改建建设工程应当符合下列抗震设防要求：", ["一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求", "重大建设工程和可能发生严重次生灾害的建设工程应当按照国家、省有关规定进行地震安全性评价，并根据经审定的地震安全性评价报告确定抗震设防要求", "位于地震动参数区划分界线8公里区域和地震研究程度、资料详细程度较差地区的建设工程，应当进行地震动参数复核，并根据地震动参数复核结果确定抗震设防要求", "学校、医院、商场、体育场馆等人员密集场所的建设工程，应当按照国家有关规定，高于当地房屋建筑的抗震设防要求进行设计和施工"]⟩
theorem rule_2a344d7569b3_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_2a344d7569b3_24.items[k]? = some s) (a : eligible e s) :
    review check_2a344d7569b3_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2a344d7569b3_24 e k s h a
example : tests check_2a344d7569b3_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第十七条（节选）　向县级以上人民政府文化主管部门提交的申请材料或者推荐材料应当包含下列内容：（一）项目介绍，包括项目的名称、历史、现状和价值；（二）传承情况，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；（三）保护要求，包括项目的保护单位、保护目标和采取的措施、步骤、管理制度；（四）有助于说明项目的视听资料等材料。
清单义务适用
-/
def check_2bdfbe7f95fd_17 : Rule := ⟨.duty, "向县级以上人民政府文化主管部门提交的申请材料或者推荐材料应当包含下列内容：", ["项目介绍，包括项目的名称、历史、现状和价值", "传承情况，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响", "保护要求，包括项目的保护单位、保护目标和采取的措施、步骤、管理制度", "有助于说明项目的视听资料等材料"]⟩
theorem rule_2bdfbe7f95fd_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_2bdfbe7f95fd_17.items[k]? = some s) (a : eligible e s) :
    review check_2bdfbe7f95fd_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2bdfbe7f95fd_17 e k s h a
example : tests check_2bdfbe7f95fd_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第三十四条（节选）　非物质文化遗产代表性项目的保护单位应当具备下列基本条件：（一）有该项目代表性传承人或者相对完整的资料；（二）有实施该项目保护计划的能力；（三）有开展传承、展示活动的场所和条件。
清单义务适用
-/
def check_2bdfbe7f95fd_34 : Rule := ⟨.duty, "非物质文化遗产代表性项目的保护单位应当具备下列基本条件：", ["有该项目代表性传承人或者相对完整的资料", "有实施该项目保护计划的能力", "有开展传承、展示活动的场所和条件"]⟩
theorem rule_2bdfbe7f95fd_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_2bdfbe7f95fd_34.items[k]? = some s) (a : eligible e s) :
    review check_2bdfbe7f95fd_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2bdfbe7f95fd_34 e k s h a
example : tests check_2bdfbe7f95fd_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五条（节选）　县级以上人民政府食品安全委员会承担下列职责：（一）研究部署、统筹指导本行政区域内的食品安全工作；（二）制定食品安全监督管理的重大政策措施；（三）研究、协调、决定有关食品安全监督管理职责；（四）督促落实、考核评价食品安全监督管理责任；（五）组织协调食品安全事故应急处置和调查处理工作；（六）建立健全协调联动、综合监督管理和信息共享机制；（七）本级人民政府规定的其他职责。
清单职责适用
-/
def check_73230c315ebb_5 : Rule := ⟨.responsibility, "县级以上人民政府食品安全委员会承担下列职责：", ["研究部署、统筹指导本行政区域内的食品安全工作", "制定食品安全监督管理的重大政策措施", "研究、协调、决定有关食品安全监督管理职责", "督促落实、考核评价食品安全监督管理责任", "组织协调食品安全事故应急处置和调查处理工作", "建立健全协调联动、综合监督管理和信息共享机制", "本级人民政府规定的其他职责"]⟩
theorem rule_73230c315ebb_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_73230c315ebb_5.items[k]? = some s) (a : eligible e s) :
    review check_73230c315ebb_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_73230c315ebb_5 e k s h a
example : tests check_73230c315ebb_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第二十六条（节选）　高速公路服务区应当提供下列服务设施：（一）短暂休息、停车场、饮用水供应、公共厕所等免费使用的公益性基本设施；（二）加油、购物、餐饮以及汽车维修等经营性基本设施；（三）绿化、水土保持、夜间照明及给排水、污水处理、备用电设备等功能性基本设施。
清单义务适用
-/
def check_b3ba3e7c2f82_26 : Rule := ⟨.duty, "高速公路服务区应当提供下列服务设施：", ["短暂休息、停车场、饮用水供应、公共厕所等免费使用的公益性基本设施", "加油、购物、餐饮以及汽车维修等经营性基本设施", "绿化、水土保持、夜间照明及给排水、污水处理、备用电设备等功能性基本设施"]⟩
theorem rule_b3ba3e7c2f82_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3ba3e7c2f82_26.items[k]? = some s) (a : eligible e s) :
    review check_b3ba3e7c2f82_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3ba3e7c2f82_26 e k s h a
example : tests check_b3ba3e7c2f82_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十二条（节选）　在高速公路及其用地范围内，禁止从事下列活动：（一）抛洒、堆放物品，倾倒垃圾，排放污水；（二）设置棚屋、摊点、维修场及其他临时设施；（三）取土采石，挖损路面，堵塞通道、涵洞、填充边沟；（四）种植作物，放养牲畜；（五）擅自安装、拆除、涂改、移动高速公路附属设施、公路标志；（六）随意上下乘客、装卸货物、载物拖地行驶；（七）利用高速公路边沟排水、蓄水灌溉、养殖；（八）其他侵占、污染等损害性活动。
清单禁止适用
-/
def check_b3ba3e7c2f82_32 : Rule := ⟨.prohibition, "在高速公路及其用地范围内，禁止从事下列活动：", ["抛洒、堆放物品，倾倒垃圾，排放污水", "设置棚屋、摊点、维修场及其他临时设施", "取土采石，挖损路面，堵塞通道、涵洞、填充边沟", "种植作物，放养牲畜", "擅自安装、拆除、涂改、移动高速公路附属设施、公路标志", "随意上下乘客、装卸货物、载物拖地行驶", "利用高速公路边沟排水、蓄水灌溉、养殖", "其他侵占、污染等损害性活动"]⟩
theorem rule_b3ba3e7c2f82_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3ba3e7c2f82_32.items[k]? = some s) (a : eligible e s) :
    review check_b3ba3e7c2f82_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b3ba3e7c2f82_32 e k s h a
example : tests check_b3ba3e7c2f82_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
