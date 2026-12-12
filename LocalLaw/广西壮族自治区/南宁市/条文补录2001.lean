import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第八条（节选）　管理委员会依法行使下列职权：（一）编制开发区经济和社会发展规划、开发区建设总体规划和专项规划，经市人民政府批准后组织实施；（二）组织建设和管理开发区的各项基础设施和公共设施；（三）负责开发区的招商引资和促进国际经贸合作、技术合作；（四）按照规定权限对开发区内的各类投资项目进行审批、核准、备案；（五）对开发区内的企事业单位进行监督、指导和管理；（六）管理开发区人事、劳动行政事务，保护职工和用人单位的合法权益；（七）管理开发区各项社会事务；（八）对有关部门在开发区内的分支机构和派出机构进行协调；（九）制定和组织实施开发区各项管理规定；（十）行使市人民政府及有关部门授予和委托的其他行政管理职权。
清单职权适用
-/
def check_da0d7566ae59_8 : Rule := ⟨.power, "管理委员会依法行使下列职权：", ["编制开发区经济和社会发展规划、开发区建设总体规划和专项规划，经市人民政府批准后组织实施", "组织建设和管理开发区的各项基础设施和公共设施", "负责开发区的招商引资和促进国际经贸合作、技术合作", "按照规定权限对开发区内的各类投资项目进行审批、核准、备案", "对开发区内的企事业单位进行监督、指导和管理", "管理开发区人事、劳动行政事务，保护职工和用人单位的合法权益", "管理开发区各项社会事务", "对有关部门在开发区内的分支机构和派出机构进行协调", "制定和组织实施开发区各项管理规定", "行使市人民政府及有关部门授予和委托的其他行政管理职权"]⟩
theorem rule_da0d7566ae59_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_da0d7566ae59_8.items[k]? = some s) (a : eligible e s) :
    review check_da0d7566ae59_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_da0d7566ae59_8 e k s h a
example : tests check_da0d7566ae59_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第三十一条（节选）　归侨、侨眷及其依法组成的经济组织在开发区兴办的侨属企业依法享受下列优惠政策：（一）按规定享受国家的税收优惠；（二）侨属企业的外汇收入，可按国家有关规定开立现汇账户；（三）开发区财政每年安排一定的资金扶持侨属企业发展生产；（四）优先安排侨属企业经有关部门批准实施的技改项目的贷款贴息。
清单权利适用
-/
def check_da0d7566ae59_31 : Rule := ⟨.right, "归侨、侨眷及其依法组成的经济组织在开发区兴办的侨属企业依法享受下列优惠政策：", ["按规定享受国家的税收优惠", "侨属企业的外汇收入，可按国家有关规定开立现汇账户", "开发区财政每年安排一定的资金扶持侨属企业发展生产", "优先安排侨属企业经有关部门批准实施的技改项目的贷款贴息"]⟩
theorem rule_da0d7566ae59_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_da0d7566ae59_31.items[k]? = some s) (a : eligible e s) :
    review check_da0d7566ae59_31 e (k+1) = resolve .right (e.acted s) :=
  applicable check_da0d7566ae59_31 e k s h a
example : tests check_da0d7566ae59_31 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第七条（节选）　公益林区划界定应当遵循以下原则：（一）生态优先、确保重点、因地制宜、集中连片、合理布局；（二）尊重林权所有者和经营者的自主权，维护林权的稳定性。
清单义务适用
-/
def check_849f0217b32c_7 : Rule := ⟨.duty, "公益林区划界定应当遵循以下原则：", ["生态优先、确保重点、因地制宜、集中连片、合理布局", "尊重林权所有者和经营者的自主权，维护林权的稳定性"]⟩
theorem rule_849f0217b32c_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_849f0217b32c_7.items[k]? = some s) (a : eligible e s) :
    review check_849f0217b32c_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_849f0217b32c_7 e k s h a
example : tests check_849f0217b32c_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十六条（节选）　法规草案说明应当包含以下内容：（一）制定或者修改法规的必要性、可行性、依据；（二）主要内容；（三）法规草案与本市其他地方性法规、部门规章、自治区人民政府规章不一致的规定及理由；（四）行政执法主体的职责和职权划分等重大问题，有关重大分歧意见的协调处理情况；（五）设立行政处罚、行政许可、行政强制等重大行政措施的必要性、合理性、可行性和可能产生的影响，以及论证、听证、评估情况；（六）听取和采纳意见的情况；（七）其他应当予以说明的情况。
清单义务适用
-/
def check_1cf7b48db569_16 : Rule := ⟨.duty, "法规草案说明应当包含以下内容：", ["制定或者修改法规的必要性、可行性、依据", "主要内容", "法规草案与本市其他地方性法规、部门规章、自治区人民政府规章不一致的规定及理由", "行政执法主体的职责和职权划分等重大问题，有关重大分歧意见的协调处理情况", "设立行政处罚、行政许可、行政强制等重大行政措施的必要性、合理性、可行性和可能产生的影响，以及论证、听证、评估情况", "听取和采纳意见的情况", "其他应当予以说明的情况"]⟩
theorem rule_1cf7b48db569_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_1cf7b48db569_16.items[k]? = some s) (a : eligible e s) :
    review check_1cf7b48db569_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1cf7b48db569_16 e k s h a
