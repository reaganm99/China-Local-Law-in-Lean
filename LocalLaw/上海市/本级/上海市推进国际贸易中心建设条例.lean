import Std

/- 《上海市推进国际贸易中心建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
-/

namespace LocalLaw.«上海市».«上海市推进国际贸易中心建设条例»

/- 原文
第十九条　市商务部门会同新闻出版、电影、文化旅游、交通、地方金融监管、司法行政、财政等部门推动旅游、运输等传统服务贸易和知识产权、金融保险、专业服务等知识密集型服务贸易发展，推动服务贸易与现代服务业等融合协调发展。
市商务部门应当会同经济信息化等部门制定并发布本市服务贸易促进指导目录，对目录内符合相应标准的服务贸易经营者和项目予以支持。
-/

/- 第十九条第二款对服务贸易经营者和项目的支持。支持对象须同时列入指导目录并符合相应标准 -/
def meetsCatalogSupportCriteria (listed meetsStandards : Bool) : Bool :=
  listed && meetsStandards

theorem catalogListingInsufficientWithoutStandards (listed : Bool) :
    meetsCatalogSupportCriteria listed false = false := by
  cases listed <;> rfl

example : meetsCatalogSupportCriteria true true = true := rfl
example : meetsCatalogSupportCriteria true false = false := rfl
example : meetsCatalogSupportCriteria false true = false := rfl

end LocalLaw.«上海市».«上海市推进国际贸易中心建设条例»


/- 《上海市推进国际贸易中心建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
-/

namespace LocalLaw.«上海市».«本级».«上海市推进国际贸易中心建设条例».Extra32

/- 原文
第三十二条　本市加强数字贸易领域国际交流合作，推动行业组织、企业等参与数字贸易国际规则与标准制定，支持在中国（上海）自由贸易试验区临港新片区建设国际数据经济产业园和国际数据与算力服务、跨境数字信任、数据治理等联合实验室。
-/

/- 全文。促进数字贸易国际合作、组织参与标准制定及临港产业平台建设。 -/
def digitalTradeInternational32 (municipalDigitalTrade internationalCooperation organizationStandardsParticipation eligibleLingangPlatform : Bool) : Bool := municipalDigitalTrade && (internationalCooperation || organizationStandardsParticipation || eligibleLingangPlatform)
theorem digitalTradeInternational32Positive : digitalTradeInternational32 true false false true = true := rfl
example : digitalTradeInternational32 true false false true = true := rfl
example : digitalTradeInternational32 false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市推进国际贸易中心建设条例».Extra32
