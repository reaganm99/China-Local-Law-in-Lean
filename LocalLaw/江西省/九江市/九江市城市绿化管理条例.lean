import Std

/- 《九江市城市绿化管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市绿化管理条例»

/- 原文
第二条　本市国土空间总体规划确定的市、县（市）中心城区城镇开发边界范围内的城市绿化适用本条例。
本条例所称城市绿化，是指在前款规定的区域内进行植树、种草、栽花、育苗及城市绿地的规划、建设、保护和管理等活动。
本条例所称城市绿地包括城市中的公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等。
法律、法规对自然保护区、风景名胜区、森林公园、水源保护区、湿地公园等绿化另有规定的，从其规定。
古树名木的保护和管理，依照有关法律、法规和国家、省有关规定执行。
-/

/- 城镇开发边界内的城市绿化。依总体规划、活动性质、特别规定及古树名木属性识别普通城市绿化适用场景。 -/
def ordinaryUrbanGreening (inDevelopmentBoundary greeningActivity specialRule oldOrNotableTree : Bool) : Bool :=
  inDevelopmentBoundary && greeningActivity && !specialRule && !oldOrNotableTree

theorem specialRulesTakePrecedence (inBoundary activity oldTree : Bool) :
    ordinaryUrbanGreening inBoundary activity true oldTree = false := by
  cases inBoundary <;> cases activity <;> cases oldTree <;> rfl

example : ordinaryUrbanGreening true true false false = true := by decide
example : ordinaryUrbanGreening false true false false = false := by decide

/- 原文
第十五条　城市绿化工程竣工验收合格后，建设单位负责城市绿化工程保修养护期内的养护管理，在保修养护期满后一个月内，向养护管理责任人办理移交手续。
-/

/- 已验收合格的城市绿化工程。保修养护期内由建设单位养护。期满后一个月内由建设单位向养护管理责任人办理移交。 -/
inductive WarrantyStage where
  | ongoing | endedWithinOneMonth | endedLater

def constructionUnitDuty (accepted : Bool) (stage : WarrantyStage) : Option String :=
  match accepted, stage with
  | true, .ongoing => some "maintenance"
  | true, .endedWithinOneMonth => some "handover to maintenance custodian"
  | _, _ => none

theorem handoverDuringStatutoryWindow :
    constructionUnitDuty true .endedWithinOneMonth = some "handover to maintenance custodian" := rfl

example : constructionUnitDuty true .ongoing = some "maintenance" := rfl
example : constructionUnitDuty false .endedWithinOneMonth = none := rfl

end LocalLaw.«江西省».«九江市».«九江市城市绿化管理条例»
