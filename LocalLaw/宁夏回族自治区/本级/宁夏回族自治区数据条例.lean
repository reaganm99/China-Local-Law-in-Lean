import Std

/- 《宁夏回族自治区数据条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-11-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区数据条例»

/- 原文
第十二条　自治区建立健全公共数据资源登记制度。
自治区、设区的市人民政府数据主管部门负责公共数据资源登记管理，对公共数据资源登记机构进行监督。公共数据资源登记机构由自治区、设区的市人民政府确定。
公共管理和公共服务机构应当对纳入授权运营范围的公共数据资源进行登记。鼓励对未纳入授权运营范围的公共数据资源进行登记。
-/

/- 第三款授权运营公共数据资源登记。公共管理和公共服务机构对纳入授权运营范围的公共数据资源承担登记义务。 -/
def publicDataRegistrationRequired
    (publicManagementOrService publicResource withinAuthorizedOperation : Bool) : Bool :=
  publicManagementOrService && publicResource && withinAuthorizedOperation

theorem authorizedPublicDataRequiresRegistration :
    publicDataRegistrationRequired true true true = true ∧
    publicDataRegistrationRequired true true false = false := by decide

example : publicDataRegistrationRequired true true true = true := by decide
example : publicDataRegistrationRequired false true true = false := by decide

/- 原文
第十七条　鼓励个人汇聚来源于多个途径的本人个人信息相关数据，在依法保障安全的前提下，通过授权使用等方式依法参与数据创新应用，实现个人信息相关数据的价值。
处理敏感个人信息应当取得个人的单独同意；法律、行政法规规定处理敏感个人信息应当取得书面同意的，从其规定。
个人请求查阅、复制其个人信息的，个人信息处理者应当及时提供。法律、行政法规另有规定的除外。
-/

/- 第三款查阅、复制个人信息。本人要求查阅或复制其个人信息时，处理者应及时提供，法律、行政法规另有规定的情形除外。 -/
def mustProvidePersonalInformation
    (ownInformation requestsAccess requestsCopy statutoryException : Bool) : Bool :=
  ownInformation && (requestsAccess || requestsCopy) && !statutoryException

theorem personalCopyRequestSubjectToException (requestsAccess statutoryException : Bool) :
    mustProvidePersonalInformation true requestsAccess true statutoryException =
      !statutoryException := by
  cases requestsAccess <;> cases statutoryException <;> decide

example : mustProvidePersonalInformation true true false false = true := by decide
example : mustProvidePersonalInformation true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区数据条例»
