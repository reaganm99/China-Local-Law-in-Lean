import Std

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
台州市人民代表大会常务委员会 · 索引公布日 2023-04-17，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
-/

namespace LocalLaw.«浙江省».«台州市».«台州市浙东唐诗之路文化资源保护和利用条例»

/- 原文
第四条　市、相关县（市、区）人民政府对本行政区域内的浙东唐诗之路文化资源保护利用负责，统筹制定保护利用政策，协调解决保护利用重大问题，保障保护利用所需经费，将浙东唐诗之路文化资源保护利用工作纳入国民经济和社会发展规划纲要。
乡镇人民政府、街道办事处做好辖区内浙东唐诗之路文化资源保护利用相关工作，村（居）民委员会予以协助。
-/

/- 第一款市和相关县级人民政府的责任事项。将统筹政策、协调重大问题、保障经费及纳入规划纲要作为四项并列责任 -/
def fulfillsProtectionCoordinationDuties
    (policies majorIssues funding developmentOutline : Bool) : Bool :=
  policies && majorIssues && funding && developmentOutline

theorem development_outline_required (policies majorIssues funding : Bool) :
    fulfillsProtectionCoordinationDuties policies majorIssues funding false = false := by
  simp [fulfillsProtectionCoordinationDuties]

example : fulfillsProtectionCoordinationDuties true true true true = true := rfl
example : fulfillsProtectionCoordinationDuties true true true false = false := rfl
example : fulfillsProtectionCoordinationDuties true false true true = false := rfl

/- 原文
第十五条　浙东唐诗之路文化资源名录需要调整的，按照本条例第十四条规定程序执行。
-/

/- 资源名录调整对第十四条程序的引用。需要调整时必须依第十四条程序执行，以独立参数表示是否履行该程序 -/
def satisfiesAdjustmentProcedure
    (adjustmentNeeded articleFourteenProcedureFollowed : Bool) : Bool :=
  !adjustmentNeeded || articleFourteenProcedureFollowed

theorem no_procedure_only_without_adjustment (adjustmentNeeded : Bool) :
    satisfiesAdjustmentProcedure adjustmentNeeded false = !adjustmentNeeded := by
  simp [satisfiesAdjustmentProcedure]

example : satisfiesAdjustmentProcedure true true = true := rfl
example : satisfiesAdjustmentProcedure true false = false := rfl
example : satisfiesAdjustmentProcedure false false = true := rfl

end LocalLaw.«浙江省».«台州市».«台州市浙东唐诗之路文化资源保护和利用条例»
