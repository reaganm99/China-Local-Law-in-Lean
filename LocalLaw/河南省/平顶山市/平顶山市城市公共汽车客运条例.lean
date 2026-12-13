import Std

/- 《平顶山市城市公共汽车客运条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2020-11-20，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市城市公共汽车客运条例»

/- 原文
第五条　城市公共汽车客运属于社会公益性事业。市、县（市）、石龙区人民政府应当将城市公共汽车客运发展纳入国民经济和社会发展中长期规划及年度计划，将公共交通事业发展经费纳入财政保障体系，列入年度财政预算，在城市规划、财政扶持、用地供给、设施建设、路权分配、安全防范等方面优先保障城市公共汽车客运发展。
-/

/- 发展计划和年度预算。指定地方政府将公交发展纳入中长期规划和年度计划，经费列入年度财政预算 -/
def busBudgetPlanningRule (longTermPlan annualPlan annualBudget : Bool) := longTermPlan && annualPlan && annualBudget
theorem busBudgetPlanning (budget : Bool) : busBudgetPlanningRule true true budget = budget := by simp [busBudgetPlanningRule]
example : busBudgetPlanningRule true true true = true := by decide
example : busBudgetPlanningRule true true false = false := by decide

/- 原文
第二十五条　城市公共汽车客运经营者应当遵守下列规定:
（一）执行相关行业标准、规范；
（二）执行核定的票价标准，对特殊人群减免票价；
（三）定期对从业人员进行职业素质培训；
（四）加强对从业人员运营服务管理；
（五）及时向相关部门提供所需的信息和数据；
（六）执行政府指令的抢险、救灾、防疫、处理突发事件等应急任务；
（七）依法应当遵守的其他规定。
-/

/- 第二项。经营者执行核定票价标准并对特殊人群执行减免 -/
def operatorFareRule (approvedFareApplied requiredDiscountApplied : Bool) := approvedFareApplied && requiredDiscountApplied
theorem operatorFare (approvedFareApplied : Bool) : operatorFareRule approvedFareApplied false = false := by simp [operatorFareRule]
example : operatorFareRule true true = true := by decide
example : operatorFareRule false true = false := by decide

/- 原文
第二十八条　城市公共汽车客运驾驶员从事运营服务时,应当遵守下列规定:
（一）佩戴服务标志，遵守服务规范，衣着整洁，语言文明，礼貌待客;
（二）遵守道路交通安全法律、法规和安全操作规程;
（三）不得接打、浏览手机等电子设备；
（四）按照核准的收费标准收费，向乘客提供有效车票凭证；
（五）执行现役军人、消防救援人员、残疾人、老年人等有关优惠乘车的规定，不得拒绝或者歧视持规定证件免费乘车的乘客；
（六）及时准确播报线路、走向和停靠站名称，提示安全注意事项，为老、幼、残、孕乘客提供必要的帮助；
（七）在规定的线路上运营，依次进出站点，不得到站不停、无故拒载、追抢客源、滞站揽客，不得在站点外上下乘客、中途甩客、中途调头；
（八）适时开启车辆通风换气设备，装有空调的车辆按规定开启冷暖空调设备；
（九）发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离；
（十）维持车内秩序，发现车内有盗窃、诈骗、侵犯乘客人身安全等违法犯罪行为，及时报警并协助公安机关调查处理；
（十一）依法应当遵守的其他规定。
-/

/- 第四项。驾驶员按核准标准收费并向乘客提供有效车票凭证 -/
def driverFareRule (approvedCharge validTicketProvided : Bool) := approvedCharge && validTicketProvided
theorem driverFare (approvedCharge : Bool) : driverFareRule approvedCharge false = false := by simp [driverFareRule]
example : driverFareRule true true = true := by decide
example : driverFareRule false true = false := by decide

/- 原文
第三十条　乘客应当遵守下列规定:
（一）遵守乘车秩序，在规定的停靠站点依次上下车；
（二）按照规定票价支付车费或者出示有效乘车凭证，不得使用过期、伪造或者他人专用的乘车凭证；
（三）不得损坏、盗窃公交车内设备；
（四）不得携带猫、狗等动物乘车，有识别标识的服务犬除外；
（五）不得在车厢内吸烟或者向车内外随意吐痰、乱扔垃圾；
（六）不得躺卧、占座或者将身体部位伸出车窗外；
（七）醉酒者、无人监护的精神病患者以及无成年人带领的学龄前儿童不得乘车；
（八）遵守疫情防控措施；
（九）依法应当遵守的其他规定。
乘客违反前款规定的，驾驶员应当及时制止或者劝阻；经制止或者劝阻拒不改正的，驾驶员可以拒绝为其提供运营服务。
-/

/- 第二款拒绝服务条件。驾驶员可对违规且经制止或劝阻仍不改正的乘客拒绝运营服务 -/
def refuseAfterInterventionRule (violation intervention remainsUncorrected : Bool) := violation && intervention && remainsUncorrected
theorem refuseAfterIntervention (remainsUncorrected : Bool) : refuseAfterInterventionRule true false remainsUncorrected = false := by simp [refuseAfterInterventionRule]
example : refuseAfterInterventionRule true true true = true := by decide
example : refuseAfterInterventionRule true true false = false := by decide

/- 原文
第三十五条　城市公共汽车客运经营者是城市公共汽车客运安全的责任主体，应当建立健全运营安全管理制度，定期对城市公共汽车客运设施进行维护或者及时抢修，检查各项安全防范措施落实情况，加大资金投入，设立安全管理机构，配备安全管理人员。
城市公共汽车客运经营者应当制定城市公共汽车客运安全操作规程，对从业人员加强安全管理，定期进行安全教育培训、考核。
-/

/- 第一款的管理机构及人员。经营者须设立安全管理机构并配备安全管理人员 -/
def operatorSafetyStaffRule (managementBodyEstablished personnelAssigned : Bool) := managementBodyEstablished && personnelAssigned
theorem operatorSafetyStaff (managementBodyEstablished : Bool) : operatorSafetyStaffRule managementBodyEstablished false = false := by simp [operatorSafetyStaffRule]
example : operatorSafetyStaffRule true true = true := by decide
example : operatorSafetyStaffRule false true = false := by decide

/- 原文
第三十八条　城市公共汽车客运经营者应当在城市公共汽车客运主要站点的醒目位置公布禁止携带的违禁物品目录。有条件的，应当在城市公共汽车上张贴禁止携带违禁物品乘车的提示。
城市公共汽车客运经营者应当依法加强安全检查，乘客应当自觉接受、配合。乘客拒绝接受安全检查的，驾驶员可以拒绝为其提供运营服务。
-/

/- 第一款第二句的车辆张贴提示。有条件时经营者须在公交车上张贴禁止携带违禁物品乘车的提示 -/
def postBusNoticeRule (conditionsAllowPosting noticePosted : Bool) := !conditionsAllowPosting || noticePosted
theorem postBusNotice (noticePosted : Bool) : postBusNoticeRule true noticePosted = noticePosted := by simp [postBusNoticeRule]
example : postBusNoticeRule true false = false := by decide
example : postBusNoticeRule false false = true := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市城市公共汽车客运条例»
