import Std

/- 《常德市促进合成生物制造产业发展若干规定》
常德市人民代表大会常务委员会 · 索引公布日 2025-08-20，施行日 2025-08-20
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
-/

namespace LocalLaw.«湖南省».«常德市».«常德市促进合成生物制造产业发展若干规定»

/- 原文
第一条　为了促进本市合成生物制造产业高质量发展，建设国家级产业集群，打造常德经济发展新引擎，根据有关法律、行政法规，结合本市实际，制定本规定。
-/

/- 制定目的中的经济目标。建设国家级产业集群和打造常德经济发展新引擎均属本条列举目的。 -/
inductive EconomicGoal where
  | nationalCluster | localGrowthEngine | householdSubsidy

def statedEconomicGoal : EconomicGoal → Bool
  | .nationalCluster | .localGrowthEngine => true
  | .householdSubsidy => false

theorem nationalClusterIsStatedGoal : statedEconomicGoal .nationalCluster = true := rfl

example : statedEconomicGoal .localGrowthEngine = true := rfl
example : statedEconomicGoal .householdSubsidy = false := rfl

/- 原文
第二条　本规定适用于本市以生物基材料代替化石基材料，以生物技术代替传统化工技术改造或者创造新的生物元件、组件和生物系统，在生物医药、生物化工和材料、生物农业和新食品、生物能源和环保以及相关领域进行的研发、生产、服务等活动。
-/

/- 地域条件。适用范围中的本市条件与活动类型同时满足。 -/
def withinScope (inCity coveredActivity : Bool) : Bool :=
  inCity && coveredActivity

theorem outsideCityFailsScope (coveredActivity : Bool) :
    withinScope false coveredActivity = false := rfl

example : withinScope true true = true := rfl
example : withinScope false true = false := rfl

/- 原文
第四条　市人民政府和有关县（市、区）人民政府应当通过产业链招商、资本招商、科技招商、应用场景招商等方式引进合成生物制造产业项目，重点引进国内外合成生物制造领域头部企业、高端研发机构和重大产业项目。
鼓励院士专家、企业家、创投机构、商会、协会开展合成生物制造产业招商引资工作，贡献突出的，由市人民政府和有关县（市、区）人民政府给予奖励。
-/

/- 奖励机关。市人民政府与有关县（市、区）人民政府为本条所列奖励机关。 -/
inductive Government where
  | city | relevantCounty | unrelatedCounty

def listedAwardAuthority : Government → Bool
  | .city | .relevantCounty => true
  | .unrelatedCounty => false

theorem unrelatedCountyNotAwardAuthority :
    listedAwardAuthority .unrelatedCounty = false := rfl

example : listedAwardAuthority .city = true := rfl
example : listedAwardAuthority .unrelatedCounty = false := rfl

/- 原文
第七条　推动外地科创主体在本市设立成果转化基地，支持合成生物制造产业中试转化基地建设，对省级以上中试转化基地，给予财政支持。
支持校企联合开展订单式研发转化，支持企业通过购买、转让、许可、作价入股等方式转化实施高质量发明专利，成效显著的，给予财政支持。
-/

/- 发明专利实施财政支持条件。对企业转化实施高质量发明专利的情形，本款把成效显著作为给予财政支持的条件。 -/
def meetsPatentSupportConditions
    (implementedHighQualityPatent significantResults : Bool) : Bool :=
  implementedHighQualityPatent && significantResults

theorem noSignificantResultsFailsPatentSupport (implemented : Bool) :
    meetsPatentSupportConditions implemented false = false := by
  cases implemented <;> rfl

example : meetsPatentSupportConditions true true = true := rfl
example : meetsPatentSupportConditions true false = false := rfl

/- 原文
第八条　支持合成生物制造龙头企业发展壮大，鼓励龙头企业带动产业链上下游研发设计、中试验证、生产制造等环节互联互通。
支持合成生物制造企业专注酶制剂、医药中间体及制药原料、动植保药物及制剂、新食品及保健品、医美原料及制剂、生物基材料、天然产物及衍生物等细分领域，培育一批制造业单项冠军企业、专精特新企业、独角兽企业。
支持合成生物制造企业上市，建立上市挂牌后备企业资源库，做好企业上市梯度培育和分类指导。
支持合成生物制造企业智能化改造、数字化转型、绿色化发展，鼓励化工、医药、食品等传统制造企业向合成生物制造转型。
-/

