import Std

/- 《淄博市人民防空工程建设管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2004-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市人民防空工程建设管理条例»

/- 原文
第一条　为了加强人民防空工程（以下简称人防工程）的建设和管理，保护人民生命和财产安全，根据《中华人民共和国人民防空法》和《山东省实施＜中华人民共和国人民防空法＞办法》，结合本市实际，制定本条例。
-/

/- 立法目的。以加强建设管理及保护生命财产为目的。 -/
def civilPurpose (management life property : Bool) : Bool := management && life && property

theorem civilPurpose_rule (management life property : Bool) :
    civilPurpose management life property = (management && life && property) := rfl

example : civilPurpose true true true = true := by decide
example : civilPurpose true true false = false := by decide

/- 原文
第二条　本条例所称人防工程是指为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。
-/

/- 法规划分的工程类别。范围包括单独修建的地下防护建筑及结合地面建筑修建的防空地下室。 -/
def classifiedCivilWorks (independentProtectiveBuilding integratedCivilBasement : Bool) : Bool := independentProtectiveBuilding || integratedCivilBasement

theorem classifiedCivilWorks_rule (independentProtectiveBuilding integratedCivilBasement : Bool) :
    classifiedCivilWorks independentProtectiveBuilding integratedCivilBasement = (independentProtectiveBuilding || integratedCivilBasement) := rfl

example : classifiedCivilWorks false true = true := by decide
example : classifiedCivilWorks false false = false := by decide

/- 原文
第六条　市、区县人民政府和同级军事机关领导本行政区域内的人民防空工作。
市人民防空主管部门统一负责本市行政区域内人防工程的建设和管理工作；区县人民防空主管部门负责本行政区域内人防工程的建设和管理工作。
计划、规划、建设、国土资源、财政、公安消防等部门，应当按照各自职责，做好人防工程建设管理的相关工作。
-/

/- 行政职责。市级主管部门统一负责，区县主管部门负责本行政区域。 -/
def districtRemit (districtOffice withinDistrict : Bool) : Bool := districtOffice && withinDistrict

theorem districtRemit_rule (districtOffice withinDistrict : Bool) :
    districtRemit districtOffice withinDistrict = (districtOffice && withinDistrict) := rfl

example : districtRemit true true = true := by decide
example : districtRemit true false = false := by decide

/- 原文
第八条　一切组织和个人都有得到人民防空保护的权利；都必须依法履行人民防空的义务。
-/

/- 主体范围。组织或个人均属于权利义务主体。 -/
def civilSubject (organization individual : Bool) : Bool := organization || individual

theorem civilSubject_rule (organization individual : Bool) :
    civilSubject organization individual = (organization || individual) := rfl

example : civilSubject false true = true := by decide
example : civilSubject false false = false := by decide

/- 原文
第十一条　对在人防工程建设和管理工作中做出显著成绩的单位和个人，市、区县人民政府和同级军事机关给予表彰和奖励。
-/

/- 表彰条件。单位或个人在建设管理中做出显著成绩的，属于表彰奖励对象。 -/
def commendation (organization individual distinguished : Bool) : Bool := (organization || individual) && distinguished

theorem commendation_rule (organization individual distinguished : Bool) :
    commendation organization individual distinguished = ((organization || individual) && distinguished) := rfl

example : commendation true false true = true := by decide
example : commendation true false false = false := by decide

/- 原文
第十五条　市、区县人民防空主管部门应当依据人防工程建设规划，编制本级人防工程建设中长期计划，经本级人民政府发展计划主管部门审核，报上一级人民防空主管部门批准后实施。
-/

/- 计划审批程序。依规划编制的中长期计划经本级发展计划主管部门审核，并由上一级主管部门批准后实施。 -/
def planImplementation (basedOnPlan reviewed approved : Bool) : Bool := basedOnPlan && reviewed && approved

theorem planImplementation_rule (basedOnPlan reviewed approved : Bool) :
    planImplementation basedOnPlan reviewed approved = (basedOnPlan && reviewed && approved) := rfl

example : planImplementation true true true = true := by decide
example : planImplementation true true false = false := by decide

/- 原文
第十七条　城市供电、供水、供气、供热、通信、交通等公用基础设施及其重要物资储备工程、重要经济目标的规划和建设，应当注重开发利用地下空间，采取可靠的防护技术措施，增强防空抗毁能力。
城市地下交通干线、地下过街道、地下停车场及其他地下工程的建设应当兼顾人民防空需要。
-/

