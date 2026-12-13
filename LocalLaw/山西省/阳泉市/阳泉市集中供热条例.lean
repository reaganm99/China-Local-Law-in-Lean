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


/- 《阳泉市集中供热条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2020-04-13，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市集中供热条例».Extra5

/- 原文
第五条　[城乡集中供热专项规划由市、县供热行政主管部门会同发展和改革、]{.mark}工业和信息化、[规划和自然资源、生态环境、住房和城乡建设等有关部门共同编制，经批准后组织实施。]{.mark}
-/

/- 专项规划的编制与实施。市县供热主管部门会同列举部门共同编制，批准后组织实施。 -/
def planMayBeImplemented (heatAuthority jointDepartments approved : Bool) : Bool :=
  heatAuthority && jointDepartments && approved
theorem noImplementationBeforeApproval (a b : Bool) :
    planMayBeImplemented a b false = false := by cases a <;> cases b <;> rfl
example : planMayBeImplemented true true true = true := rfl
example : planMayBeImplemented true false true = false := rfl

/- 原文
第二十四条　未经供热企业同意，热用户不得有下列影响供热设施正常运行的行为:
1.  室内装修或者其他设施严重遮挡散热器；
2.  私自锁闭楼道、管道井等公共区域，阻碍供热企业工作人员检查、维护、抢修供热设施；
（三）私自增设散热器、供热管道热交换装置，私自扩大用热面积或者私接入网；
（四）私自排放或者取用供热用水；
（五）私自改变采暖方式和用热性质；
（六）其他影响供热设施正常运行的行为。
-/

/- 热用户的行为限制。未经供热企业同意时，列举的妨碍、改变等行为及其他影响正常运行的行为受到禁止。 -/
inductive Article24Case where
  | obstructRadiator
  | lockSharedAccess
  | unauthorizedNetworkChanges
  | takeHeatingWater
  | alterUse
  | other
def heatingUserProhibited (c : Article24Case) (consent otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .obstructRadiator => true
    | .lockSharedAccess => true
    | .unauthorizedNetworkChanges => true
    | .takeHeatingWater => true
    | .alterUse => true
    | .other => otherQualifies
  !consent && listed
theorem heatingUserProhibitedListed : heatingUserProhibited .obstructRadiator false false = true := rfl
example : heatingUserProhibited .alterUse false false = true := rfl
example : heatingUserProhibited .other false false = false := rfl

/- 原文
第三十条　有下列情形之一，供热企业不承担室内温度不达标准责任，不予退还热费：
1.  热用户违反本条例第十七条第二款规定，危害、损毁供热设施的；
2.  热用户违反本条例第二十四条规定，影响供热设施正常运行的；
3.  其他不可抗力因素。
-/

/- 室温不达标责任与热费。用户违反指定条款并危害或影响设施，或者遇不可抗力时，该条免除供热企业责任且不退费。 -/
inductive Article30Case where
  | damageUnder17
  | disruptionUnder24
  | forceMajeure
  | other
def heatLiabilityAndRefundException (c : Article30Case) : Bool :=
  let listed := match c with
    | .damageUnder17 => true
    | .disruptionUnder24 => true
    | .forceMajeure => true
    | .other => false
  listed
theorem heatLiabilityAndRefundExceptionListed : heatLiabilityAndRefundException .damageUnder17 = true := rfl
example : heatLiabilityAndRefundException .forceMajeure = true := rfl
example : heatLiabilityAndRefundException .other = false := rfl

/- 原文
第三十九条　本条例中下列用语的含义:
1.  两部制热价，指的是热价由基本热价和计量热价两部分构成。基本热价，也就是供暖基础费，基本热价=现行建筑面积热价×规定的基本热价比例；计量热价，根据热用量收取，计量热价=（现行建筑面积热价×规定的计量热价比例）÷单位面积耗热量。分户计量用户需要交纳的取暖费用=基本热费＋计量热费=基本热价×供热面积＋计量热价×热表读数；
2.  建筑围护结构，指的是围合建筑空间四周的墙体、门、窗等，构成建筑空间,抵御环境不利影响的构件(也包括某些配件)。
-/

/- 两部制热价和建筑围护结构。按面积计基础费、按热表读数计计量费，围护结构包括围合且抵御环境影响的构件及相关配件。 -/
def meteredHeatingChargeDenominator (ratioScale unitHeat : Nat) : Nat :=
  ratioScale * unitHeat

-- The charge is the numerator divided by meteredHeatingChargeDenominator.
def meteredHeatingChargeNumerator (areaRate basicRatio meterRatio unitHeat area reading : Nat) : Nat :=
  areaRate * basicRatio * area * unitHeat + areaRate * meterRatio * reading
def buildingEnvelopeComponent (enclosesAndProtects associatedAccessory : Bool) : Bool :=
  enclosesAndProtects || associatedAccessory
theorem zeroMeterReadingCharge :
    meteredHeatingChargeNumerator 20 1 1 2 10 0 = 100 * meteredHeatingChargeDenominator 2 2 := by decide
example : meteredHeatingChargeNumerator 20 1 1 2 10 6 = 130 * meteredHeatingChargeDenominator 2 2 := by decide
example : buildingEnvelopeComponent false false = false := rfl

end LocalLaw.«山西省».«阳泉市».«阳泉市集中供热条例».Extra5
