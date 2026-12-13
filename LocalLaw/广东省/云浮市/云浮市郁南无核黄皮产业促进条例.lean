import Std

/- 《云浮市郁南无核黄皮产业促进条例》
云浮市人民代表大会常务委员会 · 索引公布日 2025-12-18，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市郁南无核黄皮产业促进条例»

/- 原文
第十一条　市、郁南县人民政府应当促进郁南无核黄皮产业科技创新，推动产学研用协同发展。鼓励和支持郁南无核黄皮生产经营者与高等院校、科研机构共同建设重点实验室、工程技术研究中心、专家工作站等科研平台，开展郁南无核黄皮苗木繁育、种植、保鲜、加工、贮藏、运输、中药应用研究开发等领域的关键技术以及设备、产品的研发和推广。
-/

/- 市和郁南县政府的产业工作职责。促进产业科技创新并推动产学研用协同发展。 -/
def innovationDuties (innovation cooperation : Bool) : Bool :=
  innovation && cooperation

theorem collaborationAlsoRequired : innovationDuties true false = false := by decide

example : innovationDuties true true = true := by decide
example : innovationDuties false true = false := by decide

/- 原文
第十三条　市、郁南县人民政府可以按照国家有关规定设立郁南无核黄皮产业发展基金，引导和鼓励社会资本投入，扶持生产经营者发展，加强对重大病虫疫情、气象灾害和价格异常剧烈波动等风险的应对，促进产业升级发展。
鼓励银行等金融机构针对郁南无核黄皮产业特点，创新推出普惠金融产品，优化金融服务方式，简化贷款审批流程，增加信贷投放，降低综合融资成本。
鼓励保险机构根据郁南无核黄皮产业发展的需要，开发郁南无核黄皮气象指数保险等保险品种，帮助郁南无核黄皮生产经营者提升抵御风险能力。支持郁南无核黄皮生产经营者参加政策性保险或者商业保险。
-/

/- 产业发展基金的设立条件。市、郁南县人民政府可按照国家有关规定设立产业发展基金。 -/
def fundEstablishmentAllowed (designatedGovernment nationalRulesSatisfied : Bool) : Bool :=
  designatedGovernment && nationalRulesSatisfied

theorem nationalRulesApply : fundEstablishmentAllowed true false = false := by decide

example : fundEstablishmentAllowed true true = true := by decide
example : fundEstablishmentAllowed false true = false := by decide

/- 原文
第十五条　从事郁南无核黄皮苗木生产、经营的单位和个人，应当依法取得林草种子生产经营许可证。
销售的郁南无核黄皮苗木应当符合国家或者行业标准，附有符合法定标注内容的标签和使用说明，标签和使用说明内容应当与销售的苗木相符。调运郁南无核黄皮苗木，应当依法取得植物检疫证书。
-/

/- 苗木生产经营许可及销售标注要求。依法持有生产经营许可证，销售时符合国家或者行业标准，附有法定内容标签和使用说明且与苗木相符。 -/
def seedlingSaleRequirements (licensed meetsStandard legalDocuments matchGoods : Bool) : Bool :=
  licensed && meetsStandard && legalDocuments && matchGoods

theorem saleDocumentsMustMatch : seedlingSaleRequirements true true true false = false := by decide

example : seedlingSaleRequirements true true true true = true := by decide
example : seedlingSaleRequirements false true true true = false := by decide

end LocalLaw.«广东省».«云浮市».«云浮市郁南无核黄皮产业促进条例»
