import Std

/- 《荆门市沮漳河流域保护条例》
荆门市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市沮漳河流域保护条例»

/- 原文
第二十六条　县级以上人民政府农业农村、生态环境、自然资源和城乡建设等部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。
-/

/- 县级以上人民政府有关部门的废旧农膜和农药包装废弃物回收处理职责。对适用部门，回收及无害化处理废旧农用薄膜、农药包装废弃物均是该款要求。 -/
def wasteManagementDutyMet
    (coveredDepartment filmCollected filmSafelyTreated
      packagingCollected packagingSafelyTreated : Bool) : Bool :=
  !coveredDepartment ||
    (filmCollected && filmSafelyTreated && packagingCollected && packagingSafelyTreated)

theorem collectionAloneDoesNotFulfillDuty :
    wasteManagementDutyMet true true false true false = false := by decide

example : wasteManagementDutyMet true true true true true = true := by decide
example : wasteManagementDutyMet true true true false true = false := by decide

/- 原文
第三十七条　漳河水库的水体水质，按照国家《地表水环境质量标准》Ⅰ类标准的目标采取保护和污染防治措施。
-/

/- 漳河水库水体水质保护和污染防治措施的目标。漳河水库的水质保护措施和污染防治措施均按国家地表水环境质量标准Ⅰ类目标采取。 -/
def reservoirMeasureTargetsMet
    (isZhangheReservoir protectionTargetsClassOne pollutionControlTargetsClassOne : Bool) : Bool :=
  !isZhangheReservoir || (protectionTargetsClassOne && pollutionControlTargetsClassOne)

theorem bothMeasuresRequireClassOneTarget :
    reservoirMeasureTargetsMet true true false = false ∧
    reservoirMeasureTargetsMet true false true = false := by decide

example : reservoirMeasureTargetsMet true true true = true := by decide
example : reservoirMeasureTargetsMet true false false = false := by decide

end LocalLaw.«湖北省».«荆门市».«荆门市沮漳河流域保护条例»
