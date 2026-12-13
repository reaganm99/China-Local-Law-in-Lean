import Std

/- 《吉安市城市市容和环境卫生管理条例》
吉安市人民代表大会常务委员会 · 索引公布日 2020-12-22，施行日 2020-12-22
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生工作，实行统一领导、分级负责、属地管理、公众参与的原则。
-/

/- 城市市容和环境卫生工作原则。统一领导、分级负责、属地管理和公众参与均为本条列明的工作原则。 -/
def article3Principles (unifiedLeadership gradedResponsibility territorialManagement publicParticipation : Bool) : Bool :=
  unifiedLeadership && gradedResponsibility && territorialManagement && publicParticipation

theorem article3RequiresPublicParticipation (leadership responsibility territorial : Bool) :
    article3Principles leadership responsibility territorial false = false := by
  cases leadership <;> cases responsibility <;> cases territorial <;> decide

example : article3Principles true true true true = true := by decide
example : article3Principles true true true false = false := by decide

/- 原文
第二十二条　闲置用地的使用权人应当对闲置用地的临街面规范设置围墙等隔离设施，其外观应当与周边环境相协调。
-/

/- 闲置用地临街面。闲置用地使用权人应规范设置围墙等隔离设施，且设施外观须与周边环境协调。 -/
def article22StreetFrontCompliant (properBarrier coordinatedAppearance : Bool) : Bool :=
  properBarrier && coordinatedAppearance

theorem article22RequiresVisualCoordination (properBarrier : Bool) :
    article22StreetFrontCompliant properBarrier false = false := by
  cases properBarrier <;> decide

example : article22StreetFrontCompliant true true = true := by decide
example : article22StreetFrontCompliant true false = false := by decide
example : article22StreetFrontCompliant false true = false := by decide

/- 原文
第五十三条　违反本条例第三十六条规定，未及时对堵塞、外溢的化粪池进行疏通、掏挖、消毒处置的，由所辖乡镇人民政府、街道办事处组织处置，其费用由产权人或者管理者承担。
-/

/- 违反第三十六条且未及时处置时的组织和费用承担。未及时处置堵塞或外溢的化粪池并违反第三十六条时，由属地乡镇人民政府或街道办事处组织处置，费用由产权人或管理者承担。 -/
inductive Article53Organizer where
  | townshipGovernment
  | subdistrictOffice
  deriving DecidableEq

inductive Article53Payer where
  | owner
  | manager
  deriving DecidableEq

def article53Organizer (violatesArticle36 delayed isTownship : Bool) :
    Option Article53Organizer :=
  if violatesArticle36 && delayed then
    if isTownship then some .townshipGovernment else some .subdistrictOffice
  else none

def article53PayerEligible (violatesArticle36 delayed : Bool)
    (payer : Option Article53Payer) : Bool :=
  violatesArticle36 && delayed && payer.isSome

theorem article53CostFallsOnOwnerOrManager (payer : Option Article53Payer) :
    article53PayerEligible true true payer = true ↔
      payer = some .owner ∨ payer = some .manager := by
  cases payer with
  | none => decide
  | some role => cases role <;> decide

example : article53Organizer true true true = some .townshipGovernment := by decide
example : article53Organizer true true false = some .subdistrictOffice := by decide
example : article53Organizer true false false = none := by decide
example : article53PayerEligible false true (some .owner) = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市城市市容和环境卫生管理条例»
