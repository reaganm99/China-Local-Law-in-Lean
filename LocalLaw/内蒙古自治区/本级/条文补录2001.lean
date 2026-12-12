import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第三十六条（节选）　开展专利行政执法活动，可以采取下列措施：（一）询问有关当事人，调查与涉嫌违法行为有关的情况，要求其说明或者提供与被调查行为有关的资料；（二）查阅、复制当事人与涉嫌专利违法行为有关的经营记录、票据、账册、合同等资料；（三）收集、调取、复制与涉嫌专利违法行为有关的电子数据；（四）采用拍照、摄像、测量等方式对涉嫌专利违法行为的场所实施现场检查和勘验；（五）检查与涉嫌专利违法行为有关的产品；（六）证据可能毁损、灭失或者以后难以取得的，依法先行登记保存；（七）对有证据证明是假冒他人专利的物品，依法查封或者扣押；（八）法律、法规规定的其他措施。
清单许可适用
-/
def check_732d5ae21aba_36 : Rule := ⟨.option, "开展专利行政执法活动，可以采取下列措施：", ["询问有关当事人，调查与涉嫌违法行为有关的情况，要求其说明或者提供与被调查行为有关的资料", "查阅、复制当事人与涉嫌专利违法行为有关的经营记录、票据、账册、合同等资料", "收集、调取、复制与涉嫌专利违法行为有关的电子数据", "采用拍照、摄像、测量等方式对涉嫌专利违法行为的场所实施现场检查和勘验", "检查与涉嫌专利违法行为有关的产品", "证据可能毁损、灭失或者以后难以取得的，依法先行登记保存", "对有证据证明是假冒他人专利的物品，依法查封或者扣押", "法律、法规规定的其他措施"]⟩
theorem rule_732d5ae21aba_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_732d5ae21aba_36.items[k]? = some s) (a : eligible e s) :
    review check_732d5ae21aba_36 e (k+1) = resolve .option (e.acted s) :=
  applicable check_732d5ae21aba_36 e k s h a
example : tests check_732d5ae21aba_36 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第七条（节选）　盟、设区的市级以上人才工作领导机构履行以下职能：（一）研究制定并指导落实中长期人才发展规划，健全人才培养、引进、使用、评价、流动和激励机制，推进人才发展体制机制改革；（二）统筹推进各类人才队伍建设和区域人才协调发展，研究处理全局性、战略性、跨地区、跨部门的人才工作重大事项；（三）对接上级重点人才计划，研究部署和落实人选培养推送工作，组织实施人才工程、计划、项目；（四）完善联系服务专家工作机制，组织开展人才工作宣传和理论研究；（五）加强人才工作目标责任制考核，指导督促人才工作重大部署落实。
清单职责适用
-/
def check_1ae0a7d47f2d_7 : Rule := ⟨.responsibility, "盟、设区的市级以上人才工作领导机构履行以下职能：", ["研究制定并指导落实中长期人才发展规划，健全人才培养、引进、使用、评价、流动和激励机制，推进人才发展体制机制改革", "统筹推进各类人才队伍建设和区域人才协调发展，研究处理全局性、战略性、跨地区、跨部门的人才工作重大事项", "对接上级重点人才计划，研究部署和落实人选培养推送工作，组织实施人才工程、计划、项目", "完善联系服务专家工作机制，组织开展人才工作宣传和理论研究", "加强人才工作目标责任制考核，指导督促人才工作重大部署落实"]⟩
theorem rule_1ae0a7d47f2d_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ae0a7d47f2d_7.items[k]? = some s) (a : eligible e s) :
    review check_1ae0a7d47f2d_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1ae0a7d47f2d_7 e k s h a
example : tests check_1ae0a7d47f2d_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五条（节选）　自治区人民代表大会及其常务委员会立法活动应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；（二）坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平；（三）坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动自治区高质量发展，保障以中国式现代化全面推进中华民族伟大复兴；（四）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（五）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_da16ed88b4cb_5 : Rule := ⟨.duty, "自治区人民代表大会及其常务委员会立法活动应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家", "坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平", "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动自治区高质量发展，保障以中国式现代化全面推进中华民族伟大复兴", "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_da16ed88b4cb_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_da16ed88b4cb_5.items[k]? = some s) (a : eligible e s) :
    review check_da16ed88b4cb_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_da16ed88b4cb_5 e k s h a
example : tests check_da16ed88b4cb_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第十条（节选）　重大事项议案或者报告应当包括以下内容：（一）重大事项的基本情况；（二）必要性、可行性说明；（三）有关法律法规和政策依据；（四）公众参与、专家论证、风险评估、合法性审查等情况；（五）各方面对重大事项的意见、建议及协商情况；（六）需要解决的主要问题和解决方案；（七）需要提交的其他有关资料。
清单义务适用
-/
def check_6adf3da2e57b_10 : Rule := ⟨.duty, "重大事项议案或者报告应当包括以下内容：", ["重大事项的基本情况", "必要性、可行性说明", "有关法律法规和政策依据", "公众参与、专家论证、风险评估、合法性审查等情况", "各方面对重大事项的意见、建议及协商情况", "需要解决的主要问题和解决方案", "需要提交的其他有关资料"]⟩
theorem rule_6adf3da2e57b_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_6adf3da2e57b_10.items[k]? = some s) (a : eligible e s) :
    review check_6adf3da2e57b_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6adf3da2e57b_10 e k s h a
