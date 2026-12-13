import Std

/- 《铜川市河道管理条例》
铜川市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2024-10-08
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市河道管理条例»

/- 原文
第一条　为了加强河道管理，确保河道行洪畅通和工程安全完整，保护和改善河道生态环境，发挥河道的综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《陕西省河道管理条例》等有关法律、法规，结合本市实际情况，制定本条例。
-/

/- 立法目的。以序号编码河道管理、行洪畅通、工程安全完整、生态保护改善及综合效益五类目的。 -/
def isRiverManagementPurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3 || purpose == 4

theorem riverEcologyIsPurpose : isRiverManagementPurpose 3 = true := by decide

example : isRiverManagementPurpose 3 = true := by decide
example : isRiverManagementPurpose 5 = false := by decide

/- 原文
第三条　本条例所称河道管理范围是：有堤防的河道为两岸堤防之间的水域、滩地（包括可耕地）、行洪区，两岸堤防及护堤地；无堤防的河道，根据历史最高洪水位或者设计洪水位确定。
河道的具体管理范围，由市、县（区）人民政府划定并公告，由同级水行政主管部门设立明示界桩。
-/

/- 具体管理范围公告和界桩。政府划定并公告具体范围，同级水行政主管部门设立明示界桩。 -/
def boundaryProcedureComplete (delineated announced markedBySameLevelAuthority : Bool) : Bool :=
  delineated && announced && markedBySameLevelAuthority

theorem boundaryProcedureSatisfied : boundaryProcedureComplete true true true = true := by decide

example : boundaryProcedureComplete true true true = true := by decide
example : boundaryProcedureComplete true false true = false := by decide

/- 原文
第八条　河道防汛和清障工作实行市、县（区）、乡（镇）人民政府行政首长负责制。
-/

/- 行政首长负责制。市、县（区）、乡（镇）三级对河道防汛和清障分别实行行政首长负责制。层级编码依上述次序自零起。 -/
def chiefResponsibilityApplies (level : Nat) (floodControl obstructionRemoval : Bool) : Bool :=
  (level == 0 || level == 1 || level == 2) && (floodControl || obstructionRemoval)

theorem townshipObstructionRemovalCovered : chiefResponsibilityApplies 2 false true = true := by decide

example : chiefResponsibilityApplies 2 false true = true := by decide
example : chiefResponsibilityApplies 3 true true = false := by decide

/- 原文
第十六条　在河道管理范围内禁止下列行为和活动：
（一）修建围堤、阻水渠道、阻水道路等妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（二）种植阻水林木、高秆作物（堤防防护林除外）；
（三）弃置垃圾、矿渣、石渣、煤灰、泥土等；
（四）设置拦河渔具、围垦河流；
（五）堆放、倾倒、掩埋、排放污染水体的物体；
（六）在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
（七）法律、法规禁止的其他行为和活动。
在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
-/

/- 第一款第三项弃置垃圾。河道管理范围内禁止弃置垃圾。 -/
def prohibitsGarbageDiscard (withinManagementArea discardsGarbage : Bool) : Bool :=
  withinManagementArea && discardsGarbage

theorem garbageDiscardWithinAreaProhibited : prohibitsGarbageDiscard true true = true := by decide

example : prohibitsGarbageDiscard true true = true := by decide
example : prohibitsGarbageDiscard false true = false := by decide

/- 原文
第十七条　禁止损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施。
不得擅自侵占或者拆毁旧堤、旧坝、老岸等工程。
禁止履带式机动车和其他超重、超限等影响堤防安全的机动车在堤顶行驶。
在防汛抢险期间，无关人员和车辆不得上堤。
因降雨雪等造成堤顶泥泞期间，禁止车辆通行，但执行紧急任务的防汛抢险、军事、公安、救护车辆除外。
-/

/- 第四款抢险期间人员上堤。防汛抢险期间，无关人员不得上堤。 -/
def prohibitsUnrelatedAccess (duringFloodResponse unrelated entersEmbankment : Bool) : Bool :=
  duringFloodResponse && unrelated && entersEmbankment

theorem unrelatedAccessDuringResponseProhibited : prohibitsUnrelatedAccess true true true = true := by decide

example : prohibitsUnrelatedAccess true true true = true := by decide
example : prohibitsUnrelatedAccess false true true = false := by decide

/- 原文
第二十条　在河道管理范围内进行下列活动，应当报经行政审批部门批准：
（一）爆破、钻探、挖筑鱼塘；
（二）采砂、取土、淘金、弃置砂石或者淤泥；
（三）在河道滩地存放物料、修建厂房或者其他建筑设施；
（四）在河道滩地开采地下资源及进行考古发掘；
（五）其他影响河道和堤防安全的活动。
-/

