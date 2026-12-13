import Std

/- 《赣州市科技创新促进条例》
赣州市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市科技创新促进条例»

/- 原文
第七条　市人民政府应当在有色金属、生物医药等领域，发挥中国科学院赣江创新研究院、中国稀土集团、赣南创新与转化医学研究院等国家级平台作用，依托科研机构、高等学校、科技领军企业等科技力量，培育和建设全国重点实验室、省实验室，推进国家实验室赣州基地建设，根据创新链、产业链布局需要建设重大科技基础设施，支持开展战略性、前瞻性基础研究和关键核心技术攻关。
-/

/- 市级科技创新平台和基础设施的政策义务。发挥国家级平台作用，依托科技力量推进重点实验室、省实验室和国家实验室赣州基地，支持基础研究和核心技术攻关，并按布局需要建设重大科技基础设施。 -/
def article7InfrastructureDue (innovationLayoutNeeds industryLayoutNeeds : Bool) : Bool :=
  innovationLayoutNeeds || industryLayoutNeeds

theorem article7_infrastructure_depends_on_layout :
    article7InfrastructureDue false false = false := rfl

example : article7InfrastructureDue false true = true := rfl
example : article7InfrastructureDue false false = false := rfl

def article7ResearchSupport (platforms scientificPartners keyLabs provincialLabs nationalLabBase basicResearch coreTechnology : Bool) : Bool :=
  platforms && scientificPartners && keyLabs && provincialLabs && nationalLabBase &&
  basicResearch && coreTechnology

/- 原文
第三十四条　利用财政性资金设立的科研机构、高等学校、医疗卫生机构等有关负责人履行了勤勉尽责义务，严格执行决策、公示等管理制度，未牟取非法利益或者未恶意串通的，可以免予追究其在科研项目管理与实施、科技成果转化以及职务科技成果赋权中的决策失误责任。
科学技术人员承担探索性强、风险度高的财政性资金资助的科技研究开发项目，原始记录等能够证明已经履行了勤勉尽责义务仍不能完成该项目的，予以免责。
-/

/- 财政性科研事项的决策容错和项目免责。按主体区分负责人决策失误的可免责条件与未完成高风险探索项目的科研人员免责条件。 -/
def article34DecisionMayExempt (coveredLeader diligent procedureCompliant noIllicitBenefit noCollusion : Bool) : Bool :=
  coveredLeader && diligent && procedureCompliant && (noIllicitBenefit || noCollusion)

def article34ResearchExempt (funded exploratory highRisk diligenceProven unfinished : Bool) : Bool :=
  funded && exploratory && highRisk && diligenceProven && unfinished

theorem article34_research_needs_evidence (f e r u : Bool) :
    article34ResearchExempt f e r false u = false := by
  cases f <;> cases e <;> cases r <;> rfl

example : article34DecisionMayExempt true true true false true = true := rfl
example : article34DecisionMayExempt true true false true true = false := rfl
example : article34ResearchExempt true true true true true = true := rfl
example : article34ResearchExempt true true false true true = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市科技创新促进条例»
