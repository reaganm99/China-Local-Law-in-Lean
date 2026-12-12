import Std

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1997-02-20，施行日 1997-02-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国标准化法》办法»

/- 原文
第十一条　地方标准发布后，自治区人民政府标准化行政主管部门应当在三十日内，分别向国务院标准化行政主管部门和有关行政主管部门备案。地方标准在相应的国家标准、行业标准实施后，自行废止。法律、行政法规另有规定的除外。
-/

/- 地方标准自行废止。相应国家标准或行业标准实施后，地方标准自行废止，法律或行政法规另有规定的除外。 -/
def automaticallyRepealed (nationalImplemented industryImplemented statutoryException : Bool) : Bool :=
  (nationalImplemented || industryImplemented) && !statutoryException

theorem exceptionPreventsAutomaticRepeal (nationalImplemented industryImplemented : Bool) :
    automaticallyRepealed nationalImplemented industryImplemented true = false := by
  simp [automaticallyRepealed]

example : automaticallyRepealed false true false = true := by decide
example : automaticallyRepealed false false false = false := by decide
example : automaticallyRepealed true true true = false := by decide

/- 原文
第十二条　企业产品没有国家标准、行业标准和地方标准的，企业应当制定企业标准，作为组织生产、检验和经销活动的依据；已有国家标准、行业标准或地方标准的，鼓励企业制定严于国家标准、行业标准和地方标准的企业标准，在企业内部适用。
-/

/- 企业产品标准制定。企业产品同时没有国家标准、行业标准和地方标准时，企业应制定企业标准。 -/
def enterpriseStandardRequired (national industry localStandard : Bool) : Bool :=
  !(national || industry || localStandard)

theorem enterpriseStandardRequiredExactlyWhenNoExistingStandard (national industry localStandard : Bool) :
    enterpriseStandardRequired national industry localStandard = true ↔
      national = false ∧ industry = false ∧ localStandard = false := by
  cases national <;> cases industry <;> cases localStandard <;> decide

example : enterpriseStandardRequired false false false = true := by decide
example : enterpriseStandardRequired false false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国标准化法》办法»
