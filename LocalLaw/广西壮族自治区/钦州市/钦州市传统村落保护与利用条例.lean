import Std

/- 《钦州市传统村落保护与利用条例》
钦州市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市传统村落保护与利用条例»

/- 原文
第八条　村（居）民委员会应当结合当地实际，依法做好传统村落保护与利用的相关工作：
（一）宣传传统村落保护与利用的有关法律法规和知识；
（二）参与传统村落保护发展规划的编制和实施；
（三）建立村（居）民参与决策、管理、监督机制，调动村（居）民积极性；
（四）依法将传统村落保护与利用事项纳入村规民约或者居民公约，引导村（居）民按照传统村落保护有关规定，合理使用传统建筑；
（五）发现传统建筑有损毁危险或者建（构）筑物不符合传统村落整体风貌的，及时向镇人民政府、街道办事处报告；
（六）收集、保护已经坍塌、散落的传统建筑的构件，并及时向镇人民政府、街道办事处报告；
（七）组织村（居）民开展各种传统文化活动，传承、传播非物质文化遗产；
（八）劝阻和制止违反传统村落保护与利用有关规定的行为，并及时向镇人民政府、街道办事处报告；
（九）协助有关部门落实消防安全、白蚁防治、地质灾害防治等相关措施；
（十）做好传统村落的其他保护与利用工作。
-/

/- 第五项传统村落保护情况报告。村（居）民委员会发现传统建筑有损毁危险或建（构）筑物不符整体风貌时，应及时向镇政府或街道办事处报告。 -/
def villageReportRequired (damageRisk appearanceMismatch : Bool) : Bool :=
  damageRisk || appearanceMismatch

theorem appearanceMismatchRequiresReport :
    villageReportRequired false true = true := by decide

example : villageReportRequired true false = true := by decide
example : villageReportRequired false false = false := by decide

/- 原文
第二十二条　传统建筑的维护修缮，由所有权人或者使用权人负责。所有权人或者使用权人不具备维护修缮能力的，县（区）人民政府应当采取措施进行保护，所有权人或者使用权人应当予以配合。
所有权人或者使用权人自筹资金按照传统村落保护发展规划的要求，对有损毁危险的传统建筑和不符合传统村落整体风貌的建（构）筑物进行改造的，县（区）人民政府可以给予财政补助或者奖励。
-/

/- 县（区）政府的保护义务与权利人配合义务。权利人不具备维护修缮能力时，县（区）政府须采取保护措施，权利人须配合。 -/
def protectiveDutiesMet (canRepair governmentProtected cooperated : Bool) : Bool :=
  canRepair || (governmentProtected && cooperated)

theorem limitedCapacityNeedsCooperation (cooperated : Bool) :
    protectiveDutiesMet false true cooperated = cooperated := by rfl

example : protectiveDutiesMet false true true = true := by decide
example : protectiveDutiesMet false true false = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市传统村落保护与利用条例»
