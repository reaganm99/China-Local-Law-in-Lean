import Std

/- 《辽宁省娱乐饮食服务场所治安管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省娱乐饮食服务场所治安管理条例»

/- 原文
第五条　营业场所应当就下列内容向公安机关备案：
（一）单位名称、住所、组织机构和章程；
（二）经营范围和娱乐项目；
（三）营业场地及器材设备情况；
（四）卫生和消防安全措施情况。
-/

/- 营业场所备案的主体和经营信息。仅刻画第一项、第二项所列的主体信息与经营信息。各项信息须同时具备。 -/
def businessFilingInformation
    (hasName hasAddress hasOrganization hasCharter hasScope hasActivities : Bool) : Bool :=
  hasName && hasAddress && hasOrganization && hasCharter && hasScope && hasActivities

theorem missingBusinessScope (hasName hasAddress hasOrganization hasCharter hasActivities : Bool) :
    businessFilingInformation hasName hasAddress hasOrganization hasCharter false hasActivities =
      false := by
  simp [businessFilingInformation]

example : businessFilingInformation true true true true true true = true := by decide
example : businessFilingInformation true false true true true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省娱乐饮食服务场所治安管理条例»
