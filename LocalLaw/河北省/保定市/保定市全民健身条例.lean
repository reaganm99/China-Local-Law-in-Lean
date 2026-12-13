import Std

/- 《保定市全民健身条例》
保定市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
-/

namespace LocalLaw.«河北省».«保定市».«保定市全民健身条例»

/- 原文
第二十四条　新建居民住宅区应当依照法律法规和国家规定的标准配套建设全民健身设施，并与居民住宅区主体工程同步规划、同步设计、同步建设、同步验收、同步交付，禁止挪用或者侵占。
改建、扩建居民住宅区应当按照国家、省和本市有关规划、规定配套建设全民健身设施。
-/

/- 第一款新建住宅区配套全民健身设施。依规配套、五环节同步且无挪用或侵占 -/
def newResidentialFacilitiesCompliant
    (builtToStandards planned designed constructed accepted delivered
     diverted occupied : Bool) : Bool :=
  builtToStandards && planned && designed && constructed && accepted && delivered &&
    !diverted && !occupied

theorem newResidentialFacilitiesRequireJointAcceptance (accepted : Bool) :
    newResidentialFacilitiesCompliant true true true true accepted true false false =
      accepted := by
  cases accepted <;> rfl

example : newResidentialFacilitiesCompliant true true true true true true false false =
    true := by decide
example : newResidentialFacilitiesCompliant true true true true false true false false =
    false := by decide
example : newResidentialFacilitiesCompliant true true true true true true true false =
    false := by decide

/- 原文
第二十六条　全民健身设施管理维护责任单位按照下列规定确定：
（一）政府投资建设的，由政府或者体育行政部门确定的单位负责；
（二）社会力量投资建设的，由产权人或者由其确定的单位负责；
（三）利用体育彩票公益金等资金建设的，由受资助单位负责；
（四）居民住宅区配套建设的，按照土地使用权出让合同约定和相关法律法规等规定予以确定；
（五）学校配套建设的，由学校或者由其确定的单位负责；
（六）国家机关、企业事业单位和其他组织内部建设的，由产权人或者由其确定的单位负责；
（七）捐赠的，由受捐赠单位负责。
依照前款规定无法确定管理维护责任单位的，由县级人民政府体育行政部门会同全民健身设施所在地乡镇人民政府、街道办事处确定相应单位负责管理与维护。
-/

/- 第二款责任单位无法依第一款确定时的程序。由县级体育行政部门会同设施所在地乡镇或街道确定 -/
def fallbackDesignationRequired (identifiedUnderListedRules : Bool) : Bool :=
  !identifiedUnderListedRules

def fallbackDesignationCompliant
    (identifiedUnderListedRules countySportsDepartment siteTownshipOrSubdistrict : Bool) :
    Bool :=
  fallbackDesignationRequired identifiedUnderListedRules && countySportsDepartment &&
    siteTownshipOrSubdistrict

theorem fallbackDesignationRequiresLocalParticipation (countySportsDepartment : Bool) :
    fallbackDesignationCompliant false countySportsDepartment false = false := by
  cases countySportsDepartment <;> rfl

example : fallbackDesignationCompliant false true true = true := by decide
example : fallbackDesignationCompliant true true true = false := by decide
example : fallbackDesignationCompliant false true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市全民健身条例»
