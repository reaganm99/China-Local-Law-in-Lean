import Std

/- 《晋城市电动汽车充电基础设施管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2026-04-21，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市电动汽车充电基础设施管理条例»

/- 原文
第十五条　公用和专用充电基础设施所有权人，应当对投入运营和使用的充电设施，在市级监测服务平台办理信息登记。自用充电设施所有权人，可自行或委托维护管理单位在市级监测服务平台进行信息登记。
充电基础设施运营期间，所有权人或者运营主体发生变更或者有改扩建等情形的，应当30日内进行变更登记。
充电基础设施终止运营和使用的，充电基础设施所有权人应当在30日内向供电企业办理销户手续，及时拆除设施设备，并将拆除信息在市级充电基础设施监测服务平台进行填报。
-/

/- 第二款运营期间的变更登记。对所有权人、运营主体变更和改扩建等触发情形，变更登记须在三十日内办理 -/
def changeRegistrationOverdue (inOperation ownerChanged operatorChanged rebuiltOrExpanded
    otherQualifyingChange : Bool) (daysUntilRegistration : Nat) : Bool :=
  inOperation && (ownerChanged || operatorChanged || rebuiltOrExpanded || otherQualifyingChange) &&
    decide (30 < daysUntilRegistration)

theorem expansionRegistrationDeadline :
    changeRegistrationOverdue true false false true false 30 = false ∧
    changeRegistrationOverdue true false false true false 31 = true := by decide

example : changeRegistrationOverdue true false true false false 31 = true := by decide
example : changeRegistrationOverdue true false false false false 31 = false := by decide

/- 原文
第二十六条　充电基础设施运营企业和居民个人依法在居民住宅区建设充电基础设施的，物业服务人应当支持和配合，无正当理由不得阻挠或者妨碍，不得索取不正当利益。
-/

/- 住宅区依法建设充电基础设施时的物业服务义务。适用场景下物业服务人须支持配合，不得无正当理由阻挠或妨碍，亦不得索取不正当利益 -/
def propertyServiceViolates (lawfulResidentialBuild eligibleBuilder supportsAndCooperates
    obstructsOrImpedes justified improperBenefit : Bool) : Bool :=
  lawfulResidentialBuild && eligibleBuilder &&
    (!supportsAndCooperates || (obstructsOrImpedes && !justified) || improperBenefit)

theorem improperBenefitStillViolates :
    propertyServiceViolates true true true false false true = true := by decide

example : propertyServiceViolates true true true true false false = true := by decide
example : propertyServiceViolates true true true true true false = false := by decide
example : propertyServiceViolates true true true false false false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市电动汽车充电基础设施管理条例»
