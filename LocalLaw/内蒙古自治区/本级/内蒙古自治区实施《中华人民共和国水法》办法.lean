import Std

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国水法》办法»

/- 原文
第十六条　开发利用地表水，应当维持江河的合理流量和湖泊、水库的合理水位，维护水体的自然净化能力，防止对生态环境造成破坏。
-/

/- 地表水开发利用的生态义务。开发利用地表水时，同时适用合理流量、合理水位、自然净化能力和防止生态破坏要求 -/
def surfaceWaterDutiesMet (reasonableFlow reasonableLevels naturalPurification preventsDamage : Bool) :
    Bool :=
  reasonableFlow && reasonableLevels && naturalPurification && preventsDamage

theorem missingFlowPreventsCompliance (levels purification protection : Bool) :
    surfaceWaterDutiesMet false levels purification protection = false := rfl

example : surfaceWaterDutiesMet true true true true = true := rfl
example : surfaceWaterDutiesMet true true false true = false := rfl

/- 原文
第十八条　开采矿藏或者建设地下工程必须疏干排水的，建设或者生产单位应当采取回灌补源及回收利用措施。因疏干排水导致地下水位下降、水源枯竭或者地面塌陷，给他人生活和生产造成损失的，由建设或者生产单位依法给予补偿。
-/

/- 疏干排水造成损失的补偿。因疏干排水发生地下水位下降、水源枯竭或地面塌陷，并给他人生活和生产造成损失时，由建设或生产单位依法补偿 -/
def drainageCompensationTriggered
    (drainageCausedLevelDrop drainageCausedDepletion drainageCausedSubsidence
      resultingLossToOthers : Bool) : Bool :=
  resultingLossToOthers &&
    (drainageCausedLevelDrop || drainageCausedDepletion || drainageCausedSubsidence)

theorem noLossNoCompensationTrigger (levelDrop depletion subsidence : Bool) :
    drainageCompensationTriggered levelDrop depletion subsidence false = false := rfl

example : drainageCompensationTriggered false false true true = true := rfl
example : drainageCompensationTriggered false false false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国水法》办法»
