import Std

/- 《辽宁省社会信用条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省社会信用条例»

/- 原文
第九条　省、市、县人民政府负责公共信用信息工作的单位（以下统称公共信用信息工作机构），在社会信用主管部门的业务指导下，具体承担本行政区域内公共信用信息的归集、共享、应用服务以及信用信息共享平台和信用网站建设、运行保障等相关工作。
-/

/- 公共信用信息工作机构的属地职责。只取本行政区域内信息归集、共享和应用服务三项职责，保留社会信用主管部门业务指导。 -/
inductive InformationWork where
  | collection | sharing | applicationServices | other
  deriving DecidableEq

def performsInformationWork (inJurisdiction underProfessionalGuidance : Bool) :
    InformationWork → Bool
  | .collection | .sharing | .applicationServices =>
      inJurisdiction && underProfessionalGuidance
  | .other => false

theorem local_sharing_and_services (underProfessionalGuidance : Bool) :
    performsInformationWork true underProfessionalGuidance .sharing = underProfessionalGuidance ∧
    performsInformationWork true underProfessionalGuidance .applicationServices =
      underProfessionalGuidance ∧
    performsInformationWork false underProfessionalGuidance .sharing = false := by
  simp [performsInformationWork]

example : performsInformationWork true true .collection = true := by decide
example : performsInformationWork true false .sharing = false := by decide

/- 原文
第十七条　社会信用主管部门采取公开、查询和政务共享三种方式，通过信用网站等渠道免费披露公共信用信息。
市场信用信息的公开、查询、共享可以通过依法依约公开、信用主体主动公开等方式进行。
3.  信用监管
-/

/- 公共信用信息披露方式。只取社会信用主管部门免费披露公共信用信息的三种方式。 -/
inductive DisclosureMethod where
  | publication | inquiry | governmentSharing | other
  deriving DecidableEq

def meetsPublicCreditDisclosureRule (freeOfCharge : Bool) : DisclosureMethod → Bool
  | .publication | .inquiry | .governmentSharing => freeOfCharge
  | .other => false

theorem paid_disclosure_fails (method : DisclosureMethod) :
    meetsPublicCreditDisclosureRule false method = false := by
  cases method <;> rfl

example : meetsPublicCreditDisclosureRule true .governmentSharing = true := by decide
example : meetsPublicCreditDisclosureRule true .other = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省社会信用条例»
