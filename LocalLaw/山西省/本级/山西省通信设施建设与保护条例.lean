import Std

/- 《山西省通信设施建设与保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
-/

namespace LocalLaw.«山西省».«本级».«山西省通信设施建设与保护条例»

/- 原文
第十五条　下列建设项目应当配套建设通信设施：
（一）国家机关、事业单位、具有公共服务管理职能的组织、企业等的办公或者服务场所；
（二）医院、学校、商场、公园、广场、旅游景区、文化体育场馆、应急避难场所等；
（三）公路、铁路、桥梁、隧道、城市道路、城市轨道交通、机场、车站等；
（四）住宅区、住宅建筑、商务楼宇等；
（五）工业园区、农业园区等；
（六）需要配套建设通信设施的其他建设项目。
前款所列建设项目用地范围内的通信管道以及建筑物内的通信管线和配线设施，应当纳入主体建设项目的设计文件，并随主体建设项目同步施工、同步验收，所需经费纳入建设项目概（预）算。
有关单位或者部门规划和建设公路、铁路、桥梁、隧道、城市道路、城市轨道交通等，应当事先通知省通信管理部门和电信业务经营者，协商预留通信管线等事宜。
-/

/- 建设项目通信配套手续。就第二款所列通信管道、管线和配线设施，设计文件、同步施工、同步验收及概算或预算均是独立要求 -/
def coordinatedProjectCompliance (listedProject coveredFacility inDesignFile
    simultaneousConstruction simultaneousAcceptance inEstimateOrBudget : Bool) : Bool :=
  !(listedProject && coveredFacility) ||
    (inDesignFile && simultaneousConstruction && simultaneousAcceptance && inEstimateOrBudget)

theorem acceptanceNeededForProjectCoordination (simultaneousAcceptance : Bool) :
    coordinatedProjectCompliance true true true true simultaneousAcceptance true =
      simultaneousAcceptance := by
  cases simultaneousAcceptance <;> decide

example : coordinatedProjectCompliance true true true true true true = true := by decide
example : coordinatedProjectCompliance true true true true true false = false := by decide
example : coordinatedProjectCompliance true true false true true true = false := by decide

/- 原文
第二十六条　供电企业应当以直供电方式为通信设施供电，因特殊原因采用转供电方式的，应当逐步改造为直供电方式。
采用转供电方式的，除规定的损耗费用外，转供电单位不得随电费加收其他费用。
-/

/- 通信设施转供电收费。就第二款，转供电单位随电费另收费用时，规定的损耗费用属于该款明确的例外 -/
inductive ElectricitySurcharge where
  | prescribedLoss | other

def forbiddenTransferSurcharge (transferSupply transferSupplier billedWithElectricity : Bool)
    (charge : ElectricitySurcharge) : Bool :=
  transferSupply && transferSupplier && billedWithElectricity &&
    (match charge with
    | .prescribedLoss => false
    | .other => true)

theorem otherTransferSurchargeForbidden :
    forbiddenTransferSurcharge true true true .other = true := by decide

example : forbiddenTransferSurcharge true true true .prescribedLoss = false := by decide
example : forbiddenTransferSurcharge true true false .other = false := by decide
example : forbiddenTransferSurcharge false false true .other = false := by decide

end LocalLaw.«山西省».«本级».«山西省通信设施建设与保护条例»