/- 规划统筹义务。城市地下交通、地下过街道、地下停车场及其他地下工程的建设应兼顾法定人民防空需要。 -/
def undergroundPlanningDuty (urbanUndergroundProject considersStatutoryNeeds : Bool) : Bool := urbanUndergroundProject && considersStatutoryNeeds

theorem undergroundPlanningDuty_rule (urbanUndergroundProject considersStatutoryNeeds : Bool) :
    undergroundPlanningDuty urbanUndergroundProject considersStatutoryNeeds = (urbanUndergroundProject && considersStatutoryNeeds) := rfl

example : undergroundPlanningDuty true true = true := by decide
example : undergroundPlanningDuty true false = false := by decide

/- 原文
第十八条　人防工程建设分工和经费来源按下列规定执行：
（一）人民防空指挥工程，由人民防空主管部门组织修建，建设经费由本级人民政府预算安排；
（二）公用的人员掩蔽工程和疏散干道工程，由人民防空主管部门组织修建，建设经费由各级人民政府预算安排、国家预算补助和人民防空主管部门筹措解决；
（三）医疗救护、物资储备、重要经济目标和防空专业队防护等专用工程，由有关部门负责组织修建，建设经费列入基本建设投资计划；
（四）单位的人员、物资掩蔽工程，由单位负责组织修建，建设经费由单位自筹；
（五）防空地下室工程，由有关单位或者个人负责组织修建，建设经费由单位或者个人筹措。
-/

/- 单位工程经费来源。单位的人员及物资掩蔽工程由单位组织建设且经费自筹。 -/
def unitFunding (unitOrganizes selfFinanced : Bool) : Bool := unitOrganizes && selfFinanced

theorem unitFunding_rule (unitOrganizes selfFinanced : Bool) :
    unitFunding unitOrganizes selfFinanced = (unitOrganizes && selfFinanced) := rfl

example : unitFunding true true = true := by decide
example : unitFunding true false = false := by decide

/- 原文
第十九条　城市规划区内的新建民用建筑，建设单位应当按照国家规定同步建设符合防护标准的防空地下室。
-/

/- 建设单位义务触发条件。城市规划区内新建民用建筑的建设单位负有同步建设义务。 -/
def concurrentConstructionDuty (inUrbanPlanningArea newConstruction civilBuilding : Bool) : Bool := inUrbanPlanningArea && newConstruction && civilBuilding

theorem concurrentConstructionDuty_rule (inUrbanPlanningArea newConstruction civilBuilding : Bool) :
    concurrentConstructionDuty inUrbanPlanningArea newConstruction civilBuilding = (inUrbanPlanningArea && newConstruction && civilBuilding) := rfl

example : concurrentConstructionDuty true true true = true := by decide
example : concurrentConstructionDuty true false true = false := by decide

/- 原文
第二十一条　应当修建防空地下室的新建民用建筑，因地质、地形等原因不宜修建的，应当报人民防空主管部门批准，并按照规定缴纳易地建设费，由人民防空主管部门组织易地修建。
-/

/- 易地建设审批和缴费。因地质、地形等不宜修建时，办理易地建设需经主管部门批准并依规定缴费。 -/
def relocationProcedure (unsuitable approved feePaid : Bool) : Bool := unsuitable && approved && feePaid

theorem relocationProcedure_rule (unsuitable approved feePaid : Bool) :
    relocationProcedure unsuitable approved feePaid = (unsuitable && approved && feePaid) := rfl

example : relocationProcedure true true true = true := by decide
example : relocationProcedure true false true = false := by decide

/- 原文
第二十三条　除国家和省规定的减免项目外，任何部门和个人不得批准减少应建防空地下室建筑面积和减免易地建设费，或者降低防空地下室防护标准。
-/

/- 减免审批边界。无国家或省规定的减免项目时，不得批准减免易地建设费。 -/
def feeReliefException (nationalProject provincialProject : Bool) : Bool := nationalProject || provincialProject

theorem feeReliefException_rule (nationalProject provincialProject : Bool) :
    feeReliefException nationalProject provincialProject = (nationalProject || provincialProject) := rfl

