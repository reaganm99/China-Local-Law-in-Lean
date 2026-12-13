import Std

/- 《辽宁省地下水资源保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省地下水资源保护条例»

/- 原文
第二十六条　取用地下水的单位和个人未按照规定的期限封闭地下水取水工程的，由水行政主管部门依法封闭，封闭费用由取水人承担。
-/

/- 地下水取水工程逾期未封闭。负有按期封闭义务的取水人未按期封闭时，由水行政主管部门依法封闭，费用由取水人承担 -/
def authorityClosureAndUserCosts (closureRequired closedOnTime : Bool) : Bool × Bool :=
  let missedDeadline := closureRequired && !closedOnTime
  (missedDeadline, missedDeadline)

theorem missedClosureDeadlineTriggersAuthorityClosureAndUserCosts :
    authorityClosureAndUserCosts true false = (true, true) := by decide

example : (authorityClosureAndUserCosts true false).2 = true := by decide
example : authorityClosureAndUserCosts true true = (false, false) := by decide

/- 原文
第二十九条　未安装取水计量设施或者取水计量设施不能正常运行的，由水行政主管部门责令限期安装或者修复；情节严重的，吊销取水许可证。
-/

/- 地下水取水计量设施的行政处理。未安装计量设施则责令限期安装，已安装但不能正常运行则责令限期修复。上述违法情节严重的吊销许可证 -/
def meterRemedies (installed functioning serious : Bool) : Bool × Bool × Bool :=
  (!installed, installed && !functioning, (!installed || !functioning) && serious)

theorem seriousMeterMalfunctionTriggersRepairOrderAndRevocation :
    meterRemedies true false true = (false, true, true) := by decide

example : meterRemedies false false false = (true, false, false) := by decide
example : meterRemedies true true false = (false, false, false) := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省地下水资源保护条例»
