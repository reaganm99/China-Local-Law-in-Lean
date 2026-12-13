import Std

/- 《铜仁市电动摩托车管理条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市电动摩托车管理条例»

/- 原文
第八条　电动摩托车应当经公安机关交通管理部门登记后，方可上道路行驶。
-/

/- 上道路行驶的登记前提。以公安机关交通管理部门完成登记为上道路行驶的必要条件 -/
def violatesRegistrationCondition (onRoad registeredByTrafficAuthority : Bool) : Bool :=
  onRoad && !registeredByTrafficAuthority

theorem unregisteredCannotRide :
    violatesRegistrationCondition true false = true := rfl

example : violatesRegistrationCondition true true = false := rfl
example : violatesRegistrationCondition false false = false := rfl

/- 原文
第十三条　公安机关交通管理部门对本条例实施后购买未经国家机动车产品主管部门许可生产的电动摩托车，不予登记。
-/

/- 禁止登记条件。条例实施后购买且未经国家机动车产品主管部门许可生产时不予登记 -/
def mustDenyRegistration (boughtAfterImplementation licensedProduction : Bool) : Bool :=
  boughtAfterImplementation && !licensedProduction

theorem postImplementationUnlicensed : mustDenyRegistration true false = true := rfl

example : mustDenyRegistration true true = false := rfl
example : mustDenyRegistration false false = false := rfl

/- 原文
第二十一条　公安机关交通管理部门及其交通管理人员对电动摩托车驾驶人情节轻微的道路交通违法行为，及时纠正，予以口头警告后放行。
-/

/- 轻微违法的处置顺序。对情节轻微的道路交通违法，按及时纠正、口头警告、放行的顺序检查处置记录 -/
inductive DispositionStep where
  | timelyCorrection | oralWarning | release
  deriving DecidableEq

def compliesWithMinorDisposition (minorViolation : Bool) (steps : List DispositionStep) : Prop :=
  minorViolation → steps = [.timelyCorrection, .oralWarning, .release]

theorem releaseAloneInsufficient :
    ¬ compliesWithMinorDisposition true [.release] := by
  unfold compliesWithMinorDisposition
  decide

example : compliesWithMinorDisposition true [.timelyCorrection, .oralWarning, .release] := by
  unfold compliesWithMinorDisposition
  decide
example : ¬ compliesWithMinorDisposition true [.oralWarning, .timelyCorrection, .release] := by
  unfold compliesWithMinorDisposition
  decide

/- 原文
第二十三条　违反本条例规定，未在规定期限内办理备案登记的，或者过渡期满后上道路行驶的，由公安机关交通管理部门暂扣电动摩托车，处以500元罚款。逾期不接受处理的，依法进行处理。
-/

/- 暂扣和罚款的触发条件。未按期备案或过渡期满后上道路行驶时，暂扣车辆并处五百元罚款 -/
def prescribedPenalty (missedFiling rodeAfterTransition : Bool) : Option (Bool × Nat) :=
  if missedFiling || rodeAfterTransition then some (true, 500) else none

theorem missedFilingTriggersPenalty (rode : Bool) :
    prescribedPenalty true rode = some (true, 500) := rfl

example : prescribedPenalty false true = some (true, 500) := rfl
example : prescribedPenalty false false = none := rfl

end LocalLaw.«贵州省».«铜仁市».«铜仁市电动摩托车管理条例»
