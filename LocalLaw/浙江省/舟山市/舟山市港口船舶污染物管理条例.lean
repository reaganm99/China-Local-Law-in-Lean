import Std

/- 《舟山市港口船舶污染物管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市港口船舶污染物管理条例»

/- 原文
第二十七条　港口、码头、装卸站以及从事船舶修造的单位应当配备与其装卸货物种类和吞吐能力或者修造船舶能力相适应的船舶污染物接收设施，并使其处于良好状态。
-/

/- 港口、码头、装卸站以及船舶修造单位的接收设施。装卸一侧核对货物种类及吞吐能力，修造一侧核对船舶修造能力，两侧均须保持设施状态良好。 -/
def HandlingReception (cargoFit throughputFit goodCondition : Bool) : Bool :=
  cargoFit && throughputFit && goodCondition

def RepairReception (repairFit goodCondition : Bool) : Bool :=
  repairFit && goodCondition

theorem handling_requires_throughput_fit (cargoFit goodCondition : Bool) :
    HandlingReception cargoFit false goodCondition = false := by
  cases cargoFit <;> rfl

example : HandlingReception true true true = true := by decide
example : HandlingReception true false true = false := by decide
example : RepairReception true true = true := by decide
example : RepairReception true false = false := by decide

/- 原文
第二十九条　市、县（区）人民政府相关部门应当向社会公开船舶污染物接收设施、接收单位、处置单位和可以进行装卸作业的港口、码头、装卸站等信息。
-/

/- 市、县（区）政府相关部门公开信息。核对接收设施、接收单位、处置单位和可装卸作业地点四类明确列出的信息。 -/
def PortDisclosure (facilities receivers disposalOperators handlingSites : Bool) : Bool :=
  facilities && receivers && disposalOperators && handlingSites

theorem disposal_operator_disclosure_required
    (facilities receivers handlingSites : Bool) :
    PortDisclosure facilities receivers false handlingSites = false := by
  cases facilities <;> cases receivers <;> rfl

example : PortDisclosure true true true true = true := by decide
example : PortDisclosure true true false true = false := by decide
example : PortDisclosure true true true false = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市港口船舶污染物管理条例»


/- 《舟山市港口船舶污染物管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市港口船舶污染物管理条例».Extra11

/- 原文
第十一条　船舶污染物按照船舶垃圾、生活污水、含油污水、残油（油泥）、含有毒有害液体物质污水、废气、噪声进行分类管理。
-/

/- 船舶污染物分类。按条文七类分别管理 -/
inductive VesselWasteStream where
  | garbage | domesticSewage | oilyWater | residualOil | harmfulLiquidWastewater | exhaust | noise
inductive PollutionManagementCategory where
  | garbage | domesticSewage | oilyWater | residualOil | harmfulLiquidWastewater | exhaust | noise
  deriving DecidableEq
def vesselPollutionCategory : VesselWasteStream → PollutionManagementCategory
  | .garbage => .garbage
  | .domesticSewage => .domesticSewage
  | .oilyWater => .oilyWater
  | .residualOil => .residualOil
  | .harmfulLiquidWastewater => .harmfulLiquidWastewater
  | .exhaust => .exhaust
  | .noise => .noise
theorem vesselWasteStreamsDistinct : Function.Injective vesselPollutionCategory := by
  intro x y h
  cases x <;> cases y <;> simp_all [vesselPollutionCategory]
example : vesselPollutionCategory .noise = .noise := rfl
example : vesselPollutionCategory .domesticSewage ≠ vesselPollutionCategory .oilyWater := by decide

/- 原文
第三十九条　本条例所称的船舶，不含军事船舶。
-/

/- 船舶定义排除项。军事船舶不计入本条例所称船舶 -/
def includedVessel (isVessel militaryVessel : Bool) : Bool :=
  isVessel && !militaryVessel
theorem militaryVesselExcluded (v : Bool) : includedVessel v true = false := by
  cases v <;> rfl
example : includedVessel true false = true := rfl
example : includedVessel false false = false := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市港口船舶污染物管理条例».Extra11
