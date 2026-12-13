import Std

/- 《乌鲁木齐市城市供水用水条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d675d45ec2bdb
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市供水用水条例»

/- 原文
第三十一条　水表发生故障无法抄表计量的，水费可按上一个缴费周期实际用水量或前二个缴费周期平均用水量计收。
-/

/- 故障水表用水计费备选估量。故障无法计量时，可按上期实际量或前两期平均量计收；以用水量的二倍表示并保留半单位 -/
inductive MeterEstimateMethod where
  | lastPeriodOnly | meanOfTwoPeriods

def estimatedWaterUseDoubled (unmeasurableMeterFailure : Bool) (method : MeterEstimateMethod)
    (lastUse previousUse : Nat) : Option Nat :=
  if !unmeasurableMeterFailure then none else
    match method with
    | .lastPeriodOnly => some (2 * lastUse)
    | .meanOfTwoPeriods => some (lastUse + previousUse)

theorem faultyWaterMeterAlternatives :
    estimatedWaterUseDoubled true .lastPeriodOnly 11 8 = some 22 ∧
    estimatedWaterUseDoubled true .meanOfTwoPeriods 11 8 = some 19 := by decide

example : estimatedWaterUseDoubled true .meanOfTwoPeriods 5 5 = some 10 := by decide
example : estimatedWaterUseDoubled false .lastPeriodOnly 11 8 = none := by decide

/- 原文
第三十九条　新建、改建、扩建的城市供水管道，在投入使用或者与城市公共供水管网系统连接前，应当进行清洗消毒并经检测合格后，方可投入使用。
-/

/- 新改扩建供水管道投用条件。投用或接通管网前须完成法定准备并经检测合格，方可投用 -/
def publicWaterPipeActivationAllowed (newOrAlteredOrExpanded prerequisitesDone testingPassed : Bool) : Bool :=
  newOrAlteredOrExpanded && prerequisitesDone && testingPassed

theorem publicWaterPipeActivationGate :
    publicWaterPipeActivationAllowed true true false = false := by decide

example : publicWaterPipeActivationAllowed true true true = true := by decide
example : publicWaterPipeActivationAllowed true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市供水用水条例»