example : tests check_1cf7b48db569_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第九条（节选）　市政道路挖掘和地下管线工程施工现场除遵守本条例第八条的规定外，还应当遵守下列防尘规定：（一）采取分段开挖、分段回填的方式施工，对回填后的沟槽采取覆盖或者洒水等抑尘措施；（二）使用风钻挖掘地面和清扫施工现场时，进行洒水降尘；（三）对车辆通行的临时道路实施硬化、洒水和清扫。
清单义务适用
-/
def check_24ad716a342c_9 : Rule := ⟨.duty, "市政道路挖掘和地下管线工程施工现场除遵守本条例第八条的规定外，还应当遵守下列防尘规定：", ["采取分段开挖、分段回填的方式施工，对回填后的沟槽采取覆盖或者洒水等抑尘措施", "使用风钻挖掘地面和清扫施工现场时，进行洒水降尘", "对车辆通行的临时道路实施硬化、洒水和清扫"]⟩
theorem rule_24ad716a342c_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_24ad716a342c_9.items[k]? = some s) (a : eligible e s) :
    review check_24ad716a342c_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_24ad716a342c_9 e k s h a
example : tests check_24ad716a342c_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十四条（节选）　建筑垃圾的消纳、利用场地应当采取下列防尘措施：（一）按照规定设置围挡，对出入口进行硬化；（二）按照规定设置车辆冲洗设施，配套设置排水、泥浆沉淀设施；（三）作业区配备并使用降尘防尘装置，产生扬尘的工序采取湿法作业或者降尘措施；（四）闲置超过一个月或者消纳达到设计标高的作业区域采取恢复绿化植被及其他有效措施防止扬尘；（五）建筑垃圾消纳场停止使用的，自停止使用之日起进行绿化或者采取铺装等防尘措施。
清单义务适用
-/
def check_24ad716a342c_14 : Rule := ⟨.duty, "建筑垃圾的消纳、利用场地应当采取下列防尘措施：", ["按照规定设置围挡，对出入口进行硬化", "按照规定设置车辆冲洗设施，配套设置排水、泥浆沉淀设施", "作业区配备并使用降尘防尘装置，产生扬尘的工序采取湿法作业或者降尘措施", "闲置超过一个月或者消纳达到设计标高的作业区域采取恢复绿化植被及其他有效措施防止扬尘", "建筑垃圾消纳场停止使用的，自停止使用之日起进行绿化或者采取铺装等防尘措施"]⟩
theorem rule_24ad716a342c_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_24ad716a342c_14.items[k]? = some s) (a : eligible e s) :
    review check_24ad716a342c_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_24ad716a342c_14 e k s h a
example : tests check_24ad716a342c_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十一条（节选）　机动车排气污染检测不得有以下行为：（一）用其他车辆代替报检车辆上线检测；（二）减少被测气体的摄入量，或者稀释被测气体的浓度；（三）篡改检测限值、检测数据、被检车辆参数、大气环境参数、检测结果；（四）故意造成远程监控设备失效；（五）以临时更换机动车污染控制装置等方式通过机动车排放检验；（六）出具虚假排放检验报告；（七）其他弄虚作假、人为干扰正常检测过程的行为。
清单禁止适用
-/
def check_3e0acf13b01c_11 : Rule := ⟨.prohibition, "机动车排气污染检测不得有以下行为：", ["用其他车辆代替报检车辆上线检测", "减少被测气体的摄入量，或者稀释被测气体的浓度", "篡改检测限值、检测数据、被检车辆参数、大气环境参数、检测结果", "故意造成远程监控设备失效", "以临时更换机动车污染控制装置等方式通过机动车排放检验", "出具虚假排放检验报告", "其他弄虚作假、人为干扰正常检测过程的行为"]⟩
theorem rule_3e0acf13b01c_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_3e0acf13b01c_11.items[k]? = some s) (a : eligible e s) :
    review check_3e0acf13b01c_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_3e0acf13b01c_11 e k s h a
