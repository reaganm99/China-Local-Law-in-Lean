import Std

/- 《朝阳市城市供热条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2024-12-07，施行日 2024-12-07
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市城市供热条例»

/- 原文
第十三条　供热单位依法取得供热经营许可证后，方可从事供热经营活动。
供热单位应当按照供热经营许可证规定的范围供热，不得擅自变更供热区域、供热范围，不得擅自转让供热经营许可证。
-/

/- 供热经营的许可证限制。核对许可证取得、按许可范围供热及未经授权转让许可证的限制。 -/
def heatingOperationComplies (licensed withinScope unauthorizedTransfer : Bool) : Bool :=
  licensed && withinScope && !unauthorizedTransfer

theorem heatingOperationNeedsLicense (withinScope unauthorizedTransfer : Bool) :
    heatingOperationComplies false withinScope unauthorizedTransfer = false := by
  simp [heatingOperationComplies]

example : heatingOperationComplies true true false = true := by decide
example : heatingOperationComplies true true true = false := by decide

/- 原文
第十七条　在供热期内，除不可抗力和热用户的原因外，供热单位应当保证住宅热用户的卧室、起居室（厅）温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。
-/

/- 住宅供热期内室温及例外。以供热期和法定例外决定住宅温度义务是否触发。温度以十分之一摄氏度记录，分别核对卧室、起居室和其他部位。 -/
def residentialTemperatureComplies
    (heatingSeason forceMajeure userCause : Bool)
    (bedroom livingRoom : Int) (otherAreasMeetDesign : Bool) : Bool :=
  !(heatingSeason && !forceMajeure && !userCause) ||
    (decide (180 ≤ bedroom) && decide (180 ≤ livingRoom) && otherAreasMeetDesign)

theorem heatingTemperatureAcceptsThreshold :
    residentialTemperatureComplies true false false 180 180 true = true := by decide

example : residentialTemperatureComplies true true false 179 179 false = true := by decide
example : residentialTemperatureComplies true false false 179 180 true = false := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市城市供热条例»
