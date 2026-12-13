import Std

/- 《山西省汾河流域水污染防治条例》
山西省人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
-/

namespace LocalLaw.«山西省».«本级».«山西省汾河流域水污染防治条例»

/- 原文
第二十七条　省人民政府环境保护行政主管部门和汾河流域市、县（市、区）人民政府环境保护行政主管部门，应当在当地主要媒体上，定期公布排放污染物超过国家或者地方规定的排放标准，或者污染物排放总量超过规定限额的单位的名单。
-/

/- 排放超限名单公布。主管部门在当地主要媒体定期公布排放标准或排放总量超限单位的名单 -/
def listForPublication (exceedsStandard exceedsTotalLimit : Bool) : Bool :=
  exceedsStandard || exceedsTotalLimit

theorem either_excess_requires_listing (exceedsStandard exceedsTotalLimit : Bool)
    (h : exceedsStandard = true ∨ exceedsTotalLimit = true) :
    listForPublication exceedsStandard exceedsTotalLimit = true := by
  rcases h with h | h
  · simp [listForPublication, h]
  · simp [listForPublication, h]

example : listForPublication false true = true := by decide
example : listForPublication false false = false := by decide

/- 原文
第二十九条　违反本条例有关规定，《中华人民共和国水污染防治法》等有关法律、行政法规有处罚规定的，从其规定。
-/

/- 违反本条例时的处罚依据。存在本条例有关违规且法律或行政法规已有处罚规定时从其规定 -/
def followExternalPenalty (ordinanceViolated statutoryPenalty administrativePenalty : Bool) : Bool :=
  ordinanceViolated && (statutoryPenalty || administrativePenalty)

theorem existing_penalty_rule_applies (lawPenalty regulationPenalty : Bool)
    (h : lawPenalty = true ∨ regulationPenalty = true) :
    followExternalPenalty true lawPenalty regulationPenalty = true := by
  rcases h with h | h
  · simp [followExternalPenalty, h]
  · simp [followExternalPenalty, h]

example : followExternalPenalty true false true = true := by decide
example : followExternalPenalty false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省汾河流域水污染防治条例»
