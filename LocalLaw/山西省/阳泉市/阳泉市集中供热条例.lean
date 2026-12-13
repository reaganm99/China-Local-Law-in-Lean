import Std

/- 《阳泉市集中供热条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2020-04-13，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市集中供热条例»

/- 原文
第八条　集中供热工程竣工验收时，建设单位应当通知供热行政主管部门参加；在验收合格之日起十五日内，建设单位应当将集中供热工程竣工验收资料等有关档案，报住房和城乡建设行政主管部门备案。
集中供热工程未经验收或者验收不合格的[，不得]{.mark}交付[使用。]{.mark}
-/

/- 竣工验收档案备案。验收合格后十五日内报住房和城乡建设行政主管部门备案。 -/
def filingWithinTime (passed : Bool) (daysAfterAcceptance : Nat) : Bool :=
  passed && decide (daysAfterAcceptance ≤ 15)

theorem filingOnDayFifteen : filingWithinTime true 15 = true := by decide

example : filingWithinTime true 14 = true := by decide
example : filingWithinTime true 16 = false := by decide
example : filingWithinTime false 2 = false := by decide

/- 原文
第二十条　供热期内除不可抗力因素或者用户责任影响正常供热外，供热企业应当保证居民热用户的卧室、起居室内的温度全天不低于十八摄氏度。
非居民热用户的室内温度标准，由供用热双方合同约定。
-/

/- 居民热用户温度要求。供热期内且正常供热未受不可抗力或用户责任影响时，卧室、起居室全天均须至少十八摄氏度。 -/
def violatesRoomTemperatureFloor (heatingSeason forceMajeureImpact userFaultImpact : Bool)
    (bedroomMin livingRoomMin : Int) : Bool :=
  heatingSeason && !forceMajeureImpact && !userFaultImpact &&
    (decide (bedroomMin < 18) || decide (livingRoomMin < 18))

theorem bothRoomsAtThreshold :
    violatesRoomTemperatureFloor true false false 18 18 = false := by decide

example : violatesRoomTemperatureFloor true false false 18 17 = true := by decide
example : violatesRoomTemperatureFloor true true false 17 18 = false := by decide
example : violatesRoomTemperatureFloor true false true 17 18 = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市集中供热条例»