/- 上市支持。上市挂牌后备企业资源库、上市梯度培育和分类指导为本款列举措施。 -/
inductive ListingMeasure where
  | reserveDatabase | stagedDevelopment | classifiedGuidance | guaranteedListing

def listedMeasure : ListingMeasure → Bool
  | .reserveDatabase | .stagedDevelopment | .classifiedGuidance => true
  | .guaranteedListing => false

theorem classifiedGuidanceListed : listedMeasure .classifiedGuidance = true := rfl

example : listedMeasure .reserveDatabase = true := rfl
example : listedMeasure .guaranteedListing = false := rfl

/- 原文
第九条　支持检验检测机构的引进和建设，鼓励检验检测机构开展技术研发、提升检验检测能力、创新服务模式、申请国际国内实验室认证等专项资质，成效显著的，给予财政支持。
财政出资设立的检验检测机构应当对合成生物制造企业委托的产品检验检测相关费用给予优惠。鼓励有条件的检验检测机构对合成生物制造企业适当减免检验检测相关费用。
-/

/- 委托检验检测费用优惠。财政出资设立的检验检测机构应当对本条所指企业委托的产品检验检测相关费用给予优惠。 -/
def mandatoryFeePreference (publiclyEstablished qualifyingCommission : Bool) : Bool :=
  publiclyEstablished && qualifyingCommission

theorem noPublicFundingFailsMandatoryPreference (commission : Bool) :
    mandatoryFeePreference false commission = false := rfl

example : mandatoryFeePreference true true = true := rfl
example : mandatoryFeePreference false true = false := rfl

/- 原文
第十五条　市人民政府、有关县（市、区）人民政府及其有关部门应当建立环境智慧监管平台，健全生物安全风险监测预警体系，提升生物安全防控能力。支持合成生物制造企业和工业园区配套建设危险废物收集、贮存、利用、处置中心等基础设施。从事合成生物制造领域研发、生产、服务等活动，不得危害公众健康、国家安全和社会公共利益。
-/

/- 公共利益限制。本条禁止相关活动危害公众健康、国家安全和社会公共利益。 -/
def prohibitedHarm (publicHealth nationalSecurity publicInterest : Bool) : Bool :=
  publicHealth || nationalSecurity || publicInterest

theorem publicInterestHarmTriggersProhibition (health security : Bool) :
    prohibitedHarm health security true = true := by
  cases health <;> cases security <;> rfl

example : prohibitedHarm false false true = true := rfl
example : prohibitedHarm false false false = false := rfl

/- 原文
第十六条　优化合成生物制造企业营商环境，禁止选择性执法、趋利性执法，禁止巧立名目收取检验、检测、认证等费用，禁止强制企业接受指定服务，禁止以调研考察名义干扰企业正常运营。
合成生物制造企业在生产经营活动中实施轻微违法行为并及时改正，没有造成危害后果的，不予行政处罚。初次违法且危害后果轻微并及时改正的，可以不予行政处罚。
-/

/- 应当不予行政处罚。违法行为轻微、及时改正且没有造成危害后果时不予行政处罚。 -/
def mandatoryExemption (minor correctedInTime harmed : Bool) : Bool :=
  minor && correctedInTime && !harmed

theorem untimelyCorrectionFailsMandatoryExemption (minor harmed : Bool) :
    mandatoryExemption minor false harmed = false := by
  cases minor <;> rfl

example : mandatoryExemption true true false = true := rfl
example : mandatoryExemption true false false = false := rfl

/- 原文
第十九条　本规定自公布之日起施行。市人民政府应当组织有关部门对本规定中财政支持、人才支持、奖励表彰等需要进一步明确的事项在本规定施行之日起一年内作出具体规定。
-/

/- 施行日。原文以公布日为施行起点，档案登记公布日为2025年8月20日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20250820 ≤ date)

theorem effectiveDateBoundary : effectiveFrom 20250820 = true ∧ effectiveFrom 20250819 = false := by decide

example : effectiveFrom 20250820 = true := by decide
example : effectiveFrom 20250819 = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市促进合成生物制造产业发展若干规定»
