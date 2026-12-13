import Std

/- 《嘉峪关市物业服务管理条例》
嘉峪关市人民代表大会常务委员会 · 索引公布日 2024-06-19，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市物业服务管理条例»

/- 原文
第三条　物业服务管理纳入社区治理体系，坚持党委领导、政府主导、居民自治、多方参与、协商共建、科技支撑的工作格局。建立健全社区、村党组织领导下居民委员会、村民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的党建引领下的治理架构。
-/

/- 社区治理。物业服务管理纳入社区治理体系，并建立由社区、村党组织领导的共同参与治理架构。 -/
def propertyGovernanceCompliant (communityGovernanceInclusion partyLedJointGovernance : Bool) : Bool := communityGovernanceInclusion && partyLedJointGovernance
theorem propertyGovernanceCompliantBoundary (v : Bool) : propertyGovernanceCompliant v true = v := by cases v <;> rfl
example : propertyGovernanceCompliant true true = true := by decide
example : propertyGovernanceCompliant false true = false := by decide

/- 原文
第六条　市人民政府相关主管部门，按照各自职责负责物业服务管理活动相关监督管理工作：
（一）发展和改革部门负责完善物业服务收费价格政策，会同相关部门制定普通住宅小区（含保障性住房）物业服务收费标准；
（二）市场监督管理部门负责指导查处物业服务价格收费违法违规行为和特种设备安全监督管理工作；
（三）公安机关负责监督检查治安管理等相关工作；
（四）应急管理部门负责监督管理消防工作；消防救援机构负责指导和督促落实消防安全责任，依法开展消防监督检查；
（五）城管执法部门负责查处违法搭建建筑物、构筑物和侵占、毁坏公共绿地、树木和绿化设施的行为；
（六）环境卫生管理部门负责处置生活垃圾，查处违反环境卫生管理规定的行为；
（七）其他主管部门按照各自职责，依法进行监督管理。
-/

/- 发展和改革部门职责。发展和改革部门完善收费价格政策并会同相关部门制定普通住宅小区收费标准。 -/
def pricingDutiesMet (pricingPolicyImproved standardsJointlySet : Bool) : Bool := pricingPolicyImproved && standardsJointlySet
theorem pricingDutiesMetBoundary (v : Bool) : pricingDutiesMet v true = v := by cases v <;> rfl
example : pricingDutiesMet true true = true := by decide
example : pricingDutiesMet false true = false := by decide

/- 原文
第十条　有以下情形之一的，可以将其确定为一个物业服务管理区域，并由一个物业服务人实施物业服务管理：
（一）属于独立封闭式小区的；
（二）处于同一街区或者位置相邻的；
（三）配套设施设备可以共享的；
（四）商贸、办公、医院、学校、工厂、仓储等非住宅物业及单幢商住楼宇具有独立共用设施设备，并能够封闭管理的；
（五）其他可以整合成一个物业服务管理区域的。
根据前款第二项、第三项和第五项确定的物业服务管理区域，建筑物规模一般不小于三万平方米。
-/

/- 建筑规模一般标准。对第二、三、五项确定的管理区域，一般不小于三万平方米。 -/
def ordinaryAreaThreshold (n : Nat) := decide (30000 ≤ n)
theorem ordinaryAreaThresholdBoundary : ordinaryAreaThreshold 30000 = true := by decide
example : ordinaryAreaThreshold 32000 = true := by decide
example : ordinaryAreaThreshold 29999 = false := by decide

/- 原文
第二十七条　业主委员会委员候选人通过下列方式产生：
（一）社区、镇党组织推荐；
（二）居民委员会、村民委员会推荐；
（三）业主自荐或者联名推荐。
筹备组根据业主委员会委员候选人产生办法从推荐的人员中确定业主委员会委员候选人名单。
-/

/- 候选名单。筹备组按候选人产生办法，从推荐人员中确定候选名单。 -/
def nomineeSelectionCompliant (fromRecommendedPeople followsSelectionProcedure : Bool) : Bool := fromRecommendedPeople && followsSelectionProcedure
theorem nomineeSelectionCompliantBoundary (v : Bool) : nomineeSelectionCompliant v true = v := by cases v <;> rfl
example : nomineeSelectionCompliant true true = true := by decide
example : nomineeSelectionCompliant false true = false := by decide

