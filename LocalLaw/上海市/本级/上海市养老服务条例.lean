import Std

/- 《上海市养老服务条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
-/

namespace LocalLaw.«上海市».«本级».«上海市养老服务条例»

/- 原文
第二十九条　乡镇人民政府、街道办事处应当开设社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供膳食加工配制、外送及集中用餐等服务，并保证膳食质量。
本市通过政府购买服务、合作共建等方式，支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区助餐服务。鼓励符合条件的养老机构或者机关、企业事业单位的食堂，为老年人提供社区助餐服务。
-/

/- 第一款。以乡镇政府、街道办的社区助餐义务为范围，区分设置服务场所、服务内容和膳食质量。 -/
def communityMealDuties (site preparation delivery sharedDining quality : Bool) : Bool :=
  site && preparation && delivery && sharedDining && quality

theorem mealServicesStillRequireFoodQuality (site prep delivery dining quality : Bool)
    (h : communityMealDuties site prep delivery dining quality = true) :
    quality = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : communityMealDuties true true true true true = true := by decide
example : communityMealDuties true true true true false = false := by decide

/- 原文
第八十七条　营利性养老服务机构与非营利性养老服务机构提供同等基本养老服务的，在建设补助、运营补贴等方面享受同等待遇；政府投资建设的养老服务设施交由企业运营，与交由社会服务机构运营享受同等待遇。
-/

/- 全条。将同等基本服务的机构补助待遇与政府投资设施委托运营待遇的两项平等待遇规则分别编码。 -/
def elderCareParity (sameBasicServices publicInvestment equalSubsidies equalOperators : Bool) :
    Prop :=
  (sameBasicServices = true → equalSubsidies = true) ∧
    (publicInvestment = true → equalOperators = true)

theorem publicFacilityParityIndependentOfBasicServices
    (sameBasic publicInvestment subsidies operators : Bool)
    (hp : publicInvestment = true)
    (h : elderCareParity sameBasic publicInvestment subsidies operators) :
    operators = true :=
  h.2 hp

example : elderCareParity false true false true := ⟨by simp, fun _ => rfl⟩
example : ¬ elderCareParity false true false false := by
  intro h
  cases publicFacilityParityIndependentOfBasicServices false true false false rfl h

end LocalLaw.«上海市».«本级».«上海市养老服务条例»


/- 《上海市养老服务条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
-/

namespace LocalLaw.«上海市».«本级».«上海市养老服务条例».Extra20

/- 原文
第二十条　居家养老服务，主要是通过上门、远程支持等方式，为老年人在其住所内提供的生活照料、常用临床护理等照护服务及其他支持性服务。
-/

/- 服务范围。居家养老通过上门或远程方式向住所在家老人提供照料和支持。 -/
def homeCareDefinition20 (olderResident servicesInResidence homeVisit remoteSupport coveredCare : Bool) : Bool := olderResident && servicesInResidence && (homeVisit || remoteSupport) && coveredCare
theorem homeCareDefinition20Positive : homeCareDefinition20 true true false true true = true := rfl
example : homeCareDefinition20 true true false true true = true := rfl
example : homeCareDefinition20 true false false true true = false := rfl

/- 原文
第二十六条　社区养老服务，主要是依托社区养老服务设施或者场所，为老年人提供的日间照护、短期托养、助餐等服务以及其他支持性服务。
-/

/- 全文。社区养老依托设施场所提供日照、短托、助餐和支持服务。 -/
def communityCareDefinition26 (olderRecipient communityFacility dayCare shortStay meals supportService : Bool) : Bool := olderRecipient && communityFacility && (dayCare || shortStay || meals || supportService)
theorem communityCareDefinition26Positive : communityCareDefinition26 true true false false false true = true := rfl
example : communityCareDefinition26 true true false false false true = true := rfl
example : communityCareDefinition26 true false false false false true = false := rfl

/- 原文
第七十二条　养老服务机构对依法登记、备案承诺、履约服务、质量安全、应急管理、消防安全等承担主体责任，其主要负责人是第一责任人。
-/

/- 全文。养老服务机构对列举事项承担主体责任，主要负责人是第一责任人。 -/
def elderServiceAccountability72 (eldercareInstitution coveredComplianceDuty institutionResponsible primaryOfficerResponsible : Bool) : Bool := eldercareInstitution && coveredComplianceDuty && (institutionResponsible || primaryOfficerResponsible)
theorem elderServiceAccountability72Positive : elderServiceAccountability72 true true false true = true := rfl
example : elderServiceAccountability72 true true false true = true := rfl
example : elderServiceAccountability72 true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市养老服务条例».Extra20
