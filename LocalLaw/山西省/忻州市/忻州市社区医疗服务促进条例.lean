import Std

/- 《忻州市社区医疗服务促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市社区医疗服务促进条例»

/- 原文
第三条　社区医疗服务应当以人民为中心，坚持公益性原则，中西医并重，扩大优质医疗资源供给，保障居民享有公平可及、系统连续的高质量基本医疗服务。
-/

/- 社区医疗服务原则。形式化公益性、中西医并重及服务公平可及、系统连续的并列要求。 -/
def meetsServicePrinciples (publicInterest balancedMedicine equitableAccess continuity : Bool) : Bool :=
  publicInterest && balancedMedicine && equitableAccess && continuity

theorem fails_without_continuity (interest balance access : Bool) :
    meetsServicePrinciples interest balance access false = false := by
  cases interest <;> cases balance <;> cases access <;> decide

example : meetsServicePrinciples true true true true = true := by decide
example : meetsServicePrinciples true false true true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市社区医疗服务促进条例»
