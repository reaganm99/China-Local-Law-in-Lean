import Std

/- 《菏泽市旅游促进条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2022-09-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市旅游促进条例»

/- 原文
第十四条　市、县（区）人民政府应当挖掘利用水浒文化资源，支持建设水浒文化旅游项目，丰富完善水浒文化旅游产品，加强区域合作，打造"水浒故里"名片。
-/

/- 水浒文化旅游项目建设支持。市及县（区）人民政府承担支持建设水浒文化旅游项目的职责。 -/
inductive GovernmentLevel where
  | city | countyOrDistrict | township

def projectSupportDuty (level : GovernmentLevel) : Bool :=
  match level with
  | .city | .countyOrDistrict => true
  | .township => false

theorem countySupportsProjects : projectSupportDuty .countyOrDistrict = true := rfl

example : projectSupportDuty .city = true := by decide
example : projectSupportDuty .township = false := by decide

/- 原文
第二十五条　旅游景区、交通枢纽、旅游者相对集中的场所，应当根据国家、省有关规定和标准配备停车场、厕所、无障碍设施、母婴设施、医疗救治设施等公共服务设施。
-/

/- 涉旅场所的停车场配置。旅游景区、交通枢纽和旅游者相对集中场所按国家、省有关规定和标准配置停车场。 -/
def parkingRequirement (scenic hub concentrated : Bool) : Bool :=
  scenic || hub || concentrated

theorem scenicSiteRequiresParking (hub concentrated : Bool) : parkingRequirement true hub concentrated = true := by
  rfl

example : parkingRequirement false true false = true := by decide
example : parkingRequirement false false false = false := by decide

/- 原文
第二十八条　"12345政务服务便民热线"应当接受旅游投诉，并及时转交同级旅游主管部门或者有关部门处理。
-/

/- 旅游投诉受理与转交。便民热线受理旅游投诉后，应及时转交同级旅游主管部门或者有关部门。 -/
def complaintHandling (accepted timely tourismAuthority relevantDepartment : Bool) : Bool :=
  accepted && timely && (tourismAuthority || relevantDepartment)

theorem complaintNeedsEligibleRecipient (accepted timely : Bool) : complaintHandling accepted timely false false = false := by
  simp [complaintHandling]

example : complaintHandling true true false true = true := by decide
example : complaintHandling true false true false = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市旅游促进条例»