example : tests check_6adf3da2e57b_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第七条（节选）　职工代表大会行使下列职权：（一）审议并表决集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（二）选举、罢免参加平等协商的职工方协商代表和职工董事、职工监事，并听取其履行职责情况报告；（三）选举依法进入破产程序企业参加债权人会议和债权人委员会中的职工代表；（四）推荐劳动模范候选人；（五）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，并提出意见；（六）对企业经营管理和劳动管理提出意见和建议；（七）围绕企业经营管理和职工生活福利等事项，征集职工代表大会代表提案和合理化建议；（八）监督企业执行劳动法律法规、实行企业事务公开、履行集体合同和劳动合同、执行职工代表大会决议和办理职工代表大会提案的情况；（九）法律、法规规定的其他职权。
清单职权适用
-/
def check_29dc5e47fe27_7 : Rule := ⟨.power, "职工代表大会行使下列职权：", ["审议并表决集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "选举、罢免参加平等协商的职工方协商代表和职工董事、职工监事，并听取其履行职责情况报告", "选举依法进入破产程序企业参加债权人会议和债权人委员会中的职工代表", "推荐劳动模范候选人", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，并提出意见", "对企业经营管理和劳动管理提出意见和建议", "围绕企业经营管理和职工生活福利等事项，征集职工代表大会代表提案和合理化建议", "监督企业执行劳动法律法规、实行企业事务公开、履行集体合同和劳动合同、执行职工代表大会决议和办理职工代表大会提案的情况", "法律、法规规定的其他职权"]⟩
theorem rule_29dc5e47fe27_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_29dc5e47fe27_7.items[k]? = some s) (a : eligible e s) :
    review check_29dc5e47fe27_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_29dc5e47fe27_7 e k s h a
example : tests check_29dc5e47fe27_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第十六条（节选）　厂务公开可以采取下列形式：（一）向职工代表大会通报或者报告事项；（二）通过联席会议、情况发布会等会议公布事项；（三）通过厂务公开栏公布事项；（四）通过企业内部网络、广播、报刊媒体公布事项；（五）便于职工知晓的其他形式。
清单许可适用
-/
def check_29dc5e47fe27_16 : Rule := ⟨.option, "厂务公开可以采取下列形式：", ["向职工代表大会通报或者报告事项", "通过联席会议、情况发布会等会议公布事项", "通过厂务公开栏公布事项", "通过企业内部网络、广播、报刊媒体公布事项", "便于职工知晓的其他形式"]⟩
theorem rule_29dc5e47fe27_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_29dc5e47fe27_16.items[k]? = some s) (a : eligible e s) :
    review check_29dc5e47fe27_16 e (k+1) = resolve .option (e.acted s) :=
  applicable check_29dc5e47fe27_16 e k s h a
example : tests check_29dc5e47fe27_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十七条（节选）　从事国民体质测定的单位，应当具备以下基本条件：（一）有合格的体质测定和健身指导人员；（二）有符合体质测定项目要求的场地和器材；（三）有处理测试数据的设备。
清单义务适用
-/
def check_1ed447b22618_47 : Rule := ⟨.duty, "从事国民体质测定的单位，应当具备以下基本条件：", ["有合格的体质测定和健身指导人员", "有符合体质测定项目要求的场地和器材", "有处理测试数据的设备"]⟩
theorem rule_1ed447b22618_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ed447b22618_47.items[k]? = some s) (a : eligible e s) :
    review check_1ed447b22618_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1ed447b22618_47 e k s h a
example : tests check_1ed447b22618_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十五条（节选）　对信用状况良好的信息主体，国家机关、法律法规授权的具有管理公共事务职能的组织可以依法采取下列激励措施：（一）在行政许可、行政确认、日常监督管理等行政管理和公共服务过程中，给予优先办理、容缺受理、减少检查频次等便利服务；（二）在实施财政性资金或者项目安排、招商引资配套优惠政策、融资服务等各类优惠政策中，同等条件下优先列为选择对象；（三）在政府采购、招标投标等公共资源交易活动中，依法给予信用加分、提升信用等次等待遇；（四）在教育培训、就业创业、社会保障等领域给予重点支持、资金补贴等扶助；（五）在“信用中国（内蒙古）”网站或者相关媒体上宣传推介；（六）法律、法规规定的其他激励措施。
清单许可适用
-/
def check_d3c87271b1e8_25 : Rule := ⟨.option, "对信用状况良好的信息主体，国家机关、法律法规授权的具有管理公共事务职能的组织可以依法采取下列激励措施：", ["在行政许可、行政确认、日常监督管理等行政管理和公共服务过程中，给予优先办理、容缺受理、减少检查频次等便利服务", "在实施财政性资金或者项目安排、招商引资配套优惠政策、融资服务等各类优惠政策中，同等条件下优先列为选择对象", "在政府采购、招标投标等公共资源交易活动中，依法给予信用加分、提升信用等次等待遇", "在教育培训、就业创业、社会保障等领域给予重点支持、资金补贴等扶助", "在“信用中国（内蒙古）”网站或者相关媒体上宣传推介", "法律、法规规定的其他激励措施"]⟩
theorem rule_d3c87271b1e8_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3c87271b1e8_25.items[k]? = some s) (a : eligible e s) :
    review check_d3c87271b1e8_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d3c87271b1e8_25 e k s h a