/- 第三项滩地存放物料。河道管理范围内在河道滩地存放物料须报行政审批部门批准。 -/
def materialStorageRequiresApproval (withinManagementArea onRiverBeach storesMaterial : Bool) : Bool :=
  withinManagementArea && onRiverBeach && storesMaterial

theorem riverBeachStorageNeedsApproval : materialStorageRequiresApproval true true true = true := by decide

example : materialStorageRequiresApproval true true true = true := by decide
example : materialStorageRequiresApproval true false true = false := by decide

/- 原文
第二十二条　根据堤防的重要程度、堤基土质条件等，水行政主管部门报经县级以上人民政府批准，可以在河道管理范围的相连地域，沿背河侧护堤地的边界向外划定堤防安全保护区。在堤防安全保护区内禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
-/

/- 保护区划定权限。水行政主管部门经县级以上人民政府批准后，可以在河道管理范围相连地域划定保护区。模型仅核对主体、批准层级与区域相连条件。 -/
def meetsDesignationConditions (waterAuthority approvedByCountyOrHigher adjacentToManagementArea : Bool) : Bool :=
  waterAuthority && approvedByCountyOrHigher && adjacentToManagementArea

theorem approvedAdjacentDesignationMeetsConditions : meetsDesignationConditions true true true = true := by decide

example : meetsDesignationConditions true true true = true := by decide
example : meetsDesignationConditions true false true = false := by decide

/- 原文
第二十九条　市、县（区）人民政府应当坚持保护优先、柔性治水，恢复和改善河道生态：
（一）建立水生态保护补偿机制，制定水量调度方案，保障河流生态流量；
（二）合理使用再生水、雨洪水向河流补水，增加水体流动性；
（三）科学开展增殖放流，提高河流水生物多样性和水体自身净化调节能力。
-/

/- 第一项生态保护补偿与水量调度。市、县（区）人民政府应建立水生态保护补偿机制、制定水量调度方案并保障河流生态流量。 -/
def fulfillsEcologicalFlowMeasures (compensation dispatchPlan ecologicalFlow : Bool) : Bool :=
  compensation && dispatchPlan && ecologicalFlow

theorem completeMeasuresFulfillItem : fulfillsEcologicalFlowMeasures true true true = true := by decide

example : fulfillsEcologicalFlowMeasures true true true = true := by decide
example : fulfillsEcologicalFlowMeasures true true false = false := by decide

/- 原文
第三十二条　违反本条例第十六条第一款第二项、第三项、第四项规定，在河道管理范围内种植阻水林木或者高秆作物的，弃置垃圾、矿渣、石渣、煤灰、泥土等，围垦河流的，由水行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、没收非法所得、五万元以下罚款。
-/

/- 罚款数额上限。对本条适用的违法行为，可以并处五万元以下罚款。金额以元计。 -/
def fineWithinCeiling (yuan : Nat) : Bool :=
  yuan <= 50000

theorem maximumFineWithinCeiling : fineWithinCeiling 50000 = true := by decide

example : fineWithinCeiling 50000 = true := by decide
example : fineWithinCeiling 50001 = false := by decide

/- 原文
第四十条　本条例规定的由有关行政管理部门处理的行政违法行为，根据相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
-/

/- 相对集中行政处罚权。按规定已确定集中处理的行政违法行为由综合行政执法部门处理。 -/
def usesCentralizedEnforcement (administrativeViolation assignedUnderConcentrationRules : Bool) : Bool :=
  administrativeViolation && assignedUnderConcentrationRules

theorem assignedViolationHandledCentrally : usesCentralizedEnforcement true true = true := by decide

example : usesCentralizedEnforcement true true = true := by decide
example : usesCentralizedEnforcement true false = false := by decide

/- 原文
第四十一条　本条例规定的由有关行政管理部门办理的行政事项，根据相对集中行政权规定已经确定集中由行政审批服务机构统一办理的，从其规定。
-/

/- 相对集中行政权。按规定已确定由行政审批服务机构统一办理的行政事项，从其规定。 -/
def usesCentralizedApprovalService (administrativeMatter assignedUnderConcentrationRules : Bool) : Bool :=
  administrativeMatter && assignedUnderConcentrationRules

theorem assignedMatterHandledCentrally : usesCentralizedApprovalService true true = true := by decide

example : usesCentralizedApprovalService true true = true := by decide
example : usesCentralizedApprovalService true false = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市河道管理条例»
