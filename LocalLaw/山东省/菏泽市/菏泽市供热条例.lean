import Std

/- 《菏泽市供热条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2017-12-02，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市供热条例»

/- 原文
第十一条　未安装供热设施的既有住宅具备集中供热条件，且申请安装供热设施居民户数达到住宅小区（单位）总户数百分之六十以上的，供热企业应当安装供热设施并供热，申请人应当按照有关规定承担相应供热设施建设费用。
-/

/- 既有住宅集中供热。既有住宅未安装设施、具备集中供热条件且申请户达到总户数六成时，供热企业承担安装和供热义务，申请人按规定承担相应建设费用。 -/
def installationTrigger (uninstalled centralReady : Bool) (applicants total : Nat) : Bool :=
  uninstalled && centralReady && decide (0 < total ∧ 60 * total ≤ 100 * applicants)

theorem installationTriggerAtSixtyPercent :
    installationTrigger true true 60 100 = true := by decide

example : installationTrigger true true 59 100 = false := by decide
example : installationTrigger false true 60 100 = false := by decide
example : installationTrigger true false 60 100 = false := by decide

/- 原文
第二十一条　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖期内热用户卧室、起居室（厅）的温度不低于十八摄氏度，其他部位的温度应当符合国家住宅设计规范标准要求。供用热合同另有约定的，从其约定。
-/

/- 采暖期卧室和起居室。采暖期内，系统、室外温度和围护结构满足所列条件，且合同无另行约定时，卧室和起居室均须达到十八摄氏度。 -/
def defaultTemperatureRuleApplies
    (heatingSeason outdoorMeetsDesign envelopeCompliant systemNormal otherAgreement : Bool) : Bool :=
  heatingSeason && outdoorMeetsDesign && envelopeCompliant && systemNormal && !otherAgreement

def meetsDefaultRoomMinimum (bedroom livingRoom : Int) : Bool :=
  decide (18 ≤ bedroom ∧ 18 ≤ livingRoom)

theorem livingRoomBelowMinimum : meetsDefaultRoomMinimum 18 17 = false := by decide

example : meetsDefaultRoomMinimum 18 18 = true := by decide
example : defaultTemperatureRuleApplies true true true true false = true := by decide
example : defaultTemperatureRuleApplies true true true true true = false := by decide

/- 原文
第二十六条　已接入城市供热管网，具备供热条件的住宅小区，申请热用户达到百分之五十以上的，供热企业应当供热；申请热用户未达到百分之五十的，由建设单位、社区居民委员会、业主与供热企业协商供热。
-/

/- 已接入供热管网的住宅小区。已接入且具备供热条件时，申请比例达到一半触发企业供热义务，低于一半进入协商。 -/
inductive HeatApplicationOutcome where
  | supplyRequired | negotiate | outsideScope
  deriving DecidableEq

def heatApplicationOutcome (connected ready : Bool) (applicants total : Nat) :
    HeatApplicationOutcome :=
  if connected && ready && decide (0 < total) then
    if total ≤ 2 * applicants then .supplyRequired else .negotiate
  else .outsideScope

theorem halfApplicationsRequireSupply :
    heatApplicationOutcome true true 10 20 = .supplyRequired := by decide

example : heatApplicationOutcome true true 9 20 = .negotiate := by decide
example : heatApplicationOutcome false true 10 20 = .outsideScope := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市供热条例»