example : tests check_d3c87271b1e8_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十七条（节选）　对严重失信信息主体，国家机关、法律法规授权的具有管理公共事务职能的组织可以依法采取下列惩戒措施：（一）实施市场和行业禁入措施；（二）限制新增项目许可；（三）限制参与基础设施和公用事业特许经营；（四）限制申请财政性资金项目；（五）限制参与有关公共资源交易活动；（六）限制开展相关金融业务；（七）限制相关任职资格；（八）限制高消费活动；（九）限制获得或者取消荣誉称号、评先评优资格；（十）法律、法规规定可以采取的其他惩戒措施。
清单许可适用
-/
def check_d3c87271b1e8_27 : Rule := ⟨.option, "对严重失信信息主体，国家机关、法律法规授权的具有管理公共事务职能的组织可以依法采取下列惩戒措施：", ["实施市场和行业禁入措施", "限制新增项目许可", "限制参与基础设施和公用事业特许经营", "限制申请财政性资金项目", "限制参与有关公共资源交易活动", "限制开展相关金融业务", "限制相关任职资格", "限制高消费活动", "限制获得或者取消荣誉称号、评先评优资格", "法律、法规规定可以采取的其他惩戒措施"]⟩
theorem rule_d3c87271b1e8_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3c87271b1e8_27.items[k]? = some s) (a : eligible e s) :
    review check_d3c87271b1e8_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d3c87271b1e8_27 e k s h a
example : tests check_d3c87271b1e8_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第七条（节选）　职工董事、职工监事应当具备下列基本条件：（一）符合《中华人民共和国公司法》规定的担任董事、监事资格条件的本公司职工；（二）熟悉相关法律法规，具有参与议事和决策的能力；（三）能够代表职工利益，反映职工意愿，密切联系职工群众；（四）法律法规和公司章程规定的其他条件。
清单义务适用
-/
def check_71d722be9832_7 : Rule := ⟨.duty, "职工董事、职工监事应当具备下列基本条件：", ["符合《中华人民共和国公司法》规定的担任董事、监事资格条件的本公司职工", "熟悉相关法律法规，具有参与议事和决策的能力", "能够代表职工利益，反映职工意愿，密切联系职工群众", "法律法规和公司章程规定的其他条件"]⟩
theorem rule_71d722be9832_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_71d722be9832_7.items[k]? = some s) (a : eligible e s) :
    review check_71d722be9832_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_71d722be9832_7 e k s h a
example : tests check_71d722be9832_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第十四条（节选）　职工董事依法行使下列权利：（一）董事会在讨论决定有关工资、奖金、福利、劳动安全卫生、社会保险、变更劳动关系、裁员等涉及职工切身利益的重大问题和事项时，应当充分发表意见，反映职工合理诉求，维护职工合法权益；（二）在董事会研究确定公司高级管理人员的聘任、解聘时，如实反映职工代表大会民主评议公司管理人员的情况；（三）可以列席与其职责相关的公司行政办公会议和有关生产经营工作的重要会议；（四）向工会组织、有关部门和机构反映有关情况；（五）《中华人民共和国公司法》和公司章程规定的其他权利。
清单权利适用
-/
def check_71d722be9832_14 : Rule := ⟨.right, "职工董事依法行使下列权利：", ["董事会在讨论决定有关工资、奖金、福利、劳动安全卫生、社会保险、变更劳动关系、裁员等涉及职工切身利益的重大问题和事项时，应当充分发表意见，反映职工合理诉求，维护职工合法权益", "在董事会研究确定公司高级管理人员的聘任、解聘时，如实反映职工代表大会民主评议公司管理人员的情况", "可以列席与其职责相关的公司行政办公会议和有关生产经营工作的重要会议", "向工会组织、有关部门和机构反映有关情况", "《中华人民共和国公司法》和公司章程规定的其他权利"]⟩
theorem rule_71d722be9832_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_71d722be9832_14.items[k]? = some s) (a : eligible e s) :
    review check_71d722be9832_14 e (k+1) = resolve .right (e.acted s) :=
  applicable check_71d722be9832_14 e k s h a
