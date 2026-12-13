import Std

/- 《辽宁省畜禽屠宰管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-07-27
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省畜禽屠宰管理条例»

/- 原文
第四条　省、设区的市（以下简称市）、县（含县级市、区，下同）人民政府畜牧兽医行政主管部门（以下简称畜牧兽医行政主管部门）负责本行政区域内畜禽屠宰的监督管理工作。
卫生、环保、食品药品、工商、公安、建设、民族事务等有关部门，在各自职责范围内，做好畜禽屠宰监督管理的有关工作。
乡（镇）人民政府协助县畜牧兽医行政主管部门做好本乡（镇）的畜禽屠宰监督管理工作。
-/

/- 第四条的属地监管与协助。本行政区域内省、市、县主管部门承担监管职责，其他有关部门在其职责范围内办理，乡镇政府协助县主管部门 -/
inductive LocalOffice where
  | provinceAuthority | cityAuthority | countyAuthority | otherDepartment | townshipGovernment
  deriving DecidableEq

inductive OversightDuty where
  | supervise | handleWithinRemit | assistCountyAuthority
  deriving DecidableEq

def oversightDuty (office : LocalOffice) (localJurisdiction withinRemit : Bool) :
    Option OversightDuty :=
  if !localJurisdiction then none
  else
    match office with
    | .provinceAuthority | .cityAuthority | .countyAuthority => some .supervise
    | .otherDepartment => if withinRemit then some .handleWithinRemit else none
    | .townshipGovernment => some .assistCountyAuthority

theorem localAuthorityAndTownshipDuties (withinRemit : Bool) :
    oversightDuty .provinceAuthority true withinRemit = some .supervise ∧
    oversightDuty .cityAuthority true withinRemit = some .supervise ∧
    oversightDuty .countyAuthority true withinRemit = some .supervise ∧
    oversightDuty .townshipGovernment true withinRemit = some .assistCountyAuthority := by
  exact ⟨rfl, rfl, rfl, rfl⟩

example : oversightDuty .otherDepartment true true = some .handleWithinRemit := rfl
example : oversightDuty .otherDepartment true false = none := rfl

/- 原文
第三十一条　县以上畜牧兽医行政主管部门应当建立举报制度，公布举报电话、通信地址或者电子信箱，受理对违反本条例规定行为的举报，及时依法处理，并为举报人保密。举报经调查属实的，对举报人应当给予奖励。
-/

/- 第三十一条的举报渠道、保密和奖励。县以上主管部门须公布至少一种所列举报联系方式，保护举报人信息，经调查属实的举报应奖励举报人 -/
def publishedReportingContact (phone mailingAddress email : Bool) : Bool :=
  phone || mailingAddress || email

def reportingDuties (countyLevelOrAbove received verified : Bool) : Bool × Bool :=
  (countyLevelOrAbove && received, countyLevelOrAbove && received && verified)

theorem countyOfficeWithoutContactFailsPublication (received verified : Bool) :
    publishedReportingContact false false false = false ∧
    reportingDuties true received verified = (received, received && verified) := by
  exact ⟨rfl, rfl⟩

example : publishedReportingContact false true false = true := rfl
example : reportingDuties true true true = (true, true) := rfl
example : reportingDuties true true false = (true, false) := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省畜禽屠宰管理条例»
