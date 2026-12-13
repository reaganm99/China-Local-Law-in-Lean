import Std

/- 《南京市渔业资源保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-08-11，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
-/

namespace LocalLaw.«江苏省».«南京市».«南京市渔业资源保护条例»

/- 原文
第二十四条　市、区人民政府和江北新区管理机构应当按照国土空间规划、防洪规划、水功能区划和湖泊保护规划的总体要求，结合不同养殖区域的生态环境状况和自然承载能力编制养殖规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度。
养殖规划的调整应当由渔业行政主管部门提出，报原批准机关批准。
-/

/- 第二款养殖规划调整程序。调整由渔业行政主管部门提出，报原批准机关批准。 -/
def aquacultureAdjustmentCompliant
    (fisheryAuthorityProposed originalAuthorityApproved : Bool) : Bool :=
  fisheryAuthorityProposed && originalAuthorityApproved

theorem approvalAloneInsufficient :
    aquacultureAdjustmentCompliant false true = false := rfl

example : aquacultureAdjustmentCompliant true true = true := rfl
example : aquacultureAdjustmentCompliant true false = false := rfl

/- 原文
第二十五条　用于渔业并兼有灌溉功能的水体，由渔业行政主管部门会同水行政等部门确定渔业生产所需最低水位线。
因干旱等情形，为保障生活饮用水、农业灌溉的需要，取水可以不受最低水位线的限制。有关单位和个人应当及时告知养殖生产者采取补救措施，给养殖生产者造成损失的，予以适当补偿，未履行告知义务，造成损失的，应当根据损失情况予以赔偿，但合同另有约定的除外。
-/

/- 第二款最低水位线豁免条件。用于渔业并兼有灌溉功能的水体，因干旱等情形，为保障生活饮用水或农业灌溉需求取水的，可以不受最低水位线限制。 -/
def minimumLevelExceptionApplies
    (fisheryAndIrrigationWater droughtOrComparable domesticDrinkingWater
      agriculturalIrrigation : Bool) : Bool :=
  fisheryAndIrrigationWater && droughtOrComparable &&
    (domesticDrinkingWater || agriculturalIrrigation)

theorem irrigationNeedAloneInsufficient (domesticDrinkingWater : Bool) :
    minimumLevelExceptionApplies true false domesticDrinkingWater true = false := rfl

example : minimumLevelExceptionApplies true true true false = true := rfl
example : minimumLevelExceptionApplies true true false false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市渔业资源保护条例»


/- 《南京市渔业资源保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-08-11，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
-/

namespace LocalLaw.«江苏省».«南京市».«南京市渔业资源保护条例».Extra7

/- 原文
第七条　渔业资源保护、增殖、监督管理以及水生动植物防疫、病虫害控制等经费应当纳入同级财政预算。
-/

/- 全文。渔业保护、增殖、监管和水生动植物防疫及病虫害控制经费纳入同级预算。 -/
def fisheryBudget7 (sameLevelBudget protection enhancement oversight animalPlantHealth : Bool) : Bool := sameLevelBudget && (protection || enhancement || oversight || animalPlantHealth)
theorem fisheryBudget7Positive : fisheryBudget7 true false false true false = true := rfl
example : fisheryBudget7 true false false true false = true := rfl
example : fisheryBudget7 false false false true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市渔业资源保护条例».Extra7
