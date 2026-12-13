import Std

/- 《汉中市汉江水质保护条例》
汉中市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市汉江水质保护条例»

/- 原文
第三条　汉江流域水质保护坚持生态优先、绿色发展、预防为主、系统治理、区域协作、公众参与、损害担责的原则。
-/

/- 汉江流域水质保护原则。同时纳入生态优先、绿色发展、预防为主、系统治理、区域协作、公众参与和损害担责 -/
def hanWaterPrinciples (ecology green prevention integrated regional publicParticipation accountability : Bool) : Bool :=
  ecology && green && prevention && integrated && regional && publicParticipation && accountability
theorem hanWaterPrinciplesRejectsMissingAccountability (ecology green prevention integrated regional publicParticipation : Bool) :
    hanWaterPrinciples ecology green prevention integrated regional publicParticipation false = false := by
  simp [hanWaterPrinciples]
example : hanWaterPrinciples true true true true true true true = true := by decide
example : hanWaterPrinciples true true true true true true false = false := by decide

/- 原文
第七条　汉江流域实行河湖长制，分级分段组织领导水资源保护、水污染防治、水域岸线管理、水环境治理等工作。
-/

/- 河湖长制组织方式。组织领导水资源保护、水污染防治、水域岸线管理和水环境治理时实行分级分段 -/
def riverChiefOrganization (graded segmented : Bool) : Bool :=
  graded && segmented
theorem riverChiefOrganizationRejectsMissingSegmented (graded : Bool) :
    riverChiefOrganization graded false = false := by
  simp [riverChiefOrganization]
example : riverChiefOrganization true true = true := by decide
example : riverChiefOrganization true false = false := by decide

/- 原文
第四十条　本市人民政府与安康市人民政府协商确定跨界区域河道汛期漂浮物联动打捞方案，明确清理责任、清理时间、范围、费用承担等事项。
-/

/- 跨界汛期漂浮物联动打捞方案。由两市政府协商确定并明确清理责任、时间、范围和费用承担 -/
def jointSalvagePlan (agreed duties time range costs : Bool) : Bool :=
  agreed && duties && time && range && costs
theorem jointSalvagePlanRejectsMissingCosts (agreed duties time range : Bool) :
    jointSalvagePlan agreed duties time range false = false := by
  simp [jointSalvagePlan]
example : jointSalvagePlan true true true true true = true := by decide
example : jointSalvagePlan true true true true false = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市汉江水质保护条例»
