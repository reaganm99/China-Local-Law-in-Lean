import Std

/- 《河北省平安建设条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-09-25，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
-/

namespace LocalLaw.«河北省».«本级».«河北省平安建设条例»

/- 原文
第二十一条　各级人民政府及有关部门、人民法院、人民检察院应当坚持和发展新时代“枫桥经验”，建立健全矛盾纠纷多元化解机制，发挥和解、调解、公证、仲裁、行政裁决、行政复议、诉讼的作用，推动“一站式”矛盾纠纷化解平台建设，促进矛盾纠纷及时有效化解。
-/

/- 矛盾纠纷多元化解。各级政府及有关部门、法院和检察院承担完善多元化解机制和推动一站式平台的义务。 -/
inductive Actor where
  | government | relevantDepartment | court | procuratorate | other

def covered : Actor → Bool
  | .other => false
  | _ => true

def dutiesSatisfied (actor : Actor) (mechanism platform : Bool) : Bool :=
  !covered actor || (mechanism && platform)

theorem courtMissingPlatform : dutiesSatisfied .court true false = false := by decide

example : dutiesSatisfied .procuratorate true true = true := by decide
example : dutiesSatisfied .government false true = false := by decide

/- 原文
第三十九条　人民法院、人民检察院、公安机关等单位在办案中应当坚持司法为民、公正司法，严格落实司法责任制，防止因案件办理引发新的矛盾风险。
-/

/- 办案中的司法责任。列举办案单位在办案中应贯彻司法为民、公正司法和司法责任制。 -/
inductive CaseActor where
  | court | procuratorate | publicSecurity | other

def listed : CaseActor → Bool
  | .other => false
  | _ => true

def caseDutiesSatisfied (actor : CaseActor) (handlingCase publicService fairness accountability : Bool) : Bool :=
  !(listed actor && handlingCase) || (publicService && fairness && accountability)

theorem procuratorateMissingPublicService :
    caseDutiesSatisfied .procuratorate true false true true = false := by decide

example : caseDutiesSatisfied .court true true true true = true := by decide
example : caseDutiesSatisfied .court true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省平安建设条例»
