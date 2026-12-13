import Std

/- 《辽宁省市场中介组织管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2011-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省市场中介组织管理条例»

/- 原文
第十六条　中介组织提供中介服务，除即时清结的业务外，应当依法与委托人订立书面合同。
-/

/- 中介服务书面合同义务。提供中介服务时，即时清结的业务除外 -/
def writtenContractRequired (providesIntermediaryService settlesImmediately : Bool) : Bool :=
  providesIntermediaryService && !settlesImmediately
theorem immediateSettlementException (provides : Bool) :
    writtenContractRequired provides true = false := by
  cases provides <;> decide
example : writtenContractRequired true false = true := by decide
example : writtenContractRequired true true = false := by decide
example : writtenContractRequired false false = false := by decide

/- 原文
第二十六条　省、市人民政府设立的信用信息征集机构应当依照有关规定征集中介组织及其从业人员的信用数据，建立中介组织信用数据库，设立中介组织信用网站，与行政管理部门的信用档案实现互联，依照有关规定公开中介组织及其从业人员的信用信息，保证社会对中介组织及其从业人员信用信息共享。
-/

/- 省、市人民政府设立的信用信息征集机构。对中介组织及其从业人员信用信息的公开应依照有关规定 -/
def disclosureRequired (establishedByProvinceOrCity intermediaryCredit disclosureUnderRules : Bool) : Bool :=
  establishedByProvinceOrCity && intermediaryCredit && disclosureUnderRules
theorem noDisclosureDutyOutsideRules (established credit : Bool) :
    disclosureRequired established credit false = false := by
  cases established <;> cases credit <;> decide
example : disclosureRequired true true true = true := by decide
example : disclosureRequired true true false = false := by decide
example : disclosureRequired false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省市场中介组织管理条例»
