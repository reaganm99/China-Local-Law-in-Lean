import Std

/- 《淮南市公共资源交易管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2024-12-31
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市公共资源交易管理条例»

/- 原文
第六条　公共资源交易中心作为公共资源集中交易场所，为公共资源交易活动提供统一规范的服务。
-/

/- 公共资源交易中心提供的公共资源交易服务。。交易中心是集中交易场所，交易服务同时具备统一性和规范性。 -/
def fulfillsTransactionCenterRole (centralizedVenue uniformService standardizedService : Bool) : Bool :=
  centralizedVenue && uniformService && standardizedService
theorem centerServiceIsStandardized (venue uniform standardized : Bool)
    (h : fulfillsTransactionCenterRole venue uniform standardized = true) :
    standardized = true := by
  cases venue <;> cases uniform <;> cases standardized <;>
    simp_all [fulfillsTransactionCenterRole]
example : fulfillsTransactionCenterRole true true true = true := rfl
example : fulfillsTransactionCenterRole true true false = false := rfl
example : fulfillsTransactionCenterRole false true true = false := rfl

end LocalLaw.«安徽省».«淮南市».«淮南市公共资源交易管理条例»