example : tests check_71d722be9832_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第十五条（节选）　职工监事依法行使下列权利：（一）参与检查公司对涉及职工切身利益的法律、法规和公司规章制度的贯彻执行情况，通过监事会向董事会提出整改建议，或者督促经理层整改；（二）定期监督检查公司对职工各项保险基金、工会经费的提取缴纳情况和职工工资、福利、劳动保护、社会保险及劳动合同、集体合同等制度的执行情况；（三）列席与其职责相关的公司行政办公会议和有关生产经营工作的重要会议；（四）要求公司工会、公司有关部门通报相关情况，提供相关资料；（五）向上级工会、有关部门和机构反映有关情况；（六）《中华人民共和国公司法》和公司章程规定的其他权利。
清单权利适用
-/
def check_71d722be9832_15 : Rule := ⟨.right, "职工监事依法行使下列权利：", ["参与检查公司对涉及职工切身利益的法律、法规和公司规章制度的贯彻执行情况，通过监事会向董事会提出整改建议，或者督促经理层整改", "定期监督检查公司对职工各项保险基金、工会经费的提取缴纳情况和职工工资、福利、劳动保护、社会保险及劳动合同、集体合同等制度的执行情况", "列席与其职责相关的公司行政办公会议和有关生产经营工作的重要会议", "要求公司工会、公司有关部门通报相关情况，提供相关资料", "向上级工会、有关部门和机构反映有关情况", "《中华人民共和国公司法》和公司章程规定的其他权利"]⟩
theorem rule_71d722be9832_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_71d722be9832_15.items[k]? = some s) (a : eligible e s) :
    review check_71d722be9832_15 e (k+1) = resolve .right (e.acted s) :=
  applicable check_71d722be9832_15 e k s h a
example : tests check_71d722be9832_15 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第十五条（节选）　根据自然人、法人或者非法人组织的申请或者委托，公证机构可以办理下列公证服务：（一）提存；（二）保管遗嘱、遗产或者其他与公证事项有关的财产、物品、文书；（三）代写与公证事项有关的法律事务文书；（四）提供公证法律咨询；（五）公证存证；（六）为参与人民法院调解、取证、送达、保全、执行、拍卖等司法辅助事务提供公证服务；（七）为参与行政执法辅助事务提供公证服务；（八）代办与公证有关的登记、认证等委托事务；（九）参与尽职调查；（十）参与纠纷调解。
清单许可适用
-/
def check_72f411ea4910_15 : Rule := ⟨.option, "根据自然人、法人或者非法人组织的申请或者委托，公证机构可以办理下列公证服务：", ["提存", "保管遗嘱、遗产或者其他与公证事项有关的财产、物品、文书", "代写与公证事项有关的法律事务文书", "提供公证法律咨询", "公证存证", "为参与人民法院调解、取证、送达、保全、执行、拍卖等司法辅助事务提供公证服务", "为参与行政执法辅助事务提供公证服务", "代办与公证有关的登记、认证等委托事务", "参与尽职调查", "参与纠纷调解"]⟩
theorem rule_72f411ea4910_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_72f411ea4910_15.items[k]? = some s) (a : eligible e s) :
    review check_72f411ea4910_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_72f411ea4910_15 e k s h a
example : tests check_72f411ea4910_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第二十一条（节选）　自治区人民政府地方金融监督管理部门、地方金融工作机构发现地方金融组织涉嫌违法违规或者存在风险隐患的，可以采取下列措施：（一）约谈法定代表人、实际控制人、主要股东、董事、监事、高级管理人员或者有关工作人员，要求对业务活动以及风险状况等事项作出说明；（二）进行窗口指导；（三）动态调整检查频次或者监督管理评级；（四）责令公开说明或者定期报告；（五）提示经营风险或者相关人员任职风险；（六）通报有关部门或者单位对该地方金融组织予以重点关注，进行风险提示；（七）其他依法可以采取的措施。
清单许可适用
-/
def check_a9879d8c88d0_21 : Rule := ⟨.option, "自治区人民政府地方金融监督管理部门、地方金融工作机构发现地方金融组织涉嫌违法违规或者存在风险隐患的，可以采取下列措施：", ["约谈法定代表人、实际控制人、主要股东、董事、监事、高级管理人员或者有关工作人员，要求对业务活动以及风险状况等事项作出说明", "进行窗口指导", "动态调整检查频次或者监督管理评级", "责令公开说明或者定期报告", "提示经营风险或者相关人员任职风险", "通报有关部门或者单位对该地方金融组织予以重点关注，进行风险提示", "其他依法可以采取的措施"]⟩
theorem rule_a9879d8c88d0_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9879d8c88d0_21.items[k]? = some s) (a : eligible e s) :
    review check_a9879d8c88d0_21 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a9879d8c88d0_21 e k s h a
example : tests check_a9879d8c88d0_21 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第三十条（节选）　地方金融组织形成重大金融风险的，自治区人民政府地方金融监督管理部门可以采取下列措施：（一）责令暂停从事相关业务、开办新业务以及设立分支机构；（二）查封场所、设施或者扣押财物；（三）指导开展市场化重组；（四）经自治区人民政府批准，依法采取接管、安排其他同类地方金融组织实施业务托管等措施。
清单许可适用
-/
def check_a9879d8c88d0_30 : Rule := ⟨.option, "地方金融组织形成重大金融风险的，自治区人民政府地方金融监督管理部门可以采取下列措施：", ["责令暂停从事相关业务、开办新业务以及设立分支机构", "查封场所、设施或者扣押财物", "指导开展市场化重组", "经自治区人民政府批准，依法采取接管、安排其他同类地方金融组织实施业务托管等措施"]⟩
theorem rule_a9879d8c88d0_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9879d8c88d0_30.items[k]? = some s) (a : eligible e s) :
    review check_a9879d8c88d0_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a9879d8c88d0_30 e k s h a