example : tests check_3e0acf13b01c_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第十条（节选）　南宁急救医疗中心主要承担以下职责：（一）负责全市社会急救医疗的组织、指挥和调度；（二）负责全市社会急救医疗的业务指导以及质量控制；（三）参与重大活动急救医疗保障和突发事件紧急医疗救援工作；（四）组织开展社会急救知识普及、技能培训和急救医疗科研工作；（五）负责社会急救医疗信息的收集、统计、分析、报告。
清单职责适用
-/
def check_22dd605bb453_10 : Rule := ⟨.responsibility, "南宁急救医疗中心主要承担以下职责：", ["负责全市社会急救医疗的组织、指挥和调度", "负责全市社会急救医疗的业务指导以及质量控制", "参与重大活动急救医疗保障和突发事件紧急医疗救援工作", "组织开展社会急救知识普及、技能培训和急救医疗科研工作", "负责社会急救医疗信息的收集、统计、分析、报告"]⟩
theorem rule_22dd605bb453_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_22dd605bb453_10.items[k]? = some s) (a : eligible e s) :
    review check_22dd605bb453_10 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_22dd605bb453_10 e k s h a
example : tests check_22dd605bb453_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第十二条（节选）　急救医疗站（点）承担以下职责：（一）服从南宁急救医疗中心的统一调度，负责急、危、重伤病员以及灾害性、突发性事件伤病员的现场救护和转送工作；（二）及时反馈社会急救信息；（三）定期开展急救培训以及演练；（四）开展急救医疗常识宣传。
清单职责适用
-/
def check_22dd605bb453_12 : Rule := ⟨.responsibility, "急救医疗站（点）承担以下职责：", ["服从南宁急救医疗中心的统一调度，负责急、危、重伤病员以及灾害性、突发性事件伤病员的现场救护和转送工作", "及时反馈社会急救信息", "定期开展急救培训以及演练", "开展急救医疗常识宣传"]⟩
theorem rule_22dd605bb453_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_22dd605bb453_12.items[k]? = some s) (a : eligible e s) :
    review check_22dd605bb453_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_22dd605bb453_12 e k s h a
example : tests check_22dd605bb453_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第四十五条（节选）　禁止下列扰乱道路交通安全管理的行为：（一）假冒道路交通安全违法行为人的名义接受处罚的；（二）假冒道路交通事故当事人的名义接受处理的；（三）冒充机动车驾驶证申领人参加机动车驾驶证核发考试的；（四）冒充机动车驾驶证持有人参加机动车驾驶证违法记分满分重考的；（五）利用他人机动车驾驶证或者向他人提供机动车驾驶证办理交通违法记分、交通违法处罚、交通事故处理的。
清单禁止适用
-/
def check_c0ea741b3101_45 : Rule := ⟨.prohibition, "禁止下列扰乱道路交通安全管理的行为：", ["假冒道路交通安全违法行为人的名义接受处罚的", "假冒道路交通事故当事人的名义接受处理的", "冒充机动车驾驶证申领人参加机动车驾驶证核发考试的", "冒充机动车驾驶证持有人参加机动车驾驶证违法记分满分重考的", "利用他人机动车驾驶证或者向他人提供机动车驾驶证办理交通违法记分、交通违法处罚、交通事故处理的"]⟩
theorem rule_c0ea741b3101_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_c0ea741b3101_45.items[k]? = some s) (a : eligible e s) :
    review check_c0ea741b3101_45 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_c0ea741b3101_45 e k s h a
example : tests check_c0ea741b3101_45 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第六条（节选）　管理委员会依法行使下列职权：（一）编制经济技术开发区经济和社会发展规划和计划、园区建设总体规划和专项规划，经市人民政府批准后组织实施；（二）组织建设和管理经济技术开发区的各项基础设施和公共设施；（三）负责经济技术开发区的招商引资和国际经济技术合作；（四）按照规定权限核准、审批经济技术开发区内的各类投资项目；（五）管理经济技术开发区人事、劳动行政事务，保护职工和用人单位的合法权益；（六）管理经济技术开发区的各项社会事务；（七）对有关部门在经济技术开发区内的分支机构和派出机构进行协调、监督；（八）制定和实施经济技术开发区有关管理规定；（九）市人民政府及有关部门授予和委托的其他行政管理职权。
清单职权适用
-/
def check_be165f0c0486_6 : Rule := ⟨.power, "管理委员会依法行使下列职权：", ["编制经济技术开发区经济和社会发展规划和计划、园区建设总体规划和专项规划，经市人民政府批准后组织实施", "组织建设和管理经济技术开发区的各项基础设施和公共设施", "负责经济技术开发区的招商引资和国际经济技术合作", "按照规定权限核准、审批经济技术开发区内的各类投资项目", "管理经济技术开发区人事、劳动行政事务，保护职工和用人单位的合法权益", "管理经济技术开发区的各项社会事务", "对有关部门在经济技术开发区内的分支机构和派出机构进行协调、监督", "制定和实施经济技术开发区有关管理规定", "市人民政府及有关部门授予和委托的其他行政管理职权"]⟩
theorem rule_be165f0c0486_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_be165f0c0486_6.items[k]? = some s) (a : eligible e s) :
    review check_be165f0c0486_6 e (k+1) = resolve .power (e.acted s) :=
  applicable check_be165f0c0486_6 e k s h a
example : tests check_be165f0c0486_6 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
