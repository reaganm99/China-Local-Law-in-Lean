import Std

/- 《蚌埠市城镇绿化条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2018-07-02，施行日 2018-07-02
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市城镇绿化条例»

/- 原文
第五条　市、县（区）人民政府应当加强和扶持城镇绿化的科学研究，推广生物防治病虫害、环保等先进技术，推进海绵型公园和绿地建设，提高城镇绿化水平。
-/

/- 政府推进海绵型公园和绿地建设。义务主体包括市、县及区人民政府。 -/
inductive GreeningConstructionActor where
  | cityGovernment | countyGovernment | districtGovernment | other
def mustPromoteSpongeLandscapes (actor : GreeningConstructionActor) : Bool :=
  match actor with
  | .cityGovernment | .countyGovernment | .districtGovernment => true
  | .other => false
theorem districtGovernmentIncluded :
    mustPromoteSpongeLandscapes .districtGovernment = true := by decide
example : mustPromoteSpongeLandscapes .countyGovernment = true := by decide
example : mustPromoteSpongeLandscapes .other = false := by decide

/- 原文
第三十三条　市、县（区）城镇绿化主管部门应当建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预防预警控制体系。
-/

/- 编制绿化防灾应急预案。市、县及区的城镇绿化主管部门负有编制预案的义务。 -/
inductive GreeningPlanActor where
  | cityGreeningDepartment | countyGreeningDepartment | districtGreeningDepartment | other
def mustPrepareGreeningDisasterPlan (actor : GreeningPlanActor) : Bool :=
  match actor with
  | .cityGreeningDepartment | .countyGreeningDepartment | .districtGreeningDepartment => true
  | .other => false
theorem countyGreeningDepartmentIncluded :
    mustPrepareGreeningDisasterPlan .countyGreeningDepartment = true := by decide
example : mustPrepareGreeningDisasterPlan .districtGreeningDepartment = true := by decide
example : mustPrepareGreeningDisasterPlan .other = false := by decide

/- 原文
第三十七条　 
本条例所指城镇绿地，是指以自然植被和人工植被为主要存在形态的城镇用地，包括公园绿地、居住区绿地、
防护绿地、附属绿地、生产绿地、风景林地和其他绿地。
-/

/- 城镇绿地定义。城镇用地以自然植被或人工植被为主要存在形态时满足定义的基本条件。 -/
def qualifiesAsUrbanGreenSpace (urbanLand vegetationIsPrimary : Bool) : Bool :=
  urbanLand && vegetationIsPrimary
theorem requiresUrbanLand (vegetationIsPrimary : Bool) :
    qualifiesAsUrbanGreenSpace false vegetationIsPrimary = false := by simp [qualifiesAsUrbanGreenSpace]
example : qualifiesAsUrbanGreenSpace true true = true := by decide
example : qualifiesAsUrbanGreenSpace true false = false := by decide

/- 原文
第三十九条　本条例所称城镇绿化设施，是指城镇绿地内的亭、台、楼、廊、假山、花坛、景石、雕塑、桥、广场、亮化照明设施、监控设施、音乐设施、道路、护栏、座椅、标识牌等园林建筑物、构筑物以及健身和服务设施等。
-/

/- 城镇绿化设施定义中的区位要求。对属于本条列举或涵盖的设施，还要求位于城镇绿地内。 -/
def qualifiesAsUrbanGreeningFacility (inUrbanGreenSpace coveredFacility : Bool) : Bool :=
  inUrbanGreenSpace && coveredFacility
theorem requiresGreenSpaceLocation (coveredFacility : Bool) :
    qualifiesAsUrbanGreeningFacility false coveredFacility = false := by
  simp [qualifiesAsUrbanGreeningFacility]
example : qualifiesAsUrbanGreeningFacility true true = true := by decide
example : qualifiesAsUrbanGreeningFacility true false = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市城镇绿化条例»