example : tests check_a9879d8c88d0_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第三十二条（节选）　任何单位和个人不得从事下列非法金融活动：（一）非法吸收公众存款、非法发放贷款、非法发行有价证券、非法对外融资；（二）非法高利放贷，暴力催收贷款；（三）以广告、公开劝诱等方式，向社会不特定对象或者超出法定数量的特定对象开展资金募集宣传；（四）对投资收益或者投资效果作出保本、保收益、无风险等保证性承诺；（五）以其他方式进行的非法金融活动。
清单禁止适用
-/
def check_a9879d8c88d0_32 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列非法金融活动：", ["非法吸收公众存款、非法发放贷款、非法发行有价证券、非法对外融资", "非法高利放贷，暴力催收贷款", "以广告、公开劝诱等方式，向社会不特定对象或者超出法定数量的特定对象开展资金募集宣传", "对投资收益或者投资效果作出保本、保收益、无风险等保证性承诺", "以其他方式进行的非法金融活动"]⟩
theorem rule_a9879d8c88d0_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9879d8c88d0_32.items[k]? = some s) (a : eligible e s) :
    review check_a9879d8c88d0_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a9879d8c88d0_32 e k s h a
example : tests check_a9879d8c88d0_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十八条（节选）　道路与管线施工，除遵守本条例第三十七条的规定外，还应当遵守下列防尘规定：（一）施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施；（二）对已回填后的沟槽，应当采取夯实、洒水、覆盖等措施；（三）使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水。
清单义务适用
-/
def check_d4b55fb3a4a9_38 : Rule := ⟨.duty, "道路与管线施工，除遵守本条例第三十七条的规定外，还应当遵守下列防尘规定：", ["施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施", "对已回填后的沟槽，应当采取夯实、洒水、覆盖等措施", "使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水"]⟩
theorem rule_d4b55fb3a4a9_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4b55fb3a4a9_38.items[k]? = some s) (a : eligible e s) :
    review check_d4b55fb3a4a9_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4b55fb3a4a9_38 e k s h a
example : tests check_d4b55fb3a4a9_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十九条（节选）　道路保洁作业应当遵守下列防尘规定：（一）城市主要道路、广场、停车场和其他公共场所，推行清洁动力机械化清扫等低尘作业方式；（二）采用人工方式清扫道路的，应当符合市容环境卫生作业规范；（三）路面破损的，应当采取防尘措施，及时修复；（四）下水管道的清疏污泥应当在当日清运，不得在道路上堆积。
清单义务适用
-/
def check_d4b55fb3a4a9_39 : Rule := ⟨.duty, "道路保洁作业应当遵守下列防尘规定：", ["城市主要道路、广场、停车场和其他公共场所，推行清洁动力机械化清扫等低尘作业方式", "采用人工方式清扫道路的，应当符合市容环境卫生作业规范", "路面破损的，应当采取防尘措施，及时修复", "下水管道的清疏污泥应当在当日清运，不得在道路上堆积"]⟩
theorem rule_d4b55fb3a4a9_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4b55fb3a4a9_39.items[k]? = some s) (a : eligible e s) :
    review check_d4b55fb3a4a9_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4b55fb3a4a9_39 e k s h a
example : tests check_d4b55fb3a4a9_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十三条（节选）　宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当提交以下材料：（一）申请书，内容包括捐赠金额、捐赠目的；（二）境外捐赠组织或者个人的相关信息材料；（三）捐赠资金使用计划。
清单义务适用
-/
def check_2e018201071f_53 : Rule := ⟨.duty, "宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当提交以下材料：", ["申请书，内容包括捐赠金额、捐赠目的", "境外捐赠组织或者个人的相关信息材料", "捐赠资金使用计划"]⟩
theorem rule_2e018201071f_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e018201071f_53.items[k]? = some s) (a : eligible e s) :
    review check_2e018201071f_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e018201071f_53 e k s h a
example : tests check_2e018201071f_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四十九条（节选）　消费者权益保护委员会除履行《中华人民共和国消费者权益保护法》规定的职责外，还应当履行下列职能：（一）开展保护消费者权益的法律、法规和消费知识的宣传，对下级消费者权益保护委员会的业务工作进行指导；（二）开展国民消费教育和消费理论研讨活动，根据消费者的意见对商品和服务的质量、价格、计量、性能、安全、卫生及售后服务等情况进行调查、比较、测试、分析，并公布结果；（三）向政府及有关部门提出制定、实施保护消费者权益行政措施的建议；（四）针对消费投诉的处理情况，不定期地发布消费警示信息、消费指导信息和消费投诉情况。
清单义务适用
-/
def check_ea70e8b522a3_49 : Rule := ⟨.duty, "消费者权益保护委员会除履行《中华人民共和国消费者权益保护法》规定的职责外，还应当履行下列职能：", ["开展保护消费者权益的法律、法规和消费知识的宣传，对下级消费者权益保护委员会的业务工作进行指导", "开展国民消费教育和消费理论研讨活动，根据消费者的意见对商品和服务的质量、价格、计量、性能、安全、卫生及售后服务等情况进行调查、比较、测试、分析，并公布结果", "向政府及有关部门提出制定、实施保护消费者权益行政措施的建议", "针对消费投诉的处理情况，不定期地发布消费警示信息、消费指导信息和消费投诉情况"]⟩
theorem rule_ea70e8b522a3_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_ea70e8b522a3_49.items[k]? = some s) (a : eligible e s) :
    review check_ea70e8b522a3_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ea70e8b522a3_49 e k s h a
