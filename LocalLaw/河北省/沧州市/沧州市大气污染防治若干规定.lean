import Std

/- 《沧州市大气污染防治若干规定》
沧州市人民代表大会常务委员会 · 索引公布日 2021-04-01，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市大气污染防治若干规定»

/- 原文
第六条　生物质锅炉应当符合国家和省的有关标准，应当使用符合有关标准的生物质燃料，禁止掺杂燃烧煤炭或者其他产生有毒有害烟尘、恶臭气体的物质。
-/

/- 锅炉和燃料合规要求。对生物质锅炉分别核对国家和省标准、燃料标准及禁止掺杂的要求 -/
def boilerCompliance
    (nationalStandard provincialStandard fuelStandard noProhibitedMixture : Bool) : Prop :=
  nationalStandard = true ∧ provincialStandard = true ∧
    fuelStandard = true ∧ noProhibitedMixture = true

theorem boilerCompliance_provincialAndFuelStandards
    {national provincial fuel noMixture : Bool}
    (h : boilerCompliance national provincial fuel noMixture) :
    provincial = true ∧ fuel = true :=
  ⟨h.2.1, h.2.2.1⟩

example : boilerCompliance true true true true := by
  unfold boilerCompliance
  decide

example : ¬ boilerCompliance true false true true := by
  unfold boilerCompliance
  decide

/- 原文
第十二条　大气污染物重点排放单位根据市、县级人民政府制定的重污染天气应急预案编制重污染天气应急响应操作方案，执行重污染天气应急减排措施。
-/

/- 重点排放单位预案衔接和履行义务。重点排放单位应当依据政府预案编制响应方案并执行应急减排措施 -/
def responseCompliance (keyEmitter planBasedOnGovernment measuresExecuted : Bool) : Prop :=
  keyEmitter = true → planBasedOnGovernment = true ∧ measuresExecuted = true

theorem responseCompliance_requiresExecution {plan : Bool} :
    ¬ responseCompliance true plan false := by
  intro h
  exact Bool.noConfusion (h rfl).2

example : responseCompliance true true true := by
  unfold responseCompliance
  decide

example : ¬ responseCompliance true true false := by
  unfold responseCompliance
  decide

end LocalLaw.«河北省».«沧州市».«沧州市大气污染防治若干规定»
