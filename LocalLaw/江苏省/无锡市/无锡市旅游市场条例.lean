import Std

/- 《无锡市旅游市场条例》
无锡市人民代表大会常务委员会 · 索引公布日 2019-12-09，施行日 2020-05-19
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市旅游市场条例»

/- 原文
第十七条　旅游购物场所应当依法向旅游者提供有关商品的真实信息，明码标价，公平交易，不得销售假冒伪劣产品。
-/

/- 旅游购物场所的商品交易。核对真实信息、明码标价、公平交易和未销售假冒伪劣产品。 -/
def article17ShoppingComplies (truthful postedPrice fair counterfeitSale : Bool) : Bool :=
  truthful && postedPrice && fair && !counterfeitSale

theorem article17CounterfeitsDefeatCompliance (truthful postedPrice fair : Bool) :
    article17ShoppingComplies truthful postedPrice fair true = false := by
  simp [article17ShoppingComplies]

example : article17ShoppingComplies true true true false = true := by decide
example : article17ShoppingComplies true true true true = false := by decide
example : article17ShoppingComplies true false true false = false := by decide

/- 原文
第二十六条　旅行社、住宿、旅游交通以及高风险旅游项目的经营者应当根据国家有关规定投保相关责任保险，提示并协助旅游者购买相关人身意外保险。
-/

/- 四类旅游经营者的保险义务。旅行社、住宿、旅游交通和高风险旅游项目经营者按国家有关规定投保相关责任保险，并提示和协助旅游者购买有关人身意外保险。 -/
def article26InScope (agency lodging transport highRisk : Bool) : Bool :=
  agency || lodging || transport || highRisk

def article26InsuranceComplies (inScope liabilityInsured notified assisted : Bool) : Bool :=
  !inScope || (liabilityInsured && notified && assisted)

theorem article26AssistanceAlsoRequired :
    article26InsuranceComplies true true true false = false := by decide

example : article26InsuranceComplies (article26InScope false false true false)
    true true true = true := by decide
example : article26InsuranceComplies (article26InScope false false false true)
    false true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市旅游市场条例»
