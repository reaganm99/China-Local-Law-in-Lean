import Std

/- 《南通市烟花爆竹燃放管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
-/

namespace LocalLaw.«江苏省».«南通市».«南通市烟花爆竹燃放管理条例»

/- 原文
第八条　县（市）人民政府可以根据实际情况，确定本行政区域内禁止燃放烟花爆竹的区域或者限制燃放烟花爆竹的区域、时间和种类，并向社会公布。
-/

/- 县（市）人民政府确定燃放管理措施后的公布义务。县（市）人民政府确定禁放区域，或确定限放的区域、时间和种类后，应向社会公布。 -/
def publicationRequired08 (determinedProhibitedArea determinedRestrictions : Bool) : Bool :=
  determinedProhibitedArea || determinedRestrictions

theorem publication_required_after_restriction (b : Bool) :
    publicationRequired08 b true = true := by
  cases b <;> decide

example : publicationRequired08 true false = true := by decide
example : publicationRequired08 false false = false := by decide

/- 原文
第十三条　宾馆、饭店以及歌舞娱乐场所对在其市容环境卫生责任区内违法燃放烟花爆竹的行为，应当予以劝阻，并及时向公安部门报告。
-/

/- 经营场所在环境卫生责任区内的劝阻与报告。宾馆、饭店和歌舞娱乐场所发现其市容环境卫生责任区内违法燃放时，应劝阻并及时向公安部门报告。 -/
def venueDuties13 (listedVenue inResponsibilityArea unlawfulDischarge : Bool) : Bool × Bool :=
  let triggered := listedVenue && inResponsibilityArea && unlawfulDischarge
  (triggered, triggered)

theorem duties_triggered_in_responsibility_area :
    venueDuties13 true true true = (true, true) := by decide

example : venueDuties13 true false true = (false, false) := by decide
example : venueDuties13 true true false = (false, false) := by decide
example : venueDuties13 false true true = (false, false) := by decide

end LocalLaw.«江苏省».«南通市».«南通市烟花爆竹燃放管理条例»


/- 《南通市烟花爆竹燃放管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
-/

namespace LocalLaw.«江苏省».«南通市».«南通市烟花爆竹燃放管理条例».Extra4

/- 原文
第四条　禁止在本市市区下列区域燃放烟花爆竹：
（一）濠北路、濠东路、城山路、青年中路、跃龙路、濠西路形成的闭合区域；
（二）滨江公园北边界、长江中路、跃龙南路、花园路、园林路、裤子港河、长江形成的闭合区域。
本市市区其他禁止燃放烟花爆竹的区域，由市人民政府根据实际情况确定，并向社会公布。
需要对本市市区禁止燃放烟花爆竹的区域和时间临时调整的，由市人民政府决定并向社会公布。
-/

/- 市区禁放区域确定与临时调整的公告程序。市政府根据实际情况确定市区其他禁放区域并向社会公布。市区禁放区域和时间需要临时调整的，由市政府决定并向社会公布。 -/
inductive MunicipalDecisionKind where
  | designateOtherArea
  | temporaryAdjustment

def municipalDecisionProcedure
    (kind : MunicipalDecisionKind) (actualConditions municipalDecision published : Bool) : Bool :=
  match kind with
  | .designateOtherArea => actualConditions && municipalDecision && published
  | .temporaryAdjustment => municipalDecision && published

theorem publication_required_for_either_decision
    (kind : MunicipalDecisionKind) (conditions decision : Bool) :
    municipalDecisionProcedure kind conditions decision false = false := by
  cases kind <;> simp [municipalDecisionProcedure]

example : municipalDecisionProcedure .designateOtherArea true true true = true := by decide
example : municipalDecisionProcedure .temporaryAdjustment true false true = false := by decide

/- 原文
第六条　禁止在下列时间燃放烟花爆竹：
（一）中考、高考期间；
（二）市人民政府发布的重污染天气预警期间；
（三）市、县（市、区）人民政府发布的重大活动保障期间。
-/

/- 行政发布主体。重污染天气预警的发布主体为市政府，重大活动保障期间的发布主体包括市政府及县级政府。 -/
inductive PublishedPeriodKind where
  | pollutionWarning
  | majorEvent

inductive PublishingAuthority where
  | municipal
  | countyLevel
  | other

def listedPeriodPublisher (kind : PublishedPeriodKind) (authority : PublishingAuthority) : Bool :=
  match kind, authority with
  | _, .municipal => true
  | .majorEvent, .countyLevel => true
  | _, _ => false

theorem county_authority_for_event_period :
    listedPeriodPublisher .majorEvent .countyLevel = true := by decide

example : listedPeriodPublisher .pollutionWarning .municipal = true := by decide
example : listedPeriodPublisher .pollutionWarning .countyLevel = false := by decide

/- 原文
第十一条　烟花爆竹批发企业应当建立并严格执行采购、销售流向登记制度，向生产企业采购符合质量标准的烟花爆竹，不得向限制燃放烟花爆竹区域的零售经营者供应禁止燃放种类的烟花爆竹。
-/

/- 批发企业登记制度。批发企业应当建立并严格执行采购、销售流向登记制度。 -/
def wholesaleRegistrationCompliance (established strictlyEnforced : Bool) : Bool :=
  established && strictlyEnforced

theorem registration_requires_establishment_and_enforcement (established strictlyEnforced : Bool) :
    wholesaleRegistrationCompliance established strictlyEnforced = true ↔
      established = true ∧ strictlyEnforced = true := by
  cases established <;> cases strictlyEnforced <;> decide

example : wholesaleRegistrationCompliance true true = true := by decide
example : wholesaleRegistrationCompliance true false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市烟花爆竹燃放管理条例».Extra4
