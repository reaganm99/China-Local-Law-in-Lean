import Std

/- 《吴忠市极端天气应对条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市极端天气应对条例»

/- 原文
第十一条　极端天气趋势预报或者预警信号发布后，市、县级人民政府应当根据极端天气的强度、影响范围和可能造成的危害程度，启动相应应急预案，按照不同情形采取以下一项或者多项应对措施：
（一）组织灾情监测、信息收集和会商研判，及时发布避险意见和风险提示；
（二）命令有关部门、单位和应急救援队伍进入应急待命状态，动员社会力量做好参加抢险救灾的准备；
（三）动态调配应急储备物资，增设应急避难场所，保障食品、饮用水、药品、燃料等基本生活必需品的供应；
（四）组织营救和救治受灾人员，转移、疏散、撤离并妥善安置受到威胁的人员；
（五）督导检查有关部门、单位极端天气应对工作落实情况；
（六）其他必要防范性、保护性措施。
-/

/- 市、县级人民政府启动预案。趋势预报或预警信号发布触发启动相应预案。 -/
def planRequired (forecast warning : Bool) : Bool := forecast || warning
theorem planRequired_holds : planRequired true false := by decide
example : planRequired true false := by decide
example : ¬ (planRequired false false) := by decide

/- 原文
第十二条　极端天气预警信号生效期间，有关部门应当根据职责做好以下应对工作：
（一）水务、自然资源等部门加强洪水和地质灾害监测预警，对河道、水库、堤防、闸坝等重点防洪设施进行巡查，及时组织疏浚河道，加固病险水库、堤坝，防范山洪及可能诱发的山体滑坡、崩塌和泥石流风险。
（二）住房和城乡建设、城市管理等部门及时对海绵城市设施运行情况和易积水区域、路段进行巡查，开展排涝防汛泄洪、积雪（冰）清除作业，对所管辖道路、桥梁、路灯、窨井等市政公共设施开展安全隐患排查、抢修和加固；督促建（构）筑物、户外广告牌、塔吊、树木等的责任人加强防风安全管理；督促有关建设、施工、管理单位对地下空间、基坑、挡土墙等进行安全隐患排查和应急处置。
（三）公安、交通运输等部门保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，对交通信号灯（杆）、指示牌等进行排查维护，对积水、积雪（冰）路面实施巡查和交通引导，根据天气和路面状况，及时采取交通疏导、限制车辆通行速度、封闭高风险路段等交通管制措施，并向社会发布管制信息。
（四）农业农村、林业和草原等部门引导极端天气影响区域的农业生产经营者采取有效措施，加固生产经营设施，对农作物、林果、畜禽等进行保护或者抢收、转移。调查核实农业灾害损失信息，提供农业救灾复产的技术指导。
（五）教育部门组织对学校开展安全隐患排查，指导学校、幼儿园、托育机构暂停室外活动，转移受到极端天气威胁的学生和教职员工。
（六）卫生健康部门组织开展受灾区域卫生防疫和医疗救护工作，提供受灾区域疫情与防治信息，防止、控制疾病发生和疫情蔓延。
（七）文化旅游体育广电、商务和投资促进等部门根据气象信息及时调整大型户外群众性活动的时间、方案或者采取相应的应急处置措施，必要时取消活动，及时疏散、转移参与群众。
（八）其他相关部门、组织依法依职责做好各自范围内应对工作。
-/

/- 预警期间教育部门的学校排查职责。预警生效并由教育部门履责时，应组织学校隐患排查。 -/
def schoolInspectionRequired (warningActive educationDepartment : Bool) : Bool := warningActive && educationDepartment
theorem schoolInspectionRequired_holds : schoolInspectionRequired true true := by decide
example : schoolInspectionRequired true true := by decide
example : ¬ (schoolInspectionRequired false true) := by decide

/- 原文
第十五条　极端天气结束后，灾害发生地县级以上人民政府根据极端天气应对情况，采取以下措施提升极端天气应对能力：
（一）评估极端天气影响，修订基础设施标准，优化防御措施，提升重点区域、敏感行业基础设施设防水平和承灾能力；
（二）加强人工智能、大数据、量子计算等新技术在极端天气应对工作中的深度融合应用，建设数字化、智能化气象服务系统，融入政府信息共享平台和各类城市运行管理指挥系统；
（三）发展基于场景和影响的气象服务技术，促进气象信息在防灾减灾、产业发展、生态保护等全领域的高效应用；
（四）完善气象灾害应急预案和应急物资储备保障、安全隐患排查治理等制度，加强应急救援队伍建设和应急演练，提升应急处置装备水平；
（五）其他应当采取的措施。
-/

/- 灾害发生地的灾后评估。极端天气结束后，灾害发生地县级以上人民政府评估天气影响。 -/
def assessmentRequired (weatherEnded localCountyOrAbove : Bool) : Bool := weatherEnded && localCountyOrAbove
theorem assessmentRequired_holds : assessmentRequired true true := by decide
example : assessmentRequired true true := by decide
example : ¬ (assessmentRequired false true) := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市极端天气应对条例»
