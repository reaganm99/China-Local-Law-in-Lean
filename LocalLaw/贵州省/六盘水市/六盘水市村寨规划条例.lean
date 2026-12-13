import Std

/- 《六盘水市村寨规划条例》
六盘水市人民代表大会常务委员会 · 索引公布日 2018-12-11，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
-/

namespace LocalLaw.«贵州省».«六盘水市».«六盘水市村寨规划条例»

/- 原文
第三条　村寨规划坚持以人为本、因地制宜，政府引导、村民主体，合理布局、生态优先，建管并重、功能完善的原则，突出地方特点、民族特色和传统风貌，并向中心村及铁路、公路等交通沿线集中，改善农村人居环境。
-/

/- 村寨规划原则。村寨规划兼顾所列原则，体现地方民族特色及传统风貌，按条文要求集中布局并改善人居环境。 -/
def villagePlanningRequirements (peopleLocal governmentVillagers layoutEcology constructionManagement
    localEthnic traditional concentration livingEnvironment : Bool) : Bool :=
  peopleLocal && governmentVillagers && layoutEcology && constructionManagement &&
    localEthnic && traditional && concentration && livingEnvironment

theorem traditional_character_required :
    villagePlanningRequirements true true true true true false true true = false := by decide

example : villagePlanningRequirements true true true true true true true true = true := by decide
example : villagePlanningRequirements true true true true true true false true = false := by decide

/- 原文
第二十条　村民在村寨规划区内自建房的，按照以下程序办理：
（一）村民向村民委员会提交书面申请；
（二）村民委员会应当自接到申请后10个工作日内指导申请人完善相关材料，并报乡、镇人民政府；
（三）乡、镇人民政府接到村民自建房申请后，应当提出审核意见，并于10个工作日内将申请材料报县级人民政府城乡规划主管部门；
（四）县级人民政府城乡规划主管部门应当依据村寨规划和村土地利用总体规划等进行审查，对符合法定条件及标准的，应予核发乡村建设规划许可证；对不符合法定条件及标准的，书面告知并说明理由。
-/

/- 村民自建房办理程序。书面申请经村委会指导完善并报乡镇政府。乡镇审核后报县级规划主管部门，两级各以接到申请起算十个工作日。县级部门依法核发或书面说明理由。 -/
def referralConditions (writtenApplication committeeGuidance committeeReferral townshipOpinion
    townshipReferral : Bool) (committeeDays townshipDays : Nat) : Bool :=
  writtenApplication && committeeGuidance && committeeReferral && townshipOpinion && townshipReferral &&
    decide (committeeDays ≤ 10) && decide (townshipDays ≤ 10)

inductive CountyDisposition where
  | issuePermit | writtenNoticeWithReasons
  deriving DecidableEq

def countyDisposition (statutoryConditions standards : Bool) : CountyDisposition :=
  if statutoryConditions && standards then .issuePermit else .writtenNoticeWithReasons

theorem both_deadlines_include_day_ten :
    referralConditions true true true true true 10 10 = true := by decide

example : referralConditions true true true true true 10 11 = false := by decide
example : countyDisposition true true = .issuePermit := by decide
example : countyDisposition true false = .writtenNoticeWithReasons := by decide

end LocalLaw.«贵州省».«六盘水市».«六盘水市村寨规划条例»
