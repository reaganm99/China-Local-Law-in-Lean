import Std

/- 《吕梁市文明行为促进条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市文明行为促进条例»

/- 原文
第十四条　公民应当维护生态环境，遵守下列规定：
（一）不得践踏、攀摘、损毁公共绿地的树木、花草；
（二）不得向河道、水库、湖泊等水体和沿岸丢弃废弃物及违法排放污水；
（三）不得在政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地；
（四）不得露天焚烧秸秆、落叶等产生烟尘污染的物质；
（五）不得非法猎捕、交易、运输和食用野生动物；
（六）其他维护生态环境文明行为规范。
-/

/- 第三项。同时处于政府禁止的时段和区域时，不得露天烧烤食品或者为其提供场地 -/
def outdoorBarbecueProhibited (prohibitedPeriod prohibitedArea barbecues providesSite : Bool) : Bool :=
  prohibitedPeriod && prohibitedArea && (barbecues || providesSite)

theorem providingSiteInProhibitedPeriodAndArea :
    outdoorBarbecueProhibited true true false true = true := by decide

example : outdoorBarbecueProhibited true true true false = true := by decide
example : outdoorBarbecueProhibited true false true true = false := by decide
example : outdoorBarbecueProhibited false true false true = false := by decide

/- 原文
第四十一条　市、县（市、区）精神文明建设指导委员会、人民政府及其有关部门应当建立不文明行为公开曝光制度，对情节严重的不文明行为依法予以公开曝光，涉及国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得公开曝光的信息除外。
-/

/- 公开曝光的严重情节门槛和列明的例外。情节严重的不文明行为依法公开曝光，含列明的任一类例外信息时不满足本条曝光条件 -/
def meetsPublicDisclosureCriteria
    (serious stateSecret commercialSecret minorInformation otherwiseBarred : Bool) : Bool :=
  serious && !(stateSecret || commercialSecret || minorInformation || otherwiseBarred)

theorem minorInformationExcludesDisclosure (stateSecret commercialSecret otherwiseBarred : Bool) :
    meetsPublicDisclosureCriteria true stateSecret commercialSecret true otherwiseBarred = false := by
  cases stateSecret <;> cases commercialSecret <;> cases otherwiseBarred <;> decide

example : meetsPublicDisclosureCriteria true false false false false = true := by decide
example : meetsPublicDisclosureCriteria true false true false false = false := by decide
example : meetsPublicDisclosureCriteria false false false false false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市文明行为促进条例»
