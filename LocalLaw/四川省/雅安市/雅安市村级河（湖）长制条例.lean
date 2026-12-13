import Std

/- 《雅安市村级河（湖）长制条例》
雅安市人民代表大会常务委员会 · 索引公布日 2019-09-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市村级河（湖）长制条例»

/- 原文
第三条　雅安市行政区域内全面设立村级河（湖）长，协助乡（镇）人民政府或者街道办事处开展水环境保护和治理等工作。
-/

/- 设立职责及协助对象。市内设立村级河湖长，协助乡镇人民政府或街道办事处 -/
inductive RiverAssistanceRecipient where
  | townshipGovernment | subdistrictOffice | other

def villageChiefAssistanceRequired (inYaan : Bool) : RiverAssistanceRecipient → Bool
  | .townshipGovernment | .subdistrictOffice => inYaan
  | .other => false

theorem bothLocalRecipientsListed :
    villageChiefAssistanceRequired true .townshipGovernment = true ∧
    villageChiefAssistanceRequired true .subdistrictOffice = true := ⟨rfl, rfl⟩
example : villageChiefAssistanceRequired true .other = false := rfl
example : villageChiefAssistanceRequired false .subdistrictOffice = false := rfl

/- 原文
第八条　有下列情形之一的，不得选用为村级河（湖）长：
无民事行为能力或者限制民事行为能力的；
（二）因为客观原因无法履行村级河（湖）长义务的。
-/

/- 选用排除情形。民事行为能力欠缺或有客观原因无法履职的，不得选用 -/
def chiefAppointmentBarred (lacksFullCivilCapacity objectivelyCannotPerform : Bool) : Bool :=
  lacksFullCivilCapacity || objectivelyCannotPerform

theorem objectiveInabilityBarsAppointment (lacksFullCivilCapacity : Bool) :
    chiefAppointmentBarred lacksFullCivilCapacity true = true := by
  cases lacksFullCivilCapacity <;> rfl
example : chiefAppointmentBarred true false = true := rfl
example : chiefAppointmentBarred false false = false := rfl

/- 原文
第二十八条　市、县（区）人民政府相关主管部门、乡（镇）人民政府、街道办事处和市、县、乡级河长制办公室对村级河（湖）长报告事项，未依法履行处理职责的，由有权机关对其直接负责的主管人员和其他责任人员给予通报批评，造成严重后果的，依法给予处理。
-/

/- 报告事项处理失职。负有法定处理职责的列明机关失职时，有权机关对责任人员通报批评，造成严重后果的还应依法处理 -/
def reportHandlingResponses (listedBody failedLawfulDuty seriousConsequences : Bool) : Bool × Bool :=
  let neglect := listedBody && failedLawfulDuty
  (neglect, neglect && seriousConsequences)

theorem criticismDoesNotRequireSeriousConsequences (serious : Bool) :
    (reportHandlingResponses true true serious).1 = true := rfl
example : reportHandlingResponses true true true = (true, true) := rfl
example : reportHandlingResponses true true false = (true, false) := rfl
example : reportHandlingResponses true false true = (false, false) := rfl

end LocalLaw.«四川省».«雅安市».«雅安市村级河（湖）长制条例»


/- 《雅安市村级河（湖）长制条例》
雅安市人民代表大会常务委员会 · 索引公布日 2019-09-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市村级河（湖）长制条例».Extra11

/- 原文
第十一条　村级河（湖）长在村（社区）居住的公民中开展水环境保护的宣传教育，对水域环境进行日常巡查，监督落实水环境保护措施，劝阻违法行为，及时报告相关情况。
-/

/- 全文。村级河湖长履行宣传、巡查、监督、劝阻以及及时报告。 -/
def villageWaterStewardDuties11 (villageRiverLakeChief educatesResidents patrols overseesProtection discouragesViolations reportsTimely : Bool) : Bool := villageRiverLakeChief && educatesResidents && patrols && overseesProtection && discouragesViolations && reportsTimely
theorem villageWaterStewardDuties11Positive : villageWaterStewardDuties11 true true true true true true = true := rfl
example : villageWaterStewardDuties11 true true true true true true = true := rfl
example : villageWaterStewardDuties11 true true true true true false = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市村级河（湖）长制条例».Extra11
