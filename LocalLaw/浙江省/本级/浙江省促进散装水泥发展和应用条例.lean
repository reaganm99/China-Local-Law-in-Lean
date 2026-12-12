import Std

/- 《浙江省促进散装水泥发展和应用条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省促进散装水泥发展和应用条例»

/- 原文
第十九条　城市城区、县城区、开发区和有条件的镇建成区限期禁止建设工程现场搅拌混凝土、砂浆。市、县散装水泥主管部门应当会同有关部门，按照国家和省有关规定，结合本地具体情况，提出禁止现场搅拌混凝土、砂浆的具体区域和起始日期，报本级人民政府批准后实施，并向社会公告。
禁止现场搅拌混凝土、砂浆区域外的交通、能源、水利、港口等建设工程以及政府投资的建设工程，具备条件的，应当使用预拌混凝土和预拌砂浆。
-/

/- 第二款。位于禁搅区域外且具备条件的列举行业工程或者政府投资工程，须使用预拌混凝土和预拌砂浆。 -/
def requiresReadyMix (outsideBanZone hasConditions coveredSector governmentFunded : Bool) : Bool :=
  outsideBanZone && hasConditions && (coveredSector || governmentFunded)

theorem governmentProjectMustUseReadyMix (coveredSector : Bool) :
    requiresReadyMix true true coveredSector true = true := by
  cases coveredSector <;> decide

example : requiresReadyMix true true true false = true := by decide
example : requiresReadyMix true false true true = false := by decide
example : requiresReadyMix false true true true = false := by decide

/- 原文
第二十条　禁止现场搅拌混凝土、砂浆的建设工程，建设、设计和施工单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求编制概算、预算。
前款规定的建设工程实行招标投标的，建设单位应当将使用散装水泥、预拌混凝土和预拌砂浆的要求列入招标文件。
-/

/- 第一款和第二款的义务触发条件。禁止现场搅拌的建设工程触发概算、预算要求，实行招标投标时另触发招标文件要求。 -/
def requiresMaterialsInBudget (siteMixingProhibited : Bool) : Bool :=
  siteMixingProhibited

def requiresMaterialsInTender (siteMixingProhibited usesTendering : Bool) : Bool :=
  siteMixingProhibited && usesTendering

theorem tenderDutyImpliesBudgetDuty (siteMixingProhibited usesTendering : Bool)
    (triggered : requiresMaterialsInTender siteMixingProhibited usesTendering = true) :
    requiresMaterialsInBudget siteMixingProhibited = true := by
  cases siteMixingProhibited <;> simp [requiresMaterialsInTender, requiresMaterialsInBudget] at *

example : requiresMaterialsInTender true true = true := by decide
example : requiresMaterialsInTender true false = false := by decide
example : requiresMaterialsInTender false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省促进散装水泥发展和应用条例»
