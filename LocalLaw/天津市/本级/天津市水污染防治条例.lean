import Std

/- 《天津市水污染防治条例》
天津市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-09-25
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
-/

namespace LocalLaw.«天津市».«本级».«天津市水污染防治条例»

/- 原文
第五十二条　排放下列污水的单位，应当按照相关标准进行预处理后排入城镇污水管网：
（一）医疗卫生机构产生的含病原体的污水；
（二）含难以生物降解的有机污染物的废水；
（三）含高盐的工业废水。
-/

/- 所列污水排入城镇管网条件。所列医疗机构污水、难降解有机废水或高盐工业废水须符合规定的预处理标准 -/
def industrialAndMedicalSewagePrecondition (coveredMedicalSewage persistentOrganicSewage highSaltIndustrialSewage urbanSewageNetworkDischarge conformsToPretreatmentStandard : Bool) : Bool :=
  (coveredMedicalSewage || persistentOrganicSewage || highSaltIndustrialSewage) && urbanSewageNetworkDischarge && conformsToPretreatmentStandard

theorem industrialAndMedicalSewagePreconditionBoundary :
    industrialAndMedicalSewagePrecondition true true true true true = true ∧ industrialAndMedicalSewagePrecondition true true true true false = false := by decide

example : industrialAndMedicalSewagePrecondition true true true true true = true := by decide
example : industrialAndMedicalSewagePrecondition true true true true false = false := by decide

/- 原文
第五十八条　本市鼓励种植业采取测土配方施肥、病虫害生物防治、节水灌溉等措施，减少化肥、农药施用量，防止污染水环境。
-/

/- 种植业防治水污染的鼓励事项。鼓励节水灌溉和减少化肥农药使用以防止水污染 -/
def cropWaterPollutionReductionPolicy (cropProduction waterSavingIrrigation reducedFertilizerUse reducedPesticideUse : Bool) : Bool :=
  cropProduction && (waterSavingIrrigation || reducedFertilizerUse || reducedPesticideUse)

theorem cropWaterPollutionReductionPolicyBoundary :
    cropWaterPollutionReductionPolicy true true true true = true ∧ cropWaterPollutionReductionPolicy false true true true = false := by decide

example : cropWaterPollutionReductionPolicy true true true true = true := by decide
example : cropWaterPollutionReductionPolicy false true true true = false := by decide

/- 原文
第五十九条　禁止在农业种植中利用工业废水和城镇污水灌溉，禁止利用有毒有害的污泥做肥料，禁止违反规定使用剧毒、高残留农药。
-/

/- 农业种植禁止的灌溉肥料农药。不得工业废水城镇污水灌溉、使用有害污泥，或违规使用规定农药 -/
def prohibitedAgriculturalInputs (agriculturalPlanting industrialWastewaterIrrigation municipalSewageIrrigation hazardousSludgeFertilizer unlawfulListedPesticideUse : Bool) : Bool :=
  agriculturalPlanting && (industrialWastewaterIrrigation || municipalSewageIrrigation || hazardousSludgeFertilizer || unlawfulListedPesticideUse)

theorem prohibitedAgriculturalInputsBoundary :
    prohibitedAgriculturalInputs true true true true true = true ∧ prohibitedAgriculturalInputs false true true true true = false := by decide

example : prohibitedAgriculturalInputs true true true true true = true := by decide
example : prohibitedAgriculturalInputs false true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市水污染防治条例»
