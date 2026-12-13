import Std

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
山西省人民代表大会常务委员会 · 索引公布日 1990-02-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国集会游行示威法》办法»

/- 原文
第五条　在本省境内举行集会、游行、示威，除法律规定不需要申请的以外，必须依法向公安机关提出申请并获得许可。
-/

/- 本省境内活动的申请许可义务。法律免于申请的情形适用例外，其余情形同时要求依法申请与获得许可 -/
def applicationRequirementMet (exempt applied authorized : Bool) : Bool :=
  exempt || (applied && authorized)

theorem permissionAloneDoesNotSuffice :
    applicationRequirementMet false false true = false := by decide

example : applicationRequirementMet true false false = true := by decide
example : applicationRequirementMet false true false = false := by decide
example : applicationRequirementMet false true true = true := by decide

/- 原文
第十一条　申请举行集会、游行、示威要求解决具体问题的，公安机关可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
有关机关或者单位，对申请举行集会、游行、示威要求解决的具体问题，应当认真负责地协商解决或者作出负责的答复，不得推诿、拖延，并应在推迟日期的三日前将协商结果报告公安机关。
-/

/- 协商结果报告期限。按推迟日期前的剩余日数记录是否达到至少三日的要求 -/
def timelyConsultationReport (daysBeforePostponedDate : Nat) : Bool :=
  decide (3 ≤ daysBeforePostponedDate)

theorem threeDaysMeetsReportingDeadline :
    timelyConsultationReport 3 = true := by decide

example : timelyConsultationReport 6 = true := by decide
example : timelyConsultationReport 2 = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国集会游行示威法》办法»
