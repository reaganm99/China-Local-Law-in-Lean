import Std

/- 《扬州市农贸市场管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市农贸市场管理条例»

/- 原文
第十条　农贸市场开办者应当设置适当的经营区域，用于本地农民临时销售自产食用农产品。
-/

/- 农贸市场开办者为本地农民设置经营区域。设置适当经营区域，供本地农民临时销售自产食用农产品。 -/
def designatedMarketAreaMeetsDuty
    (appropriate forLocalFarmers forTemporarySales forSelfProducedEdibleProducts : Bool) :
    Bool :=
  appropriate && forLocalFarmers && forTemporarySales && forSelfProducedEdibleProducts

theorem market_area_must_serve_temporary_sales
    (appropriate forLocalFarmers forSelfProducedEdibleProducts : Bool) :
    designatedMarketAreaMeetsDuty appropriate forLocalFarmers false
      forSelfProducedEdibleProducts = false := by
  cases appropriate <;> cases forLocalFarmers <;> rfl

example : designatedMarketAreaMeetsDuty true true true true = true := rfl
example : designatedMarketAreaMeetsDuty true true true false = false := rfl

/- 原文
第十六条　在农贸市场内临时销售自产食用农产品的农民，应当服从农贸市场管理，保证食用农产品质量安全，遵守市场经营秩序。
-/

/- 在农贸市场内临时销售自产食用农产品的农民。须服从市场管理，保证食用农产品质量安全，并遵守市场经营秩序。 -/
def temporarySellerMeetsDuties (followsMarketManagement ensuresFoodSafety keepsOrder : Bool) :
    Bool :=
  followsMarketManagement && ensuresFoodSafety && keepsOrder

theorem temporary_seller_requires_food_quality_safety (ensuresFoodSafety : Bool) :
    temporarySellerMeetsDuties true ensuresFoodSafety true = ensuresFoodSafety := by
  cases ensuresFoodSafety <;> rfl

example : temporarySellerMeetsDuties true true true = true := rfl
example : temporarySellerMeetsDuties true false true = false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市农贸市场管理条例»


/- 《扬州市农贸市场管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市农贸市场管理条例».Extra7

/- 原文
第七条　本市推进农贸市场禁止家畜家禽活体交易工作，鼓励建设畜禽集中屠宰加工场所。
-/

/- 市场管理政策。本市推进农贸市场禁止家畜家禽活体交易工作，并鼓励建设集中屠宰加工场所。 -/
inductive MarketPolicySubject where
  | prohibitLiveLivestockAndPoultryTrade | buildCentralizedProcessingSites | other

inductive MarketPolicyMeasure where
  | advance | encourage
deriving DecidableEq

def marketPolicyMeasure (subject : MarketPolicySubject) : Option MarketPolicyMeasure :=
  match subject with
  | .prohibitLiveLivestockAndPoultryTrade => some .advance
  | .buildCentralizedProcessingSites => some .encourage
  | .other => none

theorem marketPoliciesUseDistinctMeasures :
    marketPolicyMeasure .prohibitLiveLivestockAndPoultryTrade = some .advance ∧
    marketPolicyMeasure .buildCentralizedProcessingSites = some .encourage := ⟨rfl, rfl⟩

example : marketPolicyMeasure .buildCentralizedProcessingSites = some .encourage := rfl
example : marketPolicyMeasure .other ≠ some .advance := by decide

/- 原文
第十二条　农贸市场开办者应当按照下列要求，履行公共安全责任：
（一）按照标准配置消防设施、器材，设置消防安全标志，并保持完好有效；
（二）确定消防安全管理人，组织实施消防安全管理工作；
（三）做好农贸市场建筑物、构筑物、特种设备等安全管理工作；
（四）定期进行生产安全事故隐患排查治理，如实记录事故隐患排查治理情况，向从业人员通报并在农贸市场内公布；
（五）制定生产安全事故应急救援预案，定期组织开展应急培训和应急演练，保障应急疏散通道畅通；
（六）按照规定安装符合技术标准的视频安防监控设施，并确保正常运行；
（七）法律、法规规定的其他公共安全责任。
-/

/- 市场开办者公共安全行政职责。建模管理人确定，以及事故隐患排查治理情况的如实记录、通报和公布。 -/
def hasFireSafetyManager (marketOrganizer managerDesignated : Bool) : Bool :=
  marketOrganizer && managerDesignated

def hazardInformationDutiesMet (marketOrganizer accurateRecord workerNotice
    marketPublication : Bool) : Bool :=
  marketOrganizer && accurateRecord && workerNotice && marketPublication

theorem workerNoticeDoesNotCompleteDisclosure :
    hazardInformationDutiesMet true true true false = false := rfl

example : hazardInformationDutiesMet true true true true = true := rfl
example : hasFireSafetyManager true false = false := rfl

/- 原文
第十三条　农贸市场开办者应当按照下列要求，履行市容和环境卫生、传染病和动植物疫病预防控制责任：
（一）落实市容环境卫生责任人的有关规定，及时清扫场地，保持场内整洁有序；
（二）设置符合标准的垃圾分类收集容器，开展垃圾分类宣传，指导、督促场内经营者分类投放垃圾，按照要求对垃圾进行分类和处理；
（三）对超出店（摊）范围经营、乱泼乱倒、乱搭乱建等损害市容环境卫生的行为予以劝阻、制止；
（四）设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，确保市场内病媒生物密度控制在国家规定的范围内；
（五）按照要求落实预防、控制和消除传染病发生与流行的相关措施；
（六）法律、法规规定的其他市容和环境卫生、疫病预防控制责任。
-/

/- 市场开办者市容环卫职责。建模前三项的清扫、垃圾分类管理以及对损害市容环境卫生行为的劝阻和制止。 -/
def sanitationDutiesMet (marketOrganizer sanitationRulesMet timelyCleaning orderlyMarket
    compliantBins classificationPromotion vendorGuidance vendorSupervision
    compliantSorting compliantDisposal harmfulConduct discouraged stopped : Bool) : Bool :=
  marketOrganizer && sanitationRulesMet && timelyCleaning && orderlyMarket &&
    compliantBins && classificationPromotion && vendorGuidance && vendorSupervision &&
    compliantSorting && compliantDisposal && (!harmfulConduct || (discouraged && stopped))

theorem misconductRequiresDiscouragementAndIntervention :
    sanitationDutiesMet true true true true true true true true true true true true false =
      false := rfl

example :
    sanitationDutiesMet true true true true true true true true true true false false false =
      true := rfl
example :
    sanitationDutiesMet true true true true false true true true true true true true true =
      false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市农贸市场管理条例».Extra7