example : feeReliefException false true = true := by decide
example : feeReliefException false false = false := by decide

/- 原文
第二十五条　防空地下室竣工后，由人民防空主管部门按照《人防工程施工及验收规范》和《人民防空工程质量检验评定标准》的规定，实行备案审查，审查不合格的，不得投入使用。
-/

/- 竣工备案审查。竣工后备案审查未合格不得投入使用。 -/
def passedFilingReview (filed passed : Bool) : Bool := filed && passed

theorem passedFilingReview_rule (filed passed : Bool) :
    passedFilingReview filed passed = (filed && passed) := rfl

example : passedFilingReview true true = true := by decide
example : passedFilingReview true false = false := by decide

/- 原文
第二十九条　任何单位和个人不得实施下列行为：
（一）侵占人防工程；
（二）向人防工程内排放废水、废气和倾倒废弃物；
（三）在人防工程出入口设置障碍、堆放物品，妨碍人防工程维护、管理和使用；
（四）在单独修建的人防工程口部预留建筑物倒塌半径防护范围内新建、改建、扩建其他建筑物；
（五）未经批准，在单独修建的人防工程五十米范围内采石、取土、爆破、挖洞；
（六）改变人防工程主体结构、拆除人防工程设备设施或者其他危害人防工程安全和使用效能的行为；
（七）故意损坏人防设施或者在人防工程内生产或者储存易燃、易爆、剧毒、放射性和腐蚀性等危险品。
-/

/- 环保禁止条款。排放废水、废气或倾倒废弃物均属禁止行为。 -/
def prohibitedDischarge (wastewater exhaust dumping : Bool) : Bool := wastewater || exhaust || dumping

theorem prohibitedDischarge_rule (wastewater exhaust dumping : Bool) :
    prohibitedDischarge wastewater exhaust dumping = (wastewater || exhaust || dumping) := rfl

example : prohibitedDischarge false true false = true := by decide
example : prohibitedDischarge false false false = false := by decide

/- 原文
第三十一条　人防工程确需拆除的，应当经市人民防空主管部门审核，报原批准机关批准，并由拆除单位按照相同防护等级和建筑面积重建或者按照重置价格补偿。
-/

/- 拆除审批、重建或补偿。确需拆除需经市主管部门审核及原批准机关批准，并按规定重建或补偿。 -/
def removalProcedure (necessary reviewed approved rebuilt compensated : Bool) : Bool := necessary && reviewed && approved && (rebuilt || compensated)

theorem removalProcedure_rule (necessary reviewed approved rebuilt compensated : Bool) :
    removalProcedure necessary reviewed approved rebuilt compensated = (necessary && reviewed && approved && (rebuilt || compensated)) := rfl

example : removalProcedure true true true false true = true := by decide
example : removalProcedure true true false true true = false := by decide

/- 原文
第三十六条　国家机关及其工作人员在人防工程的建设和管理工作中，有下列行为之一的，依法给予行政处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）收取防空地下室易地建设费后，未按规定建设人防工程的；
（二）索取、收受贿赂的；
（三）截留、克扣、挪用、贪污人防工程建设资金的；
（四）玩忽职守、滥用职权、徇私舞弊、弄虚作假的。
-/

/- 赔偿责任。列举违法行为造成损失时，依法承担赔偿责任。 -/
def civilCompensation (listedMisconduct loss : Bool) : Bool := listedMisconduct && loss

theorem civilCompensation_rule (listedMisconduct loss : Bool) :
    civilCompensation listedMisconduct loss = (listedMisconduct && loss) := rfl

example : civilCompensation true true = true := by decide
example : civilCompensation true false = false := by decide

/- 原文
第三十八条　本条例所称民用建筑，是指除工业生产厂房及配套设施以外的所有非生产性建筑。
-/

/- 民用建筑定义。民用建筑属于非生产性建筑，排除工业生产厂房及配套设施。 -/
def civilBuilding (nonproductive industrialPlant ancillary : Bool) : Bool := nonproductive && !(industrialPlant || ancillary)

theorem civilBuilding_rule (nonproductive industrialPlant ancillary : Bool) :
    civilBuilding nonproductive industrialPlant ancillary = (nonproductive && !(industrialPlant || ancillary)) := rfl

example : civilBuilding true false false = true := by decide
example : civilBuilding true false true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市人民防空工程建设管理条例»