example : tests check_ea70e8b522a3_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第七条（节选）　旗县级以上精神文明建设委员会工作机构应当履行以下职责：（一）拟定文明行为促进工作相关规划和计划；（二）组织、协调有关单位开展文明行为促进工作；（三）督促、检查文明行为促进工作落实情况；（四）督导相关单位受理并按照规定办理有关建议、投诉；（五）组织开展文明行为先进典型宣传、表彰等活动；（六）开展其他有关文明行为促进工作。
清单义务适用
-/
def check_65c2a0754ffb_7 : Rule := ⟨.duty, "旗县级以上精神文明建设委员会工作机构应当履行以下职责：", ["拟定文明行为促进工作相关规划和计划", "组织、协调有关单位开展文明行为促进工作", "督促、检查文明行为促进工作落实情况", "督导相关单位受理并按照规定办理有关建议、投诉", "组织开展文明行为先进典型宣传、表彰等活动", "开展其他有关文明行为促进工作"]⟩
theorem rule_65c2a0754ffb_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_65c2a0754ffb_7.items[k]? = some s) (a : eligible e s) :
    review check_65c2a0754ffb_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_65c2a0754ffb_7 e k s h a
example : tests check_65c2a0754ffb_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十二条（节选）　无线电管理机构依法开展行政执法和监督检查时，可以采取下列措施：（一）进入现场检查、勘验、取证；（二）要求被检查、调查的单位或者个人提供有关资料；（三）询问当事人和证人，制作询问笔录；（四）要求暂时停止使用有关设备；（五）提出限期整改要求；（六）实施必要的技术性制止或者阻断措施；（七）依法查封、暂扣非法或者产生有害干扰的无线电台（站）、无线电发射设备或者可以辐射无线电波的非无线电设备。
清单许可适用
-/
def check_d214ececace4_32 : Rule := ⟨.option, "无线电管理机构依法开展行政执法和监督检查时，可以采取下列措施：", ["进入现场检查、勘验、取证", "要求被检查、调查的单位或者个人提供有关资料", "询问当事人和证人，制作询问笔录", "要求暂时停止使用有关设备", "提出限期整改要求", "实施必要的技术性制止或者阻断措施", "依法查封、暂扣非法或者产生有害干扰的无线电台（站）、无线电发射设备或者可以辐射无线电波的非无线电设备"]⟩
theorem rule_d214ececace4_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_d214ececace4_32.items[k]? = some s) (a : eligible e s) :
    review check_d214ececace4_32 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d214ececace4_32 e k s h a
example : tests check_d214ececace4_32 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十二条（节选）　消防安全重点单位，除应当履行第二十一条规定的职责外，还应当履行下列消防安全职责：（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；（二）建立消防档案，确定消防安全重点部位；（三）实行防火日查制度，建立日查记录；（四）对职工进行消防安全培训。
清单义务适用
-/
def check_f1006d1b24f5_22 : Rule := ⟨.duty, "消防安全重点单位，除应当履行第二十一条规定的职责外，还应当履行下列消防安全职责：", ["确定消防安全管理人，组织实施本单位的消防安全管理工作", "建立消防档案，确定消防安全重点部位", "实行防火日查制度，建立日查记录", "对职工进行消防安全培训"]⟩
theorem rule_f1006d1b24f5_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_f1006d1b24f5_22.items[k]? = some s) (a : eligible e s) :
    review check_f1006d1b24f5_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f1006d1b24f5_22 e k s h a
example : tests check_f1006d1b24f5_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十二条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约或者临时管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发公共事件等方面的规章制度；（三）执行业主大会和业主委员会作出的决定；（四）按照国家有关规定交纳住宅专项维修资金；（五）按照约定支付物业服务费用；（六）履行房屋安全使用责任；（七）配合物业服务人实施物业管理；（八）按照规定分类投放生活垃圾；（九）法律、法规规定的其他义务。
清单义务适用
-/
def check_3a4804a65aff_12 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约或者临时管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发公共事件等方面的规章制度", "执行业主大会和业主委员会作出的决定", "按照国家有关规定交纳住宅专项维修资金", "按照约定支付物业服务费用", "履行房屋安全使用责任", "配合物业服务人实施物业管理", "按照规定分类投放生活垃圾", "法律、法规规定的其他义务"]⟩
theorem rule_3a4804a65aff_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a4804a65aff_12.items[k]? = some s) (a : eligible e s) :
    review check_3a4804a65aff_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3a4804a65aff_12 e k s h a