/- 原文
第四十八条　物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：
（一）提供物业服务符合国家和省、市规定的标准、规范；
（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（三）定期听取业主大会、业主委员会、物业管理委员会、业主的意见和建议，接受监督，改进和完善服务；
（四）对改变小区原景观面貌、违法建设、违规出租房屋、违规停放电动车及充电、占用消防通道等行为进行劝阻、制止，劝阻、制止无效的，及时报告有关部门；
（五）制定服务管理区域的消防安全制度，落实消防安全责任，开展防火检查、巡查，消除火灾隐患，保障疏散通道、安全出口、消防车通道畅通，对消防车通道实行标志和标线标识管理，接入消防物联网，确保消防设施、器材以及消防安全标志完好有效，组织消防安全宣传，制定灭火和应急疏散预案并定期组织演练；
（六）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告，配合供能运营单位开展入户排查工作，协调隐患排除工作；
（七）对业主、物业使用人违反临时管理规约、管理规约的行为进行劝阻、制止，并及时报告业主委员会或者物业管理委员会；
（八）不得泄露在物业服务活动中获取的业主信息；
（九）引导业主正确使用生活垃圾分类设施，做好生活垃圾分类管理工作；
（十）配合街道办事处、镇人民政府、行政执法机关和居民委员会、村民委员会做好物业服务管理相关工作；
（十一）协调、落实业主大会、业主委员会、物业管理委员会做出的决定。
-/

/- 服务标准和听取意见。物业服务应符合规定标准规范，物业服务人应定期听取意见和建议。 -/
def standardsAndConsultationMet (meetsServiceStandards regularlyHearsFeedback : Bool) : Bool := meetsServiceStandards && regularlyHearsFeedback
theorem standardsAndConsultationMetBoundary (v : Bool) : standardsAndConsultationMet v true = v := by cases v <;> rfl
example : standardsAndConsultationMet true true = true := by decide
example : standardsAndConsultationMet false true = false := by decide

/- 原文
第四十九条　物业服务人可以将物业服务合同中的专项服务事项委托给专业服务企业，但不得将物业服务合同约定的全部事项一并委托给他人。
-/

/- 专项服务委托。可委托专业企业提供专项服务，不得一并委托全部合同事项。 -/
def serviceDelegationAllowed (specializedToProfessional notAllMattersDelegated : Bool) : Bool := specializedToProfessional && notAllMattersDelegated
theorem serviceDelegationAllowedBoundary (v : Bool) : serviceDelegationAllowed v true = v := by cases v <;> rfl
example : serviceDelegationAllowed true true = true := by decide
example : serviceDelegationAllowed false true = false := by decide

/- 原文
第六十三条　业主、物业使用人应当遵守法律、法规和规章的规定以及临时管理规约、管理规约的约定，按照规划用途合理、安全使用物业，不得实施下列行为：
（一）擅自变动房屋建筑主体和承重结构；
（二）擅自改变物业服务管理区域内按照规划建设的公共建筑和共用设施用途；
（三）擅自占用、挖掘物业服务管理区域内道路、场地，损害业主共同利益；
（四）擅自利用共有部位、共用设施设备进行经营；
（五）违法搭建建筑物、构筑物；
（六）违反国家规定，制造、储存、使用、处置爆炸性、毒害性、放射性、腐蚀性物质或者传染病病原体等危险物质；
（七）电动自行车、电动摩托车、电动平衡车及其蓄电池在室内公共区域、疏散走道、楼梯间、安全出口或者室内停放、充电；
（八）擅自拆改供暖、燃气管道和设施；
（九）从建筑物中抛掷物品；
（十）制造、发出超标噪声；
（十一）侵占绿地、毁坏绿化植物和绿化设施；
（十二）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距，占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（十三）违反规定出租房屋；
（十四）其他违反法律、法规的行为。
发生以上行为的，利害关系人有权投诉、举报；业主委员会或者物业管理委员会、物业服务人应当及时劝阻；劝阻无效的，应当向有关部门报告。
-/

/- 劝阻无效后的报告。对于所列行为，劝阻无效的应报告有关部门。 -/
def reportRequiredAfterDiscouragement (listedViolation discouragementIneffective : Bool) : Bool := listedViolation && discouragementIneffective
theorem reportRequiredAfterDiscouragementBoundary (v : Bool) : reportRequiredAfterDiscouragement v true = v := by cases v <;> rfl
example : reportRequiredAfterDiscouragement true true = true := by decide
example : reportRequiredAfterDiscouragement false true = false := by decide

/- 原文
第六十八条　物业服务人应当对物业服务管理区域内的电梯、消防设施等易于发生安全风险的设施设备和部位加强日常巡查和专业维保；采取必要的安全保障措施，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落。
-/

/- 巡查与维保。物业服务人应加强易发生风险的设施设备和部位的日常巡查和专业维保。 -/
def facilityUpkeepDutiesMet (routineInspection professionalMaintenance : Bool) : Bool := routineInspection && professionalMaintenance
theorem facilityUpkeepDutiesMetBoundary (v : Bool) : facilityUpkeepDutiesMet v true = v := by cases v <;> rfl
example : facilityUpkeepDutiesMet true true = true := by decide
example : facilityUpkeepDutiesMet false true = false := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市物业服务管理条例»
