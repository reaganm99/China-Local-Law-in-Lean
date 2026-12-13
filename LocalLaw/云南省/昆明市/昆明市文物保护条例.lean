import Std

/- 《昆明市文物保护条例》
昆明市人民代表大会常务委员会 · 索引公布日 2004-06-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市文物保护条例»

/- 原文
第三条　本市文物保护工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、社会参与、属地管理的原则。
-/

/- 文物保护方针与原则。条文将保护为主等四项列为工作方针，将政府主导、社会参与、属地管理列为原则。 -/
inductive ProtectionItem where
  | primaryProtection | rescueFirst | reasonableUse | strongerManagement
  | governmentLeadership | publicParticipation | territorialManagement

def isProtectionPrinciple : ProtectionItem → Bool
  | .governmentLeadership | .publicParticipation | .territorialManagement => true
  | .primaryProtection | .rescueFirst | .reasonableUse | .strongerManagement => false

theorem rescueAndParticipationHaveDistinctRoles :
    isProtectionPrinciple .rescueFirst = false ∧
    isProtectionPrinciple .publicParticipation = true :=
  ⟨rfl, rfl⟩

example : isProtectionPrinciple .territorialManagement = true := rfl
example : isProtectionPrinciple .reasonableUse = false := rfl

/- 原文
第五条　本市行政区域内地下、河流、湖泊中遗存的一切文物，属于国家所有。
古文化遗址、古墓葬、石窟寺属于国家所有。国家指定保护的纪念性建筑物、古建筑、石刻、壁画、近代现代代表性建筑等不可移动文物，除国家另有规定的以外，属于国家所有。
国有不可移动文物的所有权不因其所依附的土地所有权或者使用权的改变而改变。
-/

/- 档案所列文物的国家所有规则。市域内地下、河流、湖泊中遗存的文物及列明的遗址等属于国家所有；国家指定保护的其他不可移动文物适用国家另有规定的例外。 -/
inductive HeritageBasis where
  | localUndergroundRiverOrLake | ancientSiteTombOrGrotto | designatedImmovable | other

def establishesStateOwnership (basis : HeritageBasis) (separateStateProvision : Bool) : Bool :=
  match basis with
  | .localUndergroundRiverOrLake | .ancientSiteTombOrGrotto => true
  | .designatedImmovable => !separateStateProvision
  | .other => false

inductive LandRightChange where
  | ownership | useRight

def altersStateOwnershipOfImmovable : LandRightChange → Bool
  | .ownership | .useRight => false

theorem separateStateProvisionBlocksDefault :
    establishesStateOwnership .designatedImmovable true = false := rfl

example : establishesStateOwnership .designatedImmovable false = true := rfl
example : establishesStateOwnership .other false = false := rfl
example : altersStateOwnershipOfImmovable .useRight = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市文物保护条例»
