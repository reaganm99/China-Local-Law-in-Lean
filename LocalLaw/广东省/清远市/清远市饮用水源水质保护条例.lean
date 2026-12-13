import Std

/- 《清远市饮用水源水质保护条例》
清远市人民代表大会常务委员会 · 索引公布日 2019-04-11，施行日 2019-04-11
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
-/

namespace LocalLaw.«广东省».«清远市».«清远市饮用水源水质保护条例»

/- 原文
第六条　村（居）民委员会在政府及有关主管部门指导下做好本地饮用水源水质保护工作，组织村（居）民制定保护饮用水源水质的村规民约或者居民公约，动员村（居）民积极参与饮用水源水质保护工作。
-/

/- 村（居）民委员会组织制定水质保护公约及动员参与。以组织制定村规民约或居民公约之一，并动员参与，作为该条所列两项工作。 -/
def committeeWork (villageRules residentsAgreement mobilized : Bool) : Bool :=
  (villageRules || residentsAgreement) && mobilized

theorem residentsAgreementRequiresMobilization (mobilized : Bool) :
    committeeWork false true mobilized = mobilized := by rfl

example : committeeWork false true true = true := by decide
example : committeeWork true false false = false := by decide

/- 原文
第三十六条　违反本条例第十八条规定，第十九条规定在饮用水源一级、二级保护区内采用炼山、全垦方式更新造林，滥用抗生素、激素类化学药品或者使用冰鲜杂鱼虾饲料进行水产养殖的，按照国家有关法律法规处理。
违反本条例第十九条规定设置排污口，第二十一条第三项规定建设畜禽养殖场、养殖小区，第二十一条第四项、第五项、第十二项、第十三项规定，第二十二条规定的，按照国家、省相关法律法规处理。
-/

/- 违反第十九条规定设置排污口的法律转介。设置排污口违反第十九条时，适用国家、省相关法律法规的处理路径。 -/
inductive OutletDisposition where
  | nationalAndProvincialRules
  | outsideThisClause
  deriving DecidableEq

def outletDisposition (outletEstablished violatesArticle19 : Bool) : OutletDisposition :=
  if outletEstablished && violatesArticle19 then
    .nationalAndProvincialRules
  else
    .outsideThisClause

theorem prohibitedOutletUsesNationalAndProvincialRules :
    outletDisposition true true = .nationalAndProvincialRules := by decide

example : outletDisposition true true = .nationalAndProvincialRules := by decide
example : outletDisposition true false = .outsideThisClause := by decide

/- 原文
第三十七条　本条例下列用语的含义：
（一）饮用水源保护范围，是指饮用水源保护区、准保护区、备用饮用水源保护区和分散式饮用水源地保护范围。
（二）集中式饮用水源，是指供水人口1000人以上的饮用水源。
（三）分散式饮用水源，是指供水人口50人以上1000人以下的饮用水源。
-/

/- 集中式饮用水源的供水人口条件。集中式饮用水源的供水人口达到一千人。 -/
def centralizedPopulation (population : Nat) : Bool :=
  decide (1000 ≤ population)

theorem centralizedThresholdIncludesOneThousand :
    centralizedPopulation 1000 = true := by decide

example : centralizedPopulation 1001 = true := by decide
example : centralizedPopulation 999 = false := by decide

end LocalLaw.«广东省».«清远市».«清远市饮用水源水质保护条例»
