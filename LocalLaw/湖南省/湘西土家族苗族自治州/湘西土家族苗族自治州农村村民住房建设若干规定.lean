import Std

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村村民住房建设若干规定»

/- 原文
第九条　农村村民每户只能拥有一处宅基地，宅基地面积不得超过省规定标准。
农村村民申请获批新宅基地的，应当退出原有宅基地，原有宅基地交由村集体经济组织管理。原有宅基地上的住房应当于新房建成竣工之日起六个月内自行拆除，逾期不拆除的，依法组织拆除。确因传统村落、少数民族特色村寨、历史文化遗产等保护需要，原住房经依法处置后可以不予拆除。
县（市）人民政府可以采取多种形式，鼓励宅基地使用权人自愿有偿退出合法取得的宅基地。
-/

/- 新宅基地获批后原住房的拆除。原住房原则上应在新房建成竣工之日起六个月内自行拆除；保护确有需要且经依法处置的，可以不予拆除。逾期未拆的，依法组织拆除。 -/
def organizedOldHomeDemolition
    (newSiteApproved pastSixMonthDeadline alreadyDemolished
      genuineProtectionNeed lawfullyDisposed : Bool) : Bool :=
  newSiteApproved && pastSixMonthDeadline && !alreadyDemolished &&
    !(genuineProtectionNeed && lawfullyDisposed)

theorem lawfulDispositionNeededForProtectionException :
    organizedOldHomeDemolition true true false true false = true := by
  decide

example : organizedOldHomeDemolition true true false true true = false := by decide
example : organizedOldHomeDemolition true false false false false = false := by decide
example : organizedOldHomeDemolition true true true false false = false := by decide

/- 原文
第十条　符合下列条件之一的农村村民可以申请建设住房：
(一)具备分户条件，确需另立新户建设住房的;
(二)现有住房属于危旧房需要拆除重建的;
(三)原有住房因灾毁需要重建的;
(四)因国家、集体建设需要迁建或者按政策实行移民搬迁的;
(五)因改善住房条件，确需拆旧建新的；
(六)法律法规规定的其他情形。
-/

/- 农村村民可提出住房建设申请的条件。农村村民具备任意一项所列条件即可申请。分户情形同时要求具备分户条件和确需另立新户建设住房。 -/
def mayApplyToBuild
    (isRuralVillager eligibleForDivision needsNewHouseholdHome
      unsafeOldHomeNeedsRebuild disasterDestroyedHomeNeedsRebuild
      relocationRequired improvementNeedsReplacement otherLegalGround : Bool) : Bool :=
  isRuralVillager &&
    ((eligibleForDivision && needsNewHouseholdHome) ||
      unsafeOldHomeNeedsRebuild || disasterDestroyedHomeNeedsRebuild ||
      relocationRequired || improvementNeedsReplacement || otherLegalGround)

theorem householdDivisionRequiresBothConditions (eligible needsHome : Bool) :
    mayApplyToBuild true eligible needsHome false false false false false =
      (eligible && needsHome) := by
  cases eligible <;> cases needsHome <;> decide

example : mayApplyToBuild true true true false false false false false = true := by decide
example : mayApplyToBuild true true false false false false false false = false := by decide
example : mayApplyToBuild true false false false true false false false = true := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村村民住房建设若干规定»