example : tests check_3a4804a65aff_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十一条（节选）　任何单位和个人不得实施下列改装、拼装、加装电动自行车的行为：（一）拆除或者改变限速装置，使最高设计时速超过强制性国家标准；（二）拼装电动自行车或者更改车架；（三）改变电动机、电池组等影响车辆安全性能的部件；（四）加装车篷、车厢等改变外形结构影响行驶安全的装置；（五）加装车载充电器、高分贝音响、高强度照明装置；（六）改变整车编码、电动机编码；（七）法律、行政法规禁止的其他行为。
清单禁止适用
-/
def check_9139632c2e46_11 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列改装、拼装、加装电动自行车的行为：", ["拆除或者改变限速装置，使最高设计时速超过强制性国家标准", "拼装电动自行车或者更改车架", "改变电动机、电池组等影响车辆安全性能的部件", "加装车篷、车厢等改变外形结构影响行驶安全的装置", "加装车载充电器、高分贝音响、高强度照明装置", "改变整车编码、电动机编码", "法律、行政法规禁止的其他行为"]⟩
theorem rule_9139632c2e46_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_9139632c2e46_11.items[k]? = some s) (a : eligible e s) :
    review check_9139632c2e46_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9139632c2e46_11 e k s h a
example : tests check_9139632c2e46_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第四十二条（节选）　任何组织和个人不得实施以下行为：（一）非法提供、获取、采集、归集、查询、存储、使用、共享、公开、加工、传输以及买卖信用信息；（二）超出与信用主体约定的范围使用信用信息；（三）窃取、篡改、虚构、违规删除信用信息；（四）泄露未经授权公开的信用信息；（五）泄露涉及国家秘密、商业秘密、个人隐私的信用信息；（六）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_e5e4a3629762_42 : Rule := ⟨.prohibition, "任何组织和个人不得实施以下行为：", ["非法提供、获取、采集、归集、查询、存储、使用、共享、公开、加工、传输以及买卖信用信息", "超出与信用主体约定的范围使用信用信息", "窃取、篡改、虚构、违规删除信用信息", "泄露未经授权公开的信用信息", "泄露涉及国家秘密、商业秘密、个人隐私的信用信息", "法律、法规禁止的其他行为"]⟩
theorem rule_e5e4a3629762_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5e4a3629762_42.items[k]? = some s) (a : eligible e s) :
    review check_e5e4a3629762_42 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e5e4a3629762_42 e k s h a
example : tests check_e5e4a3629762_42 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十三条（节选）　旗县级以上红十字会开展公开募捐可以采取下列方式：（一）组织义演、义卖、义展、义拍等活动；（二）在公共场所设置募捐箱；（三）设立募捐接受站点；（四）通过广播、电视、报刊、互联网等媒体发布募捐信息；（五）其他公开募捐方式。
清单许可适用
-/
def check_6d56e5c5938b_33 : Rule := ⟨.option, "旗县级以上红十字会开展公开募捐可以采取下列方式：", ["组织义演、义卖、义展、义拍等活动", "在公共场所设置募捐箱", "设立募捐接受站点", "通过广播、电视、报刊、互联网等媒体发布募捐信息", "其他公开募捐方式"]⟩
theorem rule_6d56e5c5938b_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_6d56e5c5938b_33.items[k]? = some s) (a : eligible e s) :
    review check_6d56e5c5938b_33 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6d56e5c5938b_33 e k s h a
example : tests check_6d56e5c5938b_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第三条（节选）　苏木、乡、民族乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举苏木达、副苏木达，乡长、副乡长，镇长、副镇长；（八）听取和审议本级人民政府的工作报告；（九）听取和审议苏木、乡、民族乡、镇的人民代表大会主席团的工作报告；（十）撤销本级人民政府不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_5f6b287f57d4_3 : Rule := ⟨.power, "苏木、乡、民族乡、镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举苏木达、副苏木达，乡长、副乡长，镇长、副镇长", "听取和审议本级人民政府的工作报告", "听取和审议苏木、乡、民族乡、镇的人民代表大会主席团的工作报告", "撤销本级人民政府不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_5f6b287f57d4_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f6b287f57d4_3.items[k]? = some s) (a : eligible e s) :
    review check_5f6b287f57d4_3 e (k+1) = resolve .power (e.acted s) :=
  applicable check_5f6b287f57d4_3 e k s h a
example : tests check_5f6b287f57d4_3 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二十四条（节选）　行政执法监督机构开展监督检查时，可以采取下列方式：（一）调阅行政执法案卷和其他有关材料；（二）询问行政执法人员、行政管理相对人和其他相关人员；（三）委托社会组织进行鉴定、评估、检测、勘验；（四）采用必要的录音、录像等方式收集、保全证据；（五）组织召开听证会、专家论证会。
清单许可适用
-/
def check_b978bc9677f3_24 : Rule := ⟨.option, "行政执法监督机构开展监督检查时，可以采取下列方式：", ["调阅行政执法案卷和其他有关材料", "询问行政执法人员、行政管理相对人和其他相关人员", "委托社会组织进行鉴定、评估、检测、勘验", "采用必要的录音、录像等方式收集、保全证据", "组织召开听证会、专家论证会"]⟩
theorem rule_b978bc9677f3_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_b978bc9677f3_24.items[k]? = some s) (a : eligible e s) :
    review check_b978bc9677f3_24 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b978bc9677f3_24 e k s h a
