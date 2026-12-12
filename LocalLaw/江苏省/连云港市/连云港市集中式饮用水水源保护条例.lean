import Std

/- 《连云港市集中式饮用水水源保护条例》
连云港市人民代表大会常务委员会 · 索引公布日 2018-12-03，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市集中式饮用水水源保护条例»

/- 原文
第二条　本市行政区域内集中式饮用水水源的保护和监督管理工作，适用本条例。
地下水饮用水水源的保护和监督管理工作，按照有关法律、法规执行。
本条例所称集中式饮用水水源，是指日供水量一千吨以上或者服务人口一万人以上的河流、湖泊、水库、渠道等地表水水源。
-/

/- 第三款的地表水水源口径。日供水量至少一千吨或服务人口至少一万人，且须为地表水水源。 -/
def coveredSupplySource (surface : Bool) (tons residents : Nat) : Prop :=
  surface = true ∧ (1000 ≤ tons ∨ 10000 ≤ residents)

theorem surface_source_qualifies_at_either_threshold (tons residents : Nat)
    (h : 1000 ≤ tons ∨ 10000 ≤ residents) :
    coveredSupplySource true tons residents := ⟨rfl, h⟩

example : coveredSupplySource true 999 10000 := by unfold coveredSupplySource; decide
example : ¬ coveredSupplySource true 999 9999 := by unfold coveredSupplySource; decide
example : ¬ coveredSupplySource false 1000 10000 := by unfold coveredSupplySource; decide

/- 原文
第十九条　在集中式饮用水水源一级保护区内，除第十七、十八条禁止的行为外，禁止下列行为:
（一）新建、改建、扩建与供水设施和保护水源无关的其他建设项目；
（二）在滩地、堤坡种植农作物；
（三）设置鱼罾、鱼簖或者以其他方式从事渔业捕捞；
（四）停靠船舶、排筏；
（五）旅游、游泳、垂钓；
（六）其他可能污染饮用水水体的行为。
-/

/- 第（一）项的建设项目禁令。一级保护区内新建、改建或扩建与供水设施和保护水源均无关的项目，适用本项禁令。 -/
def unrelatedProjectBan (firstZone construction supplyRelated protectionRelated : Bool) : Bool :=
  firstZone && construction && !supplyRelated && !protectionRelated

theorem water_supply_connection_excludes_project_ban (construction protectionRelated : Bool) :
    unrelatedProjectBan true construction true protectionRelated = false := by
  cases construction <;> cases protectionRelated <;> decide

example : unrelatedProjectBan true true false false = true := by decide
example : unrelatedProjectBan true true false true = false := by decide
example : unrelatedProjectBan false true false false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市集中式饮用水水源保护条例»
