import Std

/- 《兰州市气象灾害防御条例》
兰州市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市气象灾害防御条例»

/- 原文
第四十一条　实施人工影响天气作业使用的炮弹、火箭弹，应当按照有关法律法规和国家有关规定由当地人民武装部协助运输、存储和管理。
-/

/- 依法定规则提供属地机关协助。人工影响天气活动涉及本条管理对象时，由当地人民武装部按规定提供管理协助 -/
def weatherOperationAdministrativeAssistance (weatherModificationActivity coveredRegulatedItems localArmedForcesDepartment statutoryManagementAssistance : Bool) : Bool :=
  weatherModificationActivity && coveredRegulatedItems && localArmedForcesDepartment && statutoryManagementAssistance

theorem weatherOperationAdministrativeAssistanceBoundary :
    weatherOperationAdministrativeAssistance true true true true = true ∧ weatherOperationAdministrativeAssistance true true true false = false := by decide

example : weatherOperationAdministrativeAssistance true true true true = true := by decide
example : weatherOperationAdministrativeAssistance true true true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市气象灾害防御条例»
