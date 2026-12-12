import Std

/- 《天津市人体器官捐献条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-12-24，施行日 2013-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
-/

namespace LocalLaw.«天津市».«天津市人体器官捐献条例»

/- 原文
第十二条　市红十字会及其委托的区县红十字会是人体器官捐献的登记机构。
人体器官捐献登记机构应当将其联系地址、联系方式等信息向社会公布。
-/

/- 第一款登记机构认定。市红十字会和经其委托的区县红十字会均属于登记机构。 -/
inductive RedCrossOffice where
  | municipal
  | districtOrCounty
  | other
  deriving DecidableEq

def isRegistrationOffice (office : RedCrossOffice) (delegated : Bool) : Bool :=
  match office with
  | .municipal => true
  | .districtOrCounty => delegated
  | .other => false

theorem registrationOfficeWithoutDelegation (office : RedCrossOffice) :
    isRegistrationOffice office false = true ↔ office = .municipal := by
  cases office <;> decide

example : isRegistrationOffice .districtOrCounty true = true := rfl
example : isRegistrationOffice .districtOrCounty false = false := rfl
example : isRegistrationOffice .other true = false := rfl

end LocalLaw.«天津市».«天津市人体器官捐献条例»
