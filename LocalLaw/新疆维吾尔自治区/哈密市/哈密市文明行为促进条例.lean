import Std

/- 《哈密市文明行为促进条例》
哈密市人民代表大会常务委员会 · 索引公布日 2020-10-21，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市文明行为促进条例»

/- 原文
第二条　本市行政区域内文明行为的规范、管理与促进工作，适用于本条例。
-/

/- 条例适用范围。本市行政区域内有关文明行为的规范、管理和促进工作适用本条例。 -/
def civilityRegulationApplies (withinCity concernsCivilityWork : Bool) : Bool :=
  withinCity && concernsCivilityWork

theorem civilityRegulationApplies_requires_both (withinCity concernsCivilityWork : Bool) :
    civilityRegulationApplies withinCity concernsCivilityWork = true ↔ withinCity = true ∧ concernsCivilityWork = true := by
  cases withinCity <;> cases concernsCivilityWork <;> decide

example : civilityRegulationApplies true true = true := by decide
example : civilityRegulationApplies true false = false := by decide
example : civilityRegulationApplies false true = false := by decide

/- 原文
第五条　市、区（县）精神文明建设指导委员会统筹推进本区域内的文明行为促进工作。
市、区（县）精神文明建设工作机构具体负责本区域内文明行为促进工作的指导协调和监督检查。
-/

/- 指导委员会和工作机构分工。指导委员会统筹推进。工作机构具体负责指导协调和监督检查。 -/
inductive CivilityTask where
  | overallPromotion
  | guidanceAndCoordination
  | supervisionAndInspection

def assignedToOffice : CivilityTask → Bool
  | .guidanceAndCoordination | .supervisionAndInspection => true
  | .overallPromotion => false

theorem office_handles_supervision : assignedToOffice .supervisionAndInspection = true := rfl

example : assignedToOffice .guidanceAndCoordination = true := by decide
example : assignedToOffice .overallPromotion = false := by decide

/- 原文
第十五条　公民应当文明健康生活，自觉遵守下列规定：
（一）文明用餐，厉行节约、反对浪费，推行分餐制、使用公筷公勺；
（二）革除滥食野生动物陋习，不得买卖、食用法律法规禁止交易、食用的野生动物及其制品；
（三）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（四）坚持简约适度、绿色低碳的生活方式，合理消费，节约资源，分类投放垃圾；
（五）移风易俗，节俭办理节庆、婚丧嫁娶、祭扫等事宜；
（六）饲养宠物，不得污染环境，不得干扰他人生活。
-/

/- 第四项中的节约资源和分类投放。文明健康生活规范包括节约资源并分类投放垃圾。 -/
def resourceAndWastePractices (conservesResources sortsWaste : Bool) : Bool :=
  conservesResources && sortsWaste

theorem resourceAndWastePractices_requires_both (conservesResources sortsWaste : Bool) :
    resourceAndWastePractices conservesResources sortsWaste = true ↔ conservesResources = true ∧ sortsWaste = true := by
  cases conservesResources <;> cases sortsWaste <;> decide

example : resourceAndWastePractices true true = true := by decide
example : resourceAndWastePractices true false = false := by decide
example : resourceAndWastePractices false true = false := by decide

/- 原文
第二十一条　鼓励无偿献血和自愿捐献造血干细胞、遗体、人体器官（组织）的行为。
-/

/- 倡导事项的明示范围。献血核对无偿条件，其他三类捐献核对自愿条件。仅判断是否落入本条鼓励范围。 -/
inductive DonationKind where
  | blood | stemCells | body | organsOrTissues | unlisted

def encouragedDonation (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .stemCells | .body | .organsOrTissues => voluntary
  | .unlisted => false

theorem voluntaryDonationEncouraged (u : Bool) :
    encouragedDonation .organsOrTissues u true = true := rfl
example : encouragedDonation .blood true true = true := rfl
example : encouragedDonation .blood false true = false := rfl
example : encouragedDonation .body true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市文明行为促进条例»
