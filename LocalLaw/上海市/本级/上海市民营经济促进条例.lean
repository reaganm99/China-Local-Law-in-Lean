import Std

/- 《上海市民营经济促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-10-20
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
-/

namespace LocalLaw.«上海市».«上海市民营经济促进条例»

/- 原文
第十四条　本市完善公共资源交易管理制度，加强公共资源交易平台建设，平等设立各类经济组织参与公共资源交易条件，优化交易服务流程，依法公开公共资源交易规则、流程、结果、监管和信用等信息，保障各类经济组织公平参与公共资源交易。
除法律、行政法规或者国家另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
-/

/- 第二款。列入公共资源交易目录的项目，除法律、行政法规或者国家另有规定外，须依法在公共资源交易平台采用竞争性方式交易。 -/
def requiresCompetitivePlatform (listed lawException regulationException nationalException : Bool) : Bool :=
  listed && !(lawException || regulationException || nationalException)

theorem listed_project_without_exception_requires_competitive_platform :
    requiresCompetitivePlatform true false false false = true := rfl

example : requiresCompetitivePlatform true false false false = true := rfl

example : requiresCompetitivePlatform true false true false = false := rfl

end LocalLaw.«上海市».«上海市民营经济促进条例»


/- 《上海市民营经济促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-10-20
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
-/

namespace LocalLaw.«上海市».«本级».«上海市民营经济促进条例».Extra41

/- 原文
第四十一条　鼓励民营经济组织深度融入全球创新网络，通过举办国际科技交流活动、共建联合实验室和研发基地、建立海外研发中心和孵化载体等方式，参与全球科技创新合作，提高科技创新的国际化水平。
-/

/- 全文。鼓励民营组织以法定列举途径参加全球科技合作。 -/
def privateInternationalInnovation41 (privateEconomyOrganization internationalExchange jointLabOrBase overseasResearchCenter incubation globalInnovation : Bool) : Bool := privateEconomyOrganization && (internationalExchange || jointLabOrBase || overseasResearchCenter || incubation) && globalInnovation
theorem privateInternationalInnovation41Positive : privateInternationalInnovation41 true false true false false true = true := rfl
example : privateInternationalInnovation41 true false true false false true = true := rfl
example : privateInternationalInnovation41 false false true false false true = false := rfl

/- 原文
第四十五条　本市依托中国（上海）国际贸易单一窗口，为民营经济组织开展国际贸易提供通关物流全流程电子化服务，提升贸易融资、信用保险、出口退税等业务便利化水平。
-/

/- 全文。依托单一窗口为民营组织提供电子化通关物流服务。 -/
def privateTradeWindow45 (privateOrganization internationalTrade singleWindow paperlessCustomsLogistics : Bool) : Bool := privateOrganization && internationalTrade && singleWindow && paperlessCustomsLogistics
theorem privateTradeWindow45Positive : privateTradeWindow45 true true true true = true := rfl
example : privateTradeWindow45 true true true true = true := rfl
example : privateTradeWindow45 true true true false = false := rfl

/- 原文
第五十一条　民营经济组织中的中国共产党的组织和党员，按照中国共产党章程和有关党内法规开展党的活动，在促进民营经济组织健康发展中发挥党组织的政治引领作用和党员先锋模范作用。
-/

/- 全文。民营经济中党组织和党员依章程法规开展活动。 -/
def privatePartyOrganization51 (privateEconomyOrganization partyOrganization partyMember followsPartyRules : Bool) : Bool := privateEconomyOrganization && (partyOrganization || partyMember) && followsPartyRules
theorem privatePartyOrganization51Positive : privatePartyOrganization51 true false true true = true := rfl
example : privatePartyOrganization51 true false true true = true := rfl
example : privatePartyOrganization51 true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市民营经济促进条例».Extra41