example : tests check_b978bc9677f3_24 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第四条（节选）　防沙治沙工作应当遵循以下原则：（一）统一规划，因地制宜，分步实施，坚持区域防治与重点防治相结合；（二）预防为主，防治结合，综合治理；（三）保护和恢复植被与合理利用自然资源相结合；（四）遵循生态规律，依靠科技进步；（五）改善生态环境与帮助农牧民增收致富相结合；（六）国家支持与地方自力更生相结合，政府组织与社会各界参与相结合，鼓励单位、个人承包防治；（七）保障防沙治沙者的合法权益。
清单义务适用
-/
def check_25760ed43daa_4 : Rule := ⟨.duty, "防沙治沙工作应当遵循以下原则：", ["统一规划，因地制宜，分步实施，坚持区域防治与重点防治相结合", "预防为主，防治结合，综合治理", "保护和恢复植被与合理利用自然资源相结合", "遵循生态规律，依靠科技进步", "改善生态环境与帮助农牧民增收致富相结合", "国家支持与地方自力更生相结合，政府组织与社会各界参与相结合，鼓励单位、个人承包防治", "保障防沙治沙者的合法权益"]⟩
theorem rule_25760ed43daa_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_25760ed43daa_4.items[k]? = some s) (a : eligible e s) :
    review check_25760ed43daa_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_25760ed43daa_4 e k s h a
example : tests check_25760ed43daa_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第十八条（节选）　预算草案初步方案应当重点说明下列内容：（一）预算编制原则、政策要求、收入来源和支出依据；（二）重点支出、重大投资项目、对下级转移支付安排情况；（三）重点专项资金和重大投资项目资金使用的绩效目标和实现措施；（四）政府债务还本付息资金纳入预算情况；（五）政府性基金预算、社会保险基金预算、国有资本经营预算安排情况；（六）应当重点说明的其他内容。
清单义务适用
-/
def check_2d1d29bf5950_18 : Rule := ⟨.duty, "预算草案初步方案应当重点说明下列内容：", ["预算编制原则、政策要求、收入来源和支出依据", "重点支出、重大投资项目、对下级转移支付安排情况", "重点专项资金和重大投资项目资金使用的绩效目标和实现措施", "政府债务还本付息资金纳入预算情况", "政府性基金预算、社会保险基金预算、国有资本经营预算安排情况", "应当重点说明的其他内容"]⟩
theorem rule_2d1d29bf5950_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d1d29bf5950_18.items[k]? = some s) (a : eligible e s) :
    review check_2d1d29bf5950_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d1d29bf5950_18 e k s h a
example : tests check_2d1d29bf5950_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十条（节选）　旗县级以上人民代表大会审查预算草案和预算报告时，在法定审查内容的基础上，还应当重点审查下列内容：（一）支出预算总量安排是否与财力相适应；（二）支出预算结构是否优化，重点支出是否得到保障；（三）重点支出和重大投资项目安排是否符合本地区经济社会发展实际，是否履行了相关决策程序；（四）重点支出和重大投资项目绩效目标的设置是否明确、科学、合理，实现措施是否切实可行；（五）政府债务还本付息资金是否纳入预算；（六）财政事权与支出责任划分是否清晰；（七）政府性基金预算、社会保险基金预算、国有资本经营预算安排情况；（八）应当重点审查的其他内容。
清单义务适用
-/
def check_2d1d29bf5950_20 : Rule := ⟨.duty, "旗县级以上人民代表大会审查预算草案和预算报告时，在法定审查内容的基础上，还应当重点审查下列内容：", ["支出预算总量安排是否与财力相适应", "支出预算结构是否优化，重点支出是否得到保障", "重点支出和重大投资项目安排是否符合本地区经济社会发展实际，是否履行了相关决策程序", "重点支出和重大投资项目绩效目标的设置是否明确、科学、合理，实现措施是否切实可行", "政府债务还本付息资金是否纳入预算", "财政事权与支出责任划分是否清晰", "政府性基金预算、社会保险基金预算、国有资本经营预算安排情况", "应当重点审查的其他内容"]⟩
theorem rule_2d1d29bf5950_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d1d29bf5950_20.items[k]? = some s) (a : eligible e s) :
    review check_2d1d29bf5950_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d1d29bf5950_20 e k s h a
example : tests check_2d1d29bf5950_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十九条（节选）　旗县级以上人民代表大会常务委员会、苏木乡级人民代表大会对本级决算草案审查时，在法定审查内容的基础上，还应当重点审查下列内容：（一）重点支出及重大投资项目绩效情况；（二）未完成预算的主要原因以及存在的主要问题；（三）重点审查的部门决算和开发区（园区）决算及其绩效情况；（四）政府性基金决算、社会保险基金决算、国有资本经营决算情况；（五）对审计查出问题的整改情况；（六）应当重点审查的其他内容。
清单义务适用
-/
def check_2d1d29bf5950_39 : Rule := ⟨.duty, "旗县级以上人民代表大会常务委员会、苏木乡级人民代表大会对本级决算草案审查时，在法定审查内容的基础上，还应当重点审查下列内容：", ["重点支出及重大投资项目绩效情况", "未完成预算的主要原因以及存在的主要问题", "重点审查的部门决算和开发区（园区）决算及其绩效情况", "政府性基金决算、社会保险基金决算、国有资本经营决算情况", "对审计查出问题的整改情况", "应当重点审查的其他内容"]⟩
theorem rule_2d1d29bf5950_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d1d29bf5950_39.items[k]? = some s) (a : eligible e s) :
    review check_2d1d29bf5950_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d1d29bf5950_39 e k s h a
example : tests check_2d1d29bf5950_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
