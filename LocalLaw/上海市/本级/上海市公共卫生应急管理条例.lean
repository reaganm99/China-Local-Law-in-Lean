import Std

/- 《上海市公共卫生应急管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
-/

namespace LocalLaw.«上海市».«上海市公共卫生应急管理条例»

/- 原文
第七十六条　各级人民政府应当通过多元化解矛盾纠纷机制，引导公众通过调解、仲裁等非诉讼途径，化解因公共卫生事件引发的矛盾纠纷。
本市建立公共卫生事件法律服务应急保障机制。鼓励律师、公证、司法鉴定等行业协会组建专业团队，健全快速通道，为公众提供及时、便捷的公共法律服务。因公共卫生事件造成经营或者生活困难、提出法律援助需求的，可以免于经济状况审查，优先受理、快速办理。
-/

/- 第三款法律援助经济状况审查豁免。公共卫生事件造成经营或生活困难，且提出法律援助需求时，可以免于经济状况审查。 -/
def reviewWaiverApplies (businessHardship livingHardship requestsAid : Bool) : Bool :=
  (businessHardship || livingHardship) && requestsAid

theorem noHardshipBlocksReviewWaiver (requestsAid : Bool) :
    reviewWaiverApplies false false requestsAid = false := by
  cases requestsAid <;> rfl

example : reviewWaiverApplies false true true = true := rfl
example : reviewWaiverApplies true false false = false := rfl

end LocalLaw.«上海市».«上海市公共卫生应急管理条例»


/- 《上海市公共卫生应急管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
-/

namespace LocalLaw.«上海市».«本级».«上海市公共卫生应急管理条例».Extra65

/- 原文
第六十五条　公共卫生领域的预防、应急准备、应急处置等所需经费，列入各级人民政府财政预算予以保障。
-/

/- 全文。公共卫生预防、准备或处置经费列入各级财政预算。 -/
def publicHealthEmergencyBudget65 (governmentFiscalBudget prevention preparedness response : Bool) : Bool := governmentFiscalBudget && (prevention || preparedness || response)
theorem publicHealthEmergencyBudget65Positive : publicHealthEmergencyBudget65 true false false true = true := rfl
example : publicHealthEmergencyBudget65 true false false true = true := rfl
example : publicHealthEmergencyBudget65 false false false true = false := rfl

/- 原文
第六十六条　本市加大科研投入力度，加强公共卫生科技攻关体系和能力建设，鼓励、扶持科研机构和有关企业研究开发用于公共卫生事件预防与处置的技术和设备，加快疫苗、诊断试剂、医疗器械与药品研发，推进病原学与流行病学研究。
-/

/- 行政支持对象。本市扶持科研机构及有关企业开展公共卫生预防处置领域研究。 -/
def publicHealthResearchSupport66 (municipalSupport researchInstitution relevantEnterprise publicHealthPreventionOrResponse : Bool) : Bool := municipalSupport && (researchInstitution || relevantEnterprise) && publicHealthPreventionOrResponse
theorem publicHealthResearchSupport66Positive : publicHealthResearchSupport66 true false true true = true := rfl
example : publicHealthResearchSupport66 true false true true = true := rfl
example : publicHealthResearchSupport66 false false true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市公共卫生应急管理条例».Extra65
