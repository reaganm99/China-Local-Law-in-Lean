import Std

/- 《崇左市农村留守儿童关爱保护条例》
崇左市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市农村留守儿童关爱保护条例»

/- 原文
第十五条　农村留守儿童的父母应当对农村留守儿童进行预防犯罪教育，发现农村留守儿童心理或者行为异常的，应当及时了解情况并引导和劝诫，不得拒绝或者怠于履行监护职责。
-/

/- 父母教育与监护义务。开展预防犯罪教育，发现心理或行为异常时及时了解并引导劝诫，履行监护职责。 -/
def parentalDuties (education psychological behavioral inquiry guidance admonition guardianship : Bool) : Bool := education && (!(psychological || behavioral) || (inquiry && guidance && admonition)) && guardianship
theorem parentalDutiesRule (e i g a k : Bool) : parentalDuties e false false i g a k = (e && k) := by simp [parentalDuties]
example : parentalDuties true true false true true true true = true := by decide
example : parentalDuties true false true true false true true = false := by decide

/- 原文
第二十七条　倡导邻里互助，鼓励有意愿、负责任的家庭采取相互照料、临时照护的方式，关心照护农村留守儿童。
-/

/- 邻里互助。鼓励有意愿且负责任的家庭相互照料或临时照护农村留守儿童。 -/
def encouragedCare (willing responsible mutualCare temporary : Bool) : Bool := willing && responsible && (mutualCare || temporary)
theorem encouragedCareRule (r m t : Bool) : encouragedCare false r m t = false := by simp [encouragedCare]
example : encouragedCare true true false true = true := by decide
example : encouragedCare true false true true = false := by decide

/- 原文
第二十九条　公安机关、人民检察院、人民法院、司法行政部门以及社会团体，对需要法律援助或者司法救助的农村留守儿童，依法为其提供法律援助或者司法救助。
-/

/- 法律援助或司法救助。列明机关或社会团体依法向有相应需要的农村留守儿童提供法律援助或司法救助。 -/
def childAssistance (coveredBody leftBehind legalNeed judicialNeed : Bool) : Bool := coveredBody && leftBehind && (legalNeed || judicialNeed)
theorem childAssistanceRule (b : Bool) : childAssistance b true false false = false := by simp [childAssistance]
example : childAssistance true true false true = true := by decide
example : childAssistance true false true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市农村留守儿童关爱保护条例»
