import Std

/- 《金华市文明行为促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-08-12
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
-/

namespace LocalLaw.«浙江省».«金华市».«金华市文明行为促进条例»

/- 原文
第十六条　文明就餐，在餐饮服务机构就餐时，两人以上倡导使用公筷公勺或者分餐。餐饮服务机构应当配备公筷公勺或者提供分餐服务。
-/

/- 第二句，餐饮服务机构义务。餐饮服务机构须配备公筷公勺或者提供分餐服务 -/
def meetsDiningServiceDuty (publicChopsticks publicSpoons separatePortions : Bool) : Bool :=
  (publicChopsticks && publicSpoons) || separatePortions

theorem separatePortionsSatisfyDiningDuty (publicChopsticks publicSpoons : Bool) :
    meetsDiningServiceDuty publicChopsticks publicSpoons true = true := by
  simp [meetsDiningServiceDuty]

example : meetsDiningServiceDuty true true false = true := by decide
example : meetsDiningServiceDuty true false false = false := by decide
example : meetsDiningServiceDuty false true false = false := by decide

/- 原文
第三十八条　本条例规定市、县（市、区）人民政府及有关部门、单位建立健全相关制度、机制或者制定具体实施办法的，应当自本条例施行之日起六个月内制定。
-/

/- 条例规定的制度、机制或实施办法的制定期限。对条例规定的制定事项，以施行日起六个月的届满日为截止日 -/
def meetsFormulationDeadline (requiredByRegulation : Bool)
    (formulationDay sixMonthDeadlineDay : Nat) : Bool :=
  !requiredByRegulation || decide (formulationDay ≤ sixMonthDeadlineDay)

theorem coveredMeasureAfterDeadlineFails (formulationDay sixMonthDeadlineDay : Nat)
    (late : sixMonthDeadlineDay < formulationDay) :
    meetsFormulationDeadline true formulationDay sixMonthDeadlineDay = false := by
  simp [meetsFormulationDeadline, Nat.not_le_of_lt late]

example : meetsFormulationDeadline true 150 151 = true := by decide
example : meetsFormulationDeadline true 151 151 = true := by decide
example : meetsFormulationDeadline true 152 151 = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市文明行为促进条例»


/- 《金华市文明行为促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-08-12
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
-/

namespace LocalLaw.«浙江省».«金华市».«金华市文明行为促进条例».Extra10

/- 原文
第十条　公民应当遵守下列公共卫生文明行为规范：
（一）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（二）配合疾病预防控制机构、医疗机构有关传染病的调查、检验、采集样本、隔离治疗等预防、控制措施，如实提供有关情况；
（三）不在公共交通工具、室内公共场所和其他禁止吸烟的公共场所内吸烟，在非禁止吸烟场所吸烟时合理避开他人；
（四）不随地吐痰、便溺，不乱倒垃圾、污水、粪便；
（五）文明如厕，即时冲刷，保持清洁；
（六）不向水体、河道及沿岸等丢弃或者堆放废弃物；
（七）不乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、食物残渣、塑料袋等废弃物。
-/

/- 第（三）至（七）项。公民应遵守禁烟及公共环境卫生文明规范，禁止向水体、河道及其沿岸丢弃或堆放废弃物。 -/
def smokingBreach10 (citizen smoking transit indoorPublic otherSmokeFree avoidedOthers : Bool) : Bool :=
  citizen && smoking && (transit || indoorPublic || otherSmokeFree || !avoidedOthers)

def sanitationBreach10
    (citizen spitting publicExcretion wrongfulDumping uncleanToilet riverWaste litter : Bool) : Bool :=
  citizen && (spitting || publicExcretion || wrongfulDumping || uncleanToilet || riverWaste || litter)

theorem publicTransitSmokingBreach10 : smokingBreach10 true true true false false true = true := rfl
example : smokingBreach10 true true false false false false = true := rfl
example : smokingBreach10 true true false false false true = false := rfl
example : sanitationBreach10 true false false false false true false = true := rfl
example : sanitationBreach10 true false false false false false false = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市文明行为促进条例».Extra10
