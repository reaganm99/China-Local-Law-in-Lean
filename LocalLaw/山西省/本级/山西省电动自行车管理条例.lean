import Std

/- 《山西省电动自行车管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-09-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
-/

namespace LocalLaw.«山西省».«本级».«山西省电动自行车管理条例»

/- 原文
第十四条　电动自行车上道路行驶，应当向设区的市、县（市、区）人民政府公安机关交通管理部门申请办理登记，并取得号牌。
号牌包括正式通行号牌和临时通行号牌，式样由省人民政府公安机关交通管理部门规定。
-/

/- 道路通行的登记与号牌要求。对电动自行车上道路行驶，核对是否向列明层级的公安机关交通管理部门申请办理登记，并取得正式或临时通行号牌 -/
inductive RegistrationOffice where
  | cityWithDistrictsTrafficManagement
  | countyLevelTrafficManagement
  | other
  deriving DecidableEq

inductive BicyclePlate where
  | formalPassage
  | temporaryPassage
  | none
  deriving DecidableEq

def roadRegistrationCompliant (onRoad : Bool) (office : RegistrationOffice)
    (applicationFiled : Bool) (plate : BicyclePlate) : Prop :=
  onRoad = true →
    applicationFiled = true ∧
      (office = .cityWithDistrictsTrafficManagement ∨ office = .countyLevelTrafficManagement) ∧
      (plate = .formalPassage ∨ plate = .temporaryPassage)

theorem plateDoesNotReplaceRegistrationApplication {office : RegistrationOffice}
    {applicationFiled : Bool} {plate : BicyclePlate}
    (h : roadRegistrationCompliant true office applicationFiled plate) :
    applicationFiled = true ∧
      (office = .cityWithDistrictsTrafficManagement ∨ office = .countyLevelTrafficManagement) :=
  ⟨(h rfl).1, (h rfl).2.1⟩

example : roadRegistrationCompliant true .countyLevelTrafficManagement true .temporaryPassage := by
  unfold roadRegistrationCompliant
  decide

example : ¬ roadRegistrationCompliant true .other true .formalPassage := by
  unfold roadRegistrationCompliant
  decide

/- 原文
第四十二条　违反本条例规定，过渡期截止后仍驾驶悬挂临时通行号牌的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处五十元罚款。
-/

/- 过渡期届满后临时号牌的上路处罚。同时具备过渡期已截止、悬挂临时号牌和驾驶上道路三个事实时，适用责令改正并处五十元罚款 -/
def temporaryPlateEnforcement (transitionEnded temporaryPlate drivenOnRoad : Bool) :
    Option (Bool × Nat) :=
  if transitionEnded && temporaryPlate && drivenOnRoad then some (true, 50) else none

theorem temporaryPlateViolationRequiresCorrectionAndFine
    {transitionEnded temporaryPlate drivenOnRoad : Bool}
    (ended : transitionEnded = true) (temporary : temporaryPlate = true)
    (driven : drivenOnRoad = true) :
    temporaryPlateEnforcement transitionEnded temporaryPlate drivenOnRoad = some (true, 50) := by
  simp [temporaryPlateEnforcement, ended, temporary, driven]

example : temporaryPlateEnforcement true true true = some (true, 50) := by decide

example : temporaryPlateEnforcement false true true = none := by decide

end LocalLaw.«山西省».«本级».«山西省电动自行车管理条例»
