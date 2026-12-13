import Std

/- 《上海市漕河泾新兴技术开发区条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
-/

namespace LocalLaw.«上海市».«上海市漕河泾新兴技术开发区条例»

/- 原文
第十三条　开发区内一切单位必须遵守国家和本市环境保护的法律、法规，并根据开发区的环境质量和污染物排放等标准，控制污染，处理和处置固体废弃物及有毒物质。
开发区内的一切项目必须是无污染或少污染的项目，并且必须实行防治环境污染的配套设施与主体工程同时设计、同时施工、同时投入使用的原则。
开发区内的企业事业单位，应当优先使用清洁能源。
-/

/- 开发区内项目的污染程度及配套设施同步要求。无污染或少污染的项目还须满足防治环境污染配套设施与主体工程同时设计、施工及投入使用。 -/
def projectRequirementsMet (noPollution lowPollution designedTogether builtTogether commissionedTogether : Bool) : Bool :=
  (noPollution || lowPollution) && designedTogether && builtTogether && commissionedTogether

theorem unsynchronizedCommissioningFails (noPollution lowPollution designedTogether builtTogether : Bool) :
    projectRequirementsMet noPollution lowPollution designedTogether builtTogether false = false := by
  simp [projectRequirementsMet]

example : projectRequirementsMet false true true true true = true := by decide
example : projectRequirementsMet true false true false true = false := by decide

end LocalLaw.«上海市».«上海市漕河泾新兴技术开发区条例»


/- 《上海市漕河泾新兴技术开发区条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
-/

namespace LocalLaw.«上海市».«本级».«上海市漕河泾新兴技术开发区条例».Extra8

/- 原文
第八条　上海市漕河泾新兴技术开发区发展总公司（以下简称开发区总公司）根据本条例和经批准的开发区发展规划，从事开发区的相关工作。
-/

/- 全文。漕河泾开发区总公司依据获批规划在开发区开展相关工作。 -/
def developmentCompanyMandate8 (namedDevelopmentCompany approvedDevelopmentPlan developmentZoneWork : Bool) : Bool := namedDevelopmentCompany && approvedDevelopmentPlan && developmentZoneWork
theorem developmentCompanyMandate8Positive : developmentCompanyMandate8 true true true = true := rfl
example : developmentCompanyMandate8 true true true = true := rfl
example : developmentCompanyMandate8 true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市漕河泾新兴技术开发区条例».Extra8
