import Std

/-!
《珠海市文明行为条例》 · 2020年11月27日通过，2021年1月20日广东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
对照文本 https://law.nlaw.org/regulations/%E5%B9%BF%E4%B8%9C/ff80808177e757ac01780021310919d4/

第23条餐饮经营者行为规范（节俭消费提示制度及最低消费）　餐饮经营者应当建立节俭消费提示制度，不得设置最低消费。

模型适用于餐饮经营者，输入为是否已建立节俭消费提示制度以及是否设置最低消费。
-/

namespace LocalLaw.«广东省».«珠海市».«文明行为»

/- 原文 · 第二十三条（全文）
第二十三条 餐饮服务提供者应当率先厉行节俭，杜绝餐饮浪费，自觉遵守下列行为：
餐饮经营者应当建立节俭消费提示制度，引导消费者合理点餐，不得设置最低消费，鼓励推出有利于减少餐饮浪费的新产品、新模式、新业态；
（二）国家机关、企业事业单位、群团组织和其他社会组织等各单位食堂应当建立健全节约用餐制度，实行用餐人员动态管理，切实做到按用餐人数采购、配餐；
（三）各级各类学校应当加强食堂管理，把厉行节约、反对浪费作为日常教育内容，培养学生的节约习惯。
-/
def meetsDiningRequirements (promptSystem minimumSpend : Bool) : Prop :=
  promptSystem = true ∧ minimumSpend = false

theorem minimum_spend_violates_requirement (promptSystem : Bool) :
    ¬ meetsDiningRequirements promptSystem true := by
  simp [meetsDiningRequirements]

example : meetsDiningRequirements true false := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements true true := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements false false := by unfold meetsDiningRequirements; decide

end LocalLaw.«广东省».«珠海市».«文明行为»


/- 《珠海市文明行为条例》
珠海市人民代表大会常务委员会 · 索引公布日 2021-02-05，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市文明行为条例».Extra10

/- 原文
第十条　在维护公共卫生方面，应当遵守下列文明行为规范：
维护公共场所干净、整洁，自行清理所产生的垃圾；
（二）爱护和合理使用环境卫生设施；
（三）文明如厕，保持公共厕所卫生；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病时，应佩戴口罩；
（五）传染病患者要配合相关检验、隔离治疗等措施，如实提供有关情况，并采取有效措施防止传染他人；
（六）在禁止吸烟的场所或区域内不吸烟、不劝烟；
（七）其他维护公共卫生的文明行为规范。
-/

/- 节选，公共场所垃圾、环境卫生设施、公共厕所及第（六）项。模型分别列明公共场所保洁、自行清理所产生垃圾、爱护和合理使用环境卫生设施、文明如厕和保持公厕卫生，以及禁烟区域内不吸烟、不劝烟 -/
inductive PublicHygieneConduct where
  | keepPublicPlaceClean | removeOwnWaste | careForSanitationFacilities
  | useSanitationFacilitiesReasonably | usePublicToiletCivilly | keepPublicToiletClean
  | smoke | urgeSmoking
  deriving DecidableEq

def requiredPublicHygieneConduct (inPublicPlace generatedWaste usesFacilities
    usesPublicToilet : Bool) : PublicHygieneConduct → Bool
  | .keepPublicPlaceClean => inPublicPlace
  | .removeOwnWaste => inPublicPlace && generatedWaste
  | .careForSanitationFacilities | .useSanitationFacilitiesReasonably => usesFacilities
  | .usePublicToiletCivilly | .keepPublicToiletClean => usesPublicToilet
  | .smoke | .urgeSmoking => false

def prohibitedInNoSmokingArea (inNoSmokingArea : Bool) (conduct : PublicHygieneConduct) : Bool :=
  inNoSmokingArea && (conduct == .smoke || conduct == .urgeSmoking)

theorem noSmokingOrUrgingInRestrictedArea :
    prohibitedInNoSmokingArea true .smoke = true ∧
    prohibitedInNoSmokingArea true .urgeSmoking = true := ⟨rfl, rfl⟩

example : requiredPublicHygieneConduct true true false false .removeOwnWaste = true := rfl
example : prohibitedInNoSmokingArea false .urgeSmoking = false := rfl

/- 原文
第三十条　本市定期评选道德模范等先进典型，学习宣传先进典型事迹。
-/

/- 全条。本市定期评选道德模范等先进典型，并学习、宣传先进典型事迹 -/
def advancedRoleModelProgramme (selectsRegularly studiesDeeds publicizesDeeds : Bool) : Bool :=
  selectsRegularly && studiesDeeds && publicizesDeeds

theorem selectionAloneDoesNotSatisfyArticle30 :
    advancedRoleModelProgramme true false false = false := rfl

example : advancedRoleModelProgramme true true true = true := rfl
example : advancedRoleModelProgramme true true false = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市文明行为条例».Extra10
