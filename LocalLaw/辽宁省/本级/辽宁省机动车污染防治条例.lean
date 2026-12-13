import Std

/- 《辽宁省机动车污染防治条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省机动车污染防治条例»

/- 原文
第二十五条　违反本条例规定，生产、进口、销售不符合规定标准的机动车和车用燃油、燃气的，由市场监督管理部门依照有关法律、法规规定予以处罚。
-/

/- 市场监督管理部门的处罚职责。核查生产、进口、销售与产品不符合规定标准的条件，具体处罚依有关法律法规。 -/
inductive MarketConduct where
  | produce | importProduct | sell | useProduct

def marketPenaltyRoute (meetsStandard : Bool) : MarketConduct → Bool
  | .produce | .importProduct | .sell => !meetsStandard
  | .useProduct => false

theorem regulatedTransactionsRequireNoncompliance (meetsStandard : Bool) :
    (marketPenaltyRoute meetsStandard .produce = true ∧
      marketPenaltyRoute meetsStandard .importProduct = true ∧
      marketPenaltyRoute meetsStandard .sell = true) ↔ meetsStandard = false := by
  cases meetsStandard <;> decide

example : marketPenaltyRoute false .sell = true := rfl
example : marketPenaltyRoute false .useProduct = false := rfl
example : marketPenaltyRoute true .produce = false := rfl

/- 原文
第三十一条　生态环境、公安、交通运输、质量技术监督、工业和信息化、市场监督管理等行政管理部门及其工作人员，在机动车污染防治监督管理工作中，有下列行为之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）不按照规定办理机动车登记的；
（二）对机动车排放检验机构及其检验行为，不履行监督管理职责的；
（三）对未经检验合格的，核发安全技术检验合格标志的；
（四）违反规定要求机动车所有人和使用人到指定的检验机构进行排放检验的；
（五）对生产、进口、销售不符合规定标准的机动车和车用燃油、燃气的行为不依法查处的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 第五项的行政纠正和处分。限机动车污染防治监督管理工作中对不符合规定标准的机动车和车用燃油、燃气生产进口销售行为不依法查处的情形。 -/
def marketEnforcementOmission (conduct : MarketConduct)
    (meetsStandard handledAccordingToLaw : Bool) : Bool :=
  marketPenaltyRoute meetsStandard conduct && !handledAccordingToLaw

theorem failureToEnforceRequiresCoveredViolation
    (conduct : MarketConduct) (meetsStandard handledAccordingToLaw : Bool)
    (omission : marketEnforcementOmission conduct meetsStandard handledAccordingToLaw = true) :
    meetsStandard = false ∧ handledAccordingToLaw = false := by
  cases conduct <;> cases meetsStandard <;> cases handledAccordingToLaw <;>
    simp_all [marketEnforcementOmission, marketPenaltyRoute]

example : marketEnforcementOmission .sell false false = true := rfl
example : marketEnforcementOmission .sell false true = false := rfl
example : marketEnforcementOmission .sell true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省机动车污染防治条例»
