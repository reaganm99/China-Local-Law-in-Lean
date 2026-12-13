import Std

/- 《宜昌市非物质文化遗产保护条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2019-01-24，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市非物质文化遗产保护条例»

/- 原文
第三条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、部门负责、社会协同、公众参与，注重真实性、整体性、传承性。
-/

/- 真实性、整体性、传承性三项保护要求。保护工作同时注重真实性、整体性、传承性。 -/
def meetsHeritagePrinciples (authentic integral transmissible : Bool) : Bool :=
  authentic && integral && transmissible

theorem meetsHeritagePrinciples_requires_transmissible (authentic integral transmissible : Bool)
    (h : meetsHeritagePrinciples authentic integral transmissible = true) : transmissible = true := by
  unfold meetsHeritagePrinciples at h
  exact (Bool.and_eq_true_iff.mp h).2

example : meetsHeritagePrinciples true true true = true := by decide
example : meetsHeritagePrinciples true true false = false := by decide

/- 原文
第十二条　对存续状态好、有一定消费群体、具有市场潜力和发展优势的传统技艺、传统美术和传统医药药物炮制类非物质文化遗产代表性项目，在保持传统工艺流程整体性和核心技艺真实性的基础上，县级以上人民政府应当采取下列措施实行生产性保护：
（一）制定生产性保护规划和扶持政策；
（二）建设生产性保护示范基地；
（三）挖掘、记录、整理和研究传统工艺；
（四）开展传统技艺类传承人群研修研习培训；
（五）鼓励、引导社会力量兴办传统工艺企业；
（六）支持、指导传承基地、传承人、农户与行业协会、合作社、公司等合作发展相关产业。
-/

/- 传统美术项目生产性保护及第（一）项。存续状态好、有一定消费群体并具有市场潜力和发展优势的传统美术代表性项目，在保持传统工艺整体性和核心技艺真实性的基础上，县级以上人民政府应制定生产性保护规划和扶持政策。 -/
def requiresProductiveProtectionPlan (representativeTraditionalArt healthy hasConsumers marketPotential developmentAdvantage processIntegrity coreAuthenticity : Bool) : Bool :=
  representativeTraditionalArt && healthy && hasConsumers && marketPotential && developmentAdvantage && processIntegrity && coreAuthenticity

theorem requiresProductiveProtectionPlan_requires_coreAuthenticity (representativeTraditionalArt healthy hasConsumers marketPotential developmentAdvantage processIntegrity coreAuthenticity : Bool)
    (h : requiresProductiveProtectionPlan representativeTraditionalArt healthy hasConsumers marketPotential developmentAdvantage processIntegrity coreAuthenticity = true) : coreAuthenticity = true := by
  unfold requiresProductiveProtectionPlan at h
  exact (Bool.and_eq_true_iff.mp h).2

example : requiresProductiveProtectionPlan true true true true true true true = true := by decide
example : requiresProductiveProtectionPlan true true true true true true false = false := by decide

/- 原文
第二十四条　鼓励和支持非物质文化遗产代表性项目的代表性传承人和保护单位将符合条件的项目依法申请获得国内外的商标、版权、地理标志和民俗文化、传统知识、遗传资源等知识产权保护。
-/

/- 商标保护申请的鼓励和支持。鼓励和支持代表性传承人及保护单位对符合条件的项目依法申请商标保护。 -/
def encouragedTrademarkApplication (eligibleApplicant eligibleProject lawful : Bool) : Bool :=
  eligibleApplicant && eligibleProject && lawful

theorem encouragedTrademarkApplication_requires_lawful (eligibleApplicant eligibleProject lawful : Bool)
    (h : encouragedTrademarkApplication eligibleApplicant eligibleProject lawful = true) : lawful = true := by
  unfold encouragedTrademarkApplication at h
  exact (Bool.and_eq_true_iff.mp h).2

example : encouragedTrademarkApplication true true true = true := by decide
example : encouragedTrademarkApplication true true false = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市非物质文化遗产保护条例»
