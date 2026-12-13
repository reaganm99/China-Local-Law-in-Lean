import Std

/- 《滨州市冬枣产业发展促进条例》
滨州市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市冬枣产业发展促进条例»

/- 原文
第二十七条　市、有关县（市、区）人民政府农业农村主管部门应当建立健全冬枣病虫害防控体系，开展病虫害预测预报，推进统防统治、绿色防控和应急防治。
冬枣生产者发现冬枣新型病虫害或者疑似检疫性病虫害时，应当及时向所在地县（市、区）人民政府农业农村主管部门或者乡镇人民政府、街道办事处报告。
-/

/- 冬枣生产者发现病虫害时的报告职责。发现新型病虫害或疑似检疫性病虫害时，应及时向所在地列明机构之一报告。 -/
inductive ReportRecipient where
  | localCountyAgriculture | localTownship | localSubdistrict | other
def eligibleRecipient : ReportRecipient → Bool
  | .localCountyAgriculture | .localTownship | .localSubdistrict => true
  | .other => false
def reportRequired (newPest suspectedQuarantinePest : Bool) : Bool :=
  newPest || suspectedQuarantinePest
def reportingComplies (newPest suspectedQuarantinePest timely : Bool)
    (recipient : ReportRecipient) : Bool :=
  !reportRequired newPest suspectedQuarantinePest || (timely && eligibleRecipient recipient)
theorem suspectedQuarantinePestTriggersReport :
    reportRequired false true = true := rfl
example : reportingComplies true false true .localTownship = true := rfl
example : reportingComplies false true true .other = false := rfl

/- 原文
第四十一条　市、有关县（市、区）人民政府农业农村主管部门应当根据本地实际情况，制定冬枣生产操作规程，加强对冬枣生产经营者的培训和指导，推广应用水肥一体化生产、病虫害绿色防控、设施栽培、采后商品化处理等先进技术和设备设施，推进冬枣生产机械化、智能化、绿色化。
-/

/- 冬枣产业主管部门职责。行政层面分别核对本地生产规程、培训指导、先进技术设备推广与生产转型推进。 -/
def productionSupportComplete (localProcedures training promotion transformation : Bool) : Bool :=
  localProcedures && training && promotion && transformation
theorem trainingCannotBeOmitted (procedures promotion transformation : Bool) :
    productionSupportComplete procedures false promotion transformation = false := by
  cases procedures <;> rfl
example : productionSupportComplete true true true true = true := rfl
example : productionSupportComplete true true true false = false := rfl

/- 原文
第四十三条　市、有关县（市、区）人民政府农业农村主管部门应当支持冬枣产业社会化服务组织发展，鼓励其为冬枣生产经营者提供冬枣采摘修剪、土肥水管理、病虫害防控、农业投入品配送、设施农业管护、农业机械作业、采后处理、包装贮藏等服务。
-/

/- 冬枣产业社会化服务。主管部门支持社会化服务组织发展，并鼓励其提供列举的生产经营服务。 -/
inductive JujubeService where
  | harvestAndPrune | soilFertilizerWater | pestManagement | inputDelivery
  | facilityCare | machinery | postharvest | packagingStorage | other
def expresslyEncouragedService : JujubeService → Bool
  | .other => false
  | _ => true
theorem machineryAndStorageExpresslyEncouraged :
    expresslyEncouragedService .machinery = true ∧
    expresslyEncouragedService .packagingStorage = true := ⟨rfl, rfl⟩
example : expresslyEncouragedService .facilityCare = true := rfl
example : expresslyEncouragedService .other = false := rfl

/- 原文
第四十六条　违反本条例规定，冬枣生产经营者在冬枣生产经营过程中使用国家禁止使用的农业投入品或者其他有毒有害物质的，依照《中华人民共和国农产品质量安全法》的有关规定处罚。
-/

/- 冬枣生产经营违法用料的处罚依据。生产经营过程中使用国家禁止的农业投入品或其他有毒有害物质时，转由农产品质量安全法相关规定处罚。 -/
def refersToQualitySafetyLaw (duringOperations prohibitedInput harmfulSubstance : Bool) :
    Bool :=
  duringOperations && (prohibitedInput || harmfulSubstance)
theorem prohibitedInputTriggersPenaltyReference (harmfulSubstance : Bool) :
    refersToQualitySafetyLaw true true harmfulSubstance = true := rfl
example : refersToQualitySafetyLaw true false true = true := rfl
example : refersToQualitySafetyLaw true false false = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市冬枣产业发展促进条例»
