import Std

/- 《郑州市医疗卫生设施规划建设管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2025-11-04，施行日 2025-11-04
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市医疗卫生设施规划建设管理条例»

/- 原文
第一条　为加强医疗卫生设施的规划和建设管理，均衡配置和有效利用医疗卫生资源，促进医疗卫生事业发展，根据《中华人民共和国城乡规划法》、《医疗机构管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 加强设施规划建设管理与均衡配置资源的立法目的。加强设施规划建设管理与均衡配置资源的立法目的，按条文所列条件判断。 -/
def planningPurposes (planningManagement : Bool) (constructionManagement : Bool) (balancedResources : Bool) : Bool := planningManagement && constructionManagement && balancedResources

theorem planningPurposesApplies : planningPurposes true true true = true := by decide

example : planningPurposes true true true = true := planningPurposesApplies
example : planningPurposes true false true = false := by decide

/- 原文
第二条　本条例所称医疗卫生设施，是指由各级人民政府和社会资本投资建设的，用于诊断、治疗、康复等医疗服务的设施，以及用于疾病预防控制、医疗紧急救援等公共卫生服务的设施。
-/

/- 建设投资主体和设施服务类别的定义。建设投资主体和设施服务类别的定义，按条文所列条件判断。 -/
def facilityDefinition (governmentFunded : Bool) (socialCapital : Bool) (medicalService : Bool) (publicHealthService : Bool) : Bool := (governmentFunded || socialCapital) && (medicalService || publicHealthService)

theorem facilityDefinitionApplies : facilityDefinition false true false true = true := by decide

example : facilityDefinition false true false true = true := facilityDefinitionApplies
example : facilityDefinition false false true true = false := by decide

/- 原文
第三条　本市行政区域内医疗卫生设施的规划和建设管理工作适用本条例。
-/

/- 市域内医疗卫生设施规划和建设管理的适用范围。市域内医疗卫生设施规划和建设管理的适用范围，按条文所列条件判断。 -/
def managementScope (inCity : Bool) (facility : Bool) (planning : Bool) (constructionManagement : Bool) : Bool := inCity && facility && (planning || constructionManagement)

theorem managementScopeApplies : managementScope true true false true = true := by decide

example : managementScope true true false true = true := managementScopeApplies
example : managementScope false true true true = false := by decide

/- 原文
第九条　医疗卫生设施布局专项规划由本级人民政府提请同级人民代表大会常务委员会批准后公布实施。
经批准的医疗卫生设施布局专项规划应当严格执行，非经原批准程序不得变更。
-/

/- 本级政府提请同级人大常委会批准后公布实施。本级政府提请同级人大常委会批准后公布实施，按条文所列条件判断。 -/
def planPublication (governmentSubmitted : Bool) (sameLevelApproval : Bool) : Bool := governmentSubmitted && sameLevelApproval

theorem planPublicationApplies : planPublication true true = true := by decide

example : planPublication true true = true := planPublicationApplies
example : planPublication true false = false := by decide

/- 原文
第十二条　因调整城乡规划或者扩建、搬迁、合并医疗卫生设施等原因，需对原医疗卫生设施用地进行调整的，由市和县（市）、上街区城乡规划主管部门征求同级卫生行政部门意见后提出调整方案，报同级人民政府批准后实施。
-/

/- 设施用地调整方案实施前征求同级卫生部门意见并由同级政府批准。设施用地调整方案实施前征求同级卫生部门意见并由同级政府批准，按条文所列条件判断。 -/
def adjustmentImplementation (consulted : Bool) (proposed : Bool) (approved : Bool) : Bool := consulted && proposed && approved

theorem adjustmentImplementationApplies : adjustmentImplementation true true true = true := by decide

example : adjustmentImplementation true true true = true := adjustmentImplementationApplies
example : adjustmentImplementation false true true = false := by decide

/- 原文
第十四条　社区卫生服务设施应当按照下列标准进行布局：
（一）每五万到十万人口居住区设置一处社区卫生服务中心，建筑面积不小于四千平方米。新区社区卫生服务中心宜独立占地，用地面积不小于三千平方米；旧城区改造可不单独占地；
（二）每五千到一万二千人口居住区设置的社区卫生服务站建筑面积应为三百到四百平方米。每三千到五千人口的独立地段设置一处社区卫生服务站，建筑面积不小于一百五十平方米。
-/

