import Std

/- 《榆林市城镇环境卫生管理条例》
榆林市人民代表大会常务委员会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市城镇环境卫生管理条例»

/- 原文
第三条　城镇环境卫生工作实行统一领导、分区负责、专业管理、绿色发展、公众参与、社会监督、损害担责的原则。
-/

/- 工作组织原则。城镇环境卫生工作实行统一领导与分区负责。 -/
def sanitationOrganizationRule (unifiedLeadership regionalResponsibility : Bool) : Bool :=
  unifiedLeadership && regionalResponsibility
theorem sanitationOrganization : sanitationOrganizationRule true false = false := rfl
example : sanitationOrganizationRule true true = true := by decide
example : sanitationOrganizationRule false true = false := by decide

/- 原文
第二十七条　禁止在市区内饲养鸡、羊、猪、牛、兔等家禽家畜。违反规定的，责令限期处理；逾期不处理的，予以没收，并处五十元的罚款。因教学、科研以及其他特殊需要饲养的除外。
城镇居民饲养宠物不得影响环境卫生，对宠物在公共场所排放的粪便，饲养人应当即时清除。违反规定的，处五十元的罚款。
-/

/- 市区违规饲养家禽家畜的逾期处置。市区违规饲养且逾期不处理的，予以没收并处五十元罚款，法定特殊需要除外。 -/
def livestockLateDispositionRule (urban keepsLivestock specialNeed overdue : Bool) : Bool × Nat :=
  if urban && keepsLivestock && !specialNeed && overdue then (true, 50) else (false, 0)
theorem livestockLateDisposition : livestockLateDispositionRule true true false true = (true, 50) := rfl
example : livestockLateDispositionRule true true false true = (true, 50) := by decide
example : livestockLateDispositionRule true true true true = (false, 0) := by decide

end LocalLaw.«陕西省».«榆林市».«榆林市城镇环境卫生管理条例»
