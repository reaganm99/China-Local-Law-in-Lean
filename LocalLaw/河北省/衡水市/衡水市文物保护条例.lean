import Std

/- 《衡水市文物保护条例》
衡水市人民代表大会常务委员会 · 索引公布日 2021-10-19，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市文物保护条例»

/- 原文
第十三条　市、县（市、区）人民政府及其有关部门履行下列职责时，涉及不可移动文物的，应当征询同级人民政府文物行政主管部门的意见：
（一）组织编制国土空间规划；
（二）确定旧城区、棚户区改造范围；
（三）征收国有土地上的房屋；
（四）进行土地储备、出让；
（五）法律、法规规定的其他情况。
-/

/- 涉及不可移动文物的行政职责。履行列举或依法规定的职责时，涉及不可移动文物的，应征询同级文物行政主管部门意见 -/
inductive AdministrativeDuty where
  | spatialPlanning | renovationBoundary | stateLandHouseExpropriation
  | landReserveOrTransfer | other

def consultHeritageAuthority (duty : AdministrativeDuty)
    (otherStatutoryCase involvesImmovableRelic : Bool) : Bool :=
  involvesImmovableRelic && (match duty with
    | .other => otherStatutoryCase
    | _ => true)

theorem consultation_of_covered_duty_with_relic (duty : AdministrativeDuty) :
    consultHeritageAuthority duty true true = true := by
  cases duty <;> rfl

example : consultHeritageAuthority .renovationBoundary false true = true := rfl
example : consultHeritageAuthority .spatialPlanning false false = false := rfl
example : consultHeritageAuthority .other false true = false := rfl

/- 原文
第十八条　不可移动文物已经全部毁坏的，应当实施遗址保护，不得在原址重建。但是，因特殊情况需要在原址重建的，由省人民政府文物行政主管部门报省人民政府批准；全国重点文物保护单位需要在原址重建的，由省人民政府报国务院批准。
-/

/- 全部毁坏的不可移动文物原址重建。全部毁坏的不可移动文物应实施遗址保护；特殊情况需要原址重建时，按是否为全国重点文物保护单位区分审批机关 -/
inductive ReconstructionRoute where
  | outsideArticle | prohibited | provincialGovernment | stateCouncil
  deriving DecidableEq

def reconstructionRoute
    (destroyedEntirely exceptionalNeed nationallyProtected : Bool) : ReconstructionRoute :=
  if !destroyedEntirely then .outsideArticle
  else if !exceptionalNeed then .prohibited
  else if nationallyProtected then .stateCouncil else .provincialGovernment

theorem national_reconstruction_requires_state_council (exceptionalNeed : Bool) :
    reconstructionRoute true exceptionalNeed true = .stateCouncil ↔
      exceptionalNeed = true := by
  cases exceptionalNeed <;> decide

example : reconstructionRoute true true false = .provincialGovernment := rfl
example : reconstructionRoute true false true = .prohibited := rfl
example : reconstructionRoute false true true = .outsideArticle := rfl

end LocalLaw.«河北省».«衡水市».«衡水市文物保护条例»
