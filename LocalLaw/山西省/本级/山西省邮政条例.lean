import Std

/- 《山西省邮政条例》
山西省人民代表大会常务委员会 · 索引公布日 2010-11-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
-/

namespace LocalLaw.«山西省».«本级».«山西省邮政条例»

/- 原文
第十三条　因城市建设需要征收、拆迁邮政营业场所或者邮件处理场所的，建设单位应当按照不少于原有面积在原址新建或者就近重建;不能在原址新建或者就近重建的，当地人民政府应当提供合理场所或者划拨土地重建，所需费用由征收、拆迁人承担。
-/

/- 城市建设征收、拆迁邮政场所的重建。因城市建设征收、拆迁邮政营业或邮件处理场所的，建设单位按不少于原面积在原址新建或就近重建。 -/
def postalDeveloperRebuild (atOriginalSite nearby : Bool) (oldArea newArea : Nat) : Bool :=
  (atOriginalSite || nearby) && decide (oldArea ≤ newArea)

theorem postalDeveloperRebuildRequiresLocationAndArea
    (atOriginalSite nearby : Bool) (oldArea newArea : Nat) :
    postalDeveloperRebuild atOriginalSite nearby oldArea newArea = true ↔
      (atOriginalSite = true ∨ nearby = true) ∧ oldArea ≤ newArea := by
  simp [postalDeveloperRebuild]

example : postalDeveloperRebuild false true 50 50 = true := by decide
example : postalDeveloperRebuild true false 50 49 = false := by decide
example : postalDeveloperRebuild false false 50 60 = false := by decide

/- 原文
第二十条　邮政企业从业人员为用户提供到户服务时，产权单位或者其委托的物业管理单位工作人员经用户同意，应当予以配合。
-/

/- 邮政到户服务的配合。邮政企业从业人员提供到户服务时，经用户同意，产权单位或者受产权单位委托的物业管理单位工作人员应予配合。 -/
def postalHomeServiceCooperation
    (homeServiceByPostalWorker userConsents ownerOrEntrustedPropertyManager : Bool) : Bool :=
  homeServiceByPostalWorker && (userConsents && ownerOrEntrustedPropertyManager)

theorem postalHomeServiceCooperationRequiresUserConsent
    (homeServiceByPostalWorker userConsents ownerOrEntrustedPropertyManager : Bool)
    (required : postalHomeServiceCooperation homeServiceByPostalWorker userConsents
      ownerOrEntrustedPropertyManager = true) : userConsents = true := by
  simp [postalHomeServiceCooperation] at required
  exact required.2.1

example : postalHomeServiceCooperation true true true = true := by decide
example : postalHomeServiceCooperation true false true = false := by decide
example : postalHomeServiceCooperation true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省邮政条例»
