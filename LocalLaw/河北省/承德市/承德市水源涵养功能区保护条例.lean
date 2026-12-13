import Std

/- 《承德市水源涵养功能区保护条例》
承德市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
-/

namespace LocalLaw.«河北省».«承德市».«承德市水源涵养功能区保护条例»

/- 原文
第二十九条　市、县级人民政府应当坚持"谁开发谁保护、谁受益谁补偿"的原则，建立生态保护补偿机制。
通过财政转移支付和资金补助、技术支持、实物补偿、产业转移、人才培训等方式，落实生态补偿制度。
推动建立本市与北京、天津等生态受益区域公平、有效的地区间横向生态补偿制度，实现生态共建共享、共同发展。
-/

/- 生态保护补偿原则。生态保护补偿机制同时遵循开发者保护与受益者补偿两项原则 -/
def followsCompensationPrinciples (developerProtects beneficiaryCompensates : Bool) : Bool :=
  developerProtects && beneficiaryCompensates

theorem beneficiaryPrincipleAlsoRequired (beneficiaryCompensates : Bool) :
    followsCompensationPrinciples true beneficiaryCompensates = beneficiaryCompensates := by
  cases beneficiaryCompensates <;> decide

example : followsCompensationPrinciples true true = true := by decide
example : followsCompensationPrinciples true false = false := by decide

/- 原文
第三十七条　违反本条例第十六条规定，建设单位实施工程降排水未采取措施随意排放的，有关行政主管部门责令其停产停业，限期整改。
-/

/- 工程降排水违规的行政处理。对违反第十六条且实施工程降排水未采取措施随意排放的建设单位，有关行政主管部门责令停产停业及限期整改 -/
def drainageOrders (violatesArticle16 engineeringDrainage arbitraryDischargeWithoutMeasures : Bool) :
    Bool × Bool :=
  let triggered := violatesArticle16 && engineeringDrainage && arbitraryDischargeWithoutMeasures
  (triggered, triggered)

theorem bothOrdersTriggered (violation drainage discharge : Bool) :
    drainageOrders violation drainage discharge = (true, true) ↔
      violation = true ∧ drainage = true ∧ discharge = true := by
  cases violation <;> cases drainage <;> cases discharge <;> decide

example : drainageOrders true true true = (true, true) := by decide
example : drainageOrders true true false = (false, false) := by decide

end LocalLaw.«河北省».«承德市».«承德市水源涵养功能区保护条例»