/- 五万至十万人口居住区社区卫生服务中心建筑面积下限。五万至十万人口居住区社区卫生服务中心建筑面积下限，按条文所列条件判断。 -/
def centerAreaRequirement (population : Nat) (buildingArea : Nat) : Bool := decide (50000 ≤ population ∧ population ≤ 100000 ∧ 4000 ≤ buildingArea)

theorem centerAreaRequirementApplies : centerAreaRequirement 50000 4000 = true := by decide

example : centerAreaRequirement 50000 4000 = true := centerAreaRequirementApplies
example : centerAreaRequirement 50000 3999 = false := by decide

/- 原文
第十五条　农村医疗卫生设施应当按照下列标准进行布局：
（一）每个乡、镇由政府设置一所卫生院，建筑面积不少于一千五百平方米；
（二）每个行政村设置一个村卫生室，建筑面积不少于一百二十平方米。
-/

/- 行政村卫生室建筑面积不低于一百二十平方米。行政村卫生室建筑面积不低于一百二十平方米，按条文所列条件判断。 -/
def villageRoomArea (village : Bool) (buildingArea : Nat) : Bool := village && decide (120 ≤ buildingArea)

theorem villageRoomAreaApplies : villageRoomArea true 120 = true := by decide

example : villageRoomArea true 120 = true := villageRoomAreaApplies
example : villageRoomArea true 119 = false := by decide

/- 原文
第十六条　因国家、省、市重点工程和城市基础设施建设等公共利益需要，确需征收医疗卫生设施用地的，征收人应当按照医疗卫生设施布局专项规划就近予以安置或者依法给予补偿。安置后的医疗卫生设施用地和建设标准不得低于原用地面积和建设标准。
-/

/- 安置后用地面积和建设标准不得下降。安置后用地面积和建设标准不得下降，按条文所列条件判断。 -/
def replacementStandards (oldArea : Nat) (newArea : Nat) (standardMaintained : Bool) : Bool := decide (oldArea ≤ newArea) && standardMaintained

theorem replacementStandardsApplies : replacementStandards 100 100 true = true := by decide

example : replacementStandards 100 100 true = true := replacementStandardsApplies
example : replacementStandards 100 99 true = false := by decide

/- 原文
第二十二条　新建、改建、扩建建设工程毗邻已建成医疗卫生设施或者医疗卫生设施规划用地的，应当符合国家规定的消防、安全、环保等要求，不得妨碍医疗卫生设施用房的通风、采光和日照，不得危害医疗卫生设施环境。
-/

/- 毗邻设施的建设工程不得妨碍设施用房日照。毗邻设施的建设工程不得妨碍设施用房日照，按条文所列条件判断。 -/
def daylightRequirement (adjacent : Bool) (construction : Bool) (obstructsDaylight : Bool) : Bool := adjacent && construction && obstructsDaylight

theorem daylightRequirementApplies : daylightRequirement true true true = true := by decide

example : daylightRequirement true true true = true := daylightRequirementApplies
example : daylightRequirement false true true = false := by decide

/- 原文
第二十三条　医疗卫生设施卫生防护距离内不得规划、建设下列场所：
（一）易燃易爆、剧毒、腐蚀性等危险品生产、储存、使用、经营场所；
（二）畜禽饲养、屠宰场所；
（三）废弃物收集、储存、处理场所；
（四）高污染、高噪音和电磁辐射场所；
（五）其他可能危害医疗卫生设施安全、环境的场所。
医疗卫生设施卫生防护距离的具体标准，按照有关规定执行。
-/

/- 医疗卫生设施卫生防护距离内禁规划建设废弃物处理场所。医疗卫生设施卫生防护距离内禁规划建设废弃物处理场所，按条文所列条件判断。 -/
def wasteSiteProhibited (withinDistance : Bool) (wasteTreatmentSite : Bool) : Bool := withinDistance && wasteTreatmentSite

theorem wasteSiteProhibitedApplies : wasteSiteProhibited true true = true := by decide

example : wasteSiteProhibited true true = true := wasteSiteProhibitedApplies
example : wasteSiteProhibited false true = false := by decide

/- 原文
第二十七条　本条例自2012年1月1日起施行。
-/

/- 施行日。原文规定的2012年1月1日施行起点，按条文所列条件判断。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencement (date : Nat) : Bool := decide (20120101 ≤ date)

theorem commencementApplies : commencement 20120101 = true := by decide

example : commencement 20120101 = true := commencementApplies
example : commencement 20111231 = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市医疗卫生设施规划建设管理条例»
