import Std

/- 《鄂尔多斯市智能网联汽车发展促进条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市智能网联汽车发展促进条例»

/- 原文
第三十一条　智能网联汽车以及功能型无人车的应用主体申请增加应用车辆符合以下条件的，由工业和信息化主管部门对安全性自我声明进行确认：
（一）拟增加车辆的车型、自动驾驶系统以及系统配置与已经在本市应用的车辆完全一致；
（二）在本市已经应用的车辆未发生交通违法行为和因车辆原因造成安全事故。
-/

/- 增加应用车辆。车型、系统及配置须与本市已应用车辆完全一致，已应用车辆须无交通违法和车辆原因安全事故。 -/
def confirmationEligible (sameModel sameSystem sameConfiguration trafficViolation vehicleCausedAccident : Bool) : Bool :=
  sameModel && sameSystem && sameConfiguration && !trafficViolation && !vehicleCausedAccident

theorem vehicleAccidentBlocksConfirmation (model system configuration violation : Bool) :
    confirmationEligible model system configuration violation true = false := by
  simp [confirmationEligible]

example : confirmationEligible true true true false false = true := by decide
example : confirmationEligible true true false false false = false := by decide

/- 原文
第四十六条　智能网联汽车以及功能型无人车的车载设备、路侧设备、监管平台等记录的车辆运行状态和周边环境的客观信息，可以作为认定交通事故责任的依据。
-/

/- 交通事故责任认定。对车载设备、路侧设备、监管平台所记录的客观车辆运行状态和周边环境信息，建模其作为认定依据的资格。 -/
inductive RecordingSource where
  | onboard | roadside | platform | other
  deriving DecidableEq

inductive RecordedSubject where
  | operation | surroundings | other
  deriving DecidableEq

def coveredAccidentEvidence (source : RecordingSource) (subject : RecordedSubject)
    (objective : Bool) : Bool :=
  (source != .other) && (subject != .other) && objective

theorem platformEnvironmentRequiresObjectivity (objective : Bool) :
    coveredAccidentEvidence .platform .surroundings objective = objective := by
  cases objective <;> decide

example : coveredAccidentEvidence .roadside .operation true = true := by decide
example : coveredAccidentEvidence .platform .surroundings false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市智能网联汽车发展促进条例»
