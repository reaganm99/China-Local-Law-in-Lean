import Std

/- 《葫芦岛市城市供热条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2021-04-12，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市城市供热条例»

/- 原文
第二十三条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）温度全天不低于十八摄氏度，其他部位的温度，应当符合设计规范标准要求。
非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。
-/

/- 第一款住宅卧室和起居室。供热期内，除不可抗力或用户原因外，住宅卧室和起居室全天温度不得低于十八摄氏度 -/
def residentialHeatingMinimumApplies (heatingPeriod forceMajeure userCause : Bool) : Bool :=
  heatingPeriod && !forceMajeure && !userCause

def meetsResidentialHeatingMinimum (heatingPeriod forceMajeure userCause : Bool)
    (dailyMinimumCelsius : Rat) : Bool :=
  !residentialHeatingMinimumApplies heatingPeriod forceMajeure userCause ||
    decide (18 ≤ dailyMinimumCelsius)

theorem residentialTemperatureBoundary :
    meetsResidentialHeatingMinimum true false false 18 = true := by decide

example : meetsResidentialHeatingMinimum true false false 17 = false := by decide
example : meetsResidentialHeatingMinimum true true false 17 = true := by decide
example : meetsResidentialHeatingMinimum true false true 17 = true := by decide

/- 原文
第三十八条　供热单位有下列情形之一，供热行政主管部门应当实施应急接管：
供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
（二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
（三）擅自停业或者歇业的；
（四）无故中断供热持续四十八小时，或者缩短供热运行期的；
（五）用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
（六）供热单位申请被接管的；
（七）其他严重影响供热公共利益的。
-/

/- 第三、四和六项。擅自停业或歇业、无故中断供热持续四十八小时、缩短运行期或单位申请被接管，均触发应急接管义务 -/
def takeoverRequiredBySelectedGrounds (unauthorizedClosure interruptionWithoutCause
    shortenedPeriod supplierApplication : Bool) (interruptionHours : Nat) : Bool :=
  unauthorizedClosure || (interruptionWithoutCause && decide (48 ≤ interruptionHours)) ||
    shortenedPeriod || supplierApplication

theorem interruptionAt48Hours :
    takeoverRequiredBySelectedGrounds false true false false 48 = true := by decide

example : takeoverRequiredBySelectedGrounds false false false true 0 = true := by decide
example : takeoverRequiredBySelectedGrounds false true false false 47 = false := by decide
example : takeoverRequiredBySelectedGrounds false false false false 48 = false := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市城市供热条例»
