import Std

/- 《新疆维吾尔自治区高速公路条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区高速公路条例»

/- 原文
第二十三条　经依法批准，高速公路经营者有权向通行收费高速公路的车辆收取车辆通行费。
除法律、法规规定免收车辆通行费的车辆外，其他通行收费高速公路的车辆应当依法交纳车辆通行费。
-/

/- 第二款车辆缴费义务。通行收费高速公路且无法定免缴情形的车辆依法缴纳通行费。 -/
def mustPayToll (usesTolledExpressway statutoryExemption : Bool) : Bool :=
  usesTolledExpressway && !statutoryExemption

theorem statutoryExemptionBarsPaymentDuty (usesTolledExpressway : Bool) :
    mustPayToll usesTolledExpressway true = false := by
  cases usesTolledExpressway <;> rfl

example : mustPayToll true false = true := rfl
example : mustPayToll false false = false := rfl

/- 原文
第三十八条　高速公路管理机构应当建立健全高速公路管理档案，对高速公路、高速公路用地和高速公路附属设施调查核实、登记造册。
高速公路建设单位应当按照档案管理有关规定，收集、整理、保存工程资料，建立工程项目档案，在工程竣工验收合格后，按照国家有关规定办理档案资料和资产移交手续。
-/

/- 第二款工程档案和资产移交。工程竣工验收合格后，建设单位依国家规定同时办理档案资料和资产移交手续。 -/
def handoverCompliant (passedFinalAcceptance archivesTransferred assetsTransferred : Bool) : Bool :=
  !passedFinalAcceptance || (archivesTransferred && assetsTransferred)

theorem archiveTransferAloneInsufficient :
    handoverCompliant true true false = false := rfl

example : handoverCompliant true true true = true := rfl
example : handoverCompliant true false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区高速公路条例»
