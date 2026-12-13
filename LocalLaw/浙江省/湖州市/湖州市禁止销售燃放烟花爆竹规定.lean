import Std

/- 《湖州市禁止销售燃放烟花爆竹规定》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市禁止销售燃放烟花爆竹规定»

/- 原文
第五条　市、县（区）人民政府应当在禁止销售、燃放烟花爆竹的区域和禁止燃放的地点，设置明显的标志或者予以公告。
任何单位和个人不得污损、破坏禁止销售、燃放烟花爆竹的标志。
-/

/- 第五条第一款。对禁售禁放区域或禁放地点，明显标志与公告均可满足政府公示要求。 -/
def noticeRequirementMet (banArea banSite clearSign announcement : Bool) : Bool :=
  !(banArea || banSite) || clearSign || announcement

theorem notice_missing_at_covered_place (banArea banSite : Bool)
    (covered : (banArea || banSite) = true) :
    noticeRequirementMet banArea banSite false false = false := by
  simp [noticeRequirementMet, covered]

example : noticeRequirementMet false true false true = true := by decide
example : noticeRequirementMet true false false false = false := by decide

/- 原文
第八条　本市国家机关、社会团体、企事业单位以及其他组织，应当开展禁止销售、燃放烟花爆竹的宣传教育活动。
电视、广播、报刊、网络等新闻媒体，应当开展禁止销售、燃放烟花爆竹和移风易俗的公益性宣传。
鼓励村、社区和住宅小区的自治公约规定禁止燃放烟花爆竹的内容。
-/

/- 第八条前两款。本市组织承担宣传教育义务，新闻媒体承担公益宣传义务，两项要求分别判断。 -/
def publicityRequirementsMet (localOrganization newsMedia education publicInterest : Bool) : Bool :=
  (!localOrganization || education) && (!newsMedia || publicInterest)

theorem publicity_alone_insufficient_for_dual_role :
    publicityRequirementsMet true true false true = false := by decide

example : publicityRequirementsMet true true true true = true := by decide
example : publicityRequirementsMet false true false false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市禁止销售燃放烟花爆竹规定»


/- 《湖州市禁止销售燃放烟花爆竹规定》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市禁止销售燃放烟花爆竹规定».Extra4

/- 原文
第四条　禁止在本规定第三条规定区域外的下列地点及其周边五十米距离范围内燃放烟花爆竹：
（一）国家机关办公场所；
（二）影（剧）院、旅游景区等人员密集的场所；
（三）建筑工地、高层建筑、地下建筑；
（四）饮用水水源一级保护区；
（五）宗教活动场所；
（六）军事禁区、军事管理区；
（七）法律、法规和规章禁止的其他地点。
-/

/- 民用场所的禁放规定。第三条区域外，列举的民用地点及其法定周边范围内禁止燃放。地点参数限于民用场所。 -/
inductive CivilSite where
  | governmentOffice | crowdedVenue | constructionSite | highRise | underground
  | primaryDrinkingWaterZone | religiousVenue | otherwiseProhibited | other
  deriving DecidableEq

def listedCivilSite : CivilSite → Bool
  | .other => false
  | _ => true

def civilSiteProhibition (site : CivilSite) (outsideArticleThree insideSiteOrBuffer : Bool) : Bool :=
  listedCivilSite site && outsideArticleThree && insideSiteOrBuffer

theorem civilSiteProhibitionConditions (site : CivilSite) (outsideArticleThree insideSiteOrBuffer : Bool) :
    civilSiteProhibition site outsideArticleThree insideSiteOrBuffer = true ↔
      site ≠ .other ∧ outsideArticleThree = true ∧ insideSiteOrBuffer = true := by
  cases site <;> cases outsideArticleThree <;> cases insideSiteOrBuffer <;> decide

example : civilSiteProhibition .religiousVenue true true = true := rfl
example : civilSiteProhibition .other true true = false := rfl

def withinCivilSiteRange (insideSite : Bool) (distanceInMetres : Nat) : Bool :=
  insideSite || decide (distanceInMetres ≤ 50)

theorem civilSiteRangeBoundary :
    withinCivilSiteRange false 50 = true ∧ withinCivilSiteRange false 51 = false := by
  decide

example : civilSiteProhibition .religiousVenue true (withinCivilSiteRange false 50) = true := rfl
example : civilSiteProhibition .religiousVenue true (withinCivilSiteRange false 51) = false := rfl

/- 原文
第十二条　购买者应当向烟花爆竹的合法批发经营企业、零售经营点购买烟花爆竹，不得购买非法销售的烟花爆竹，并按照燃放说明，安全、文明燃放烟花爆竹。
倡导使用安全、环保的烟花爆竹替代性产品。
-/

/- 购买渠道与替代品倡导。购买须来自合法批发经营企业或合法零售经营点，不得购买非法销售的烟花爆竹。另倡导安全且环保的替代性产品。 -/
inductive PurchaseChannel where
  | lawfulWholesale | lawfulRetail | other
  deriving DecidableEq

def purchaseComplies (channel : PurchaseChannel) (illegallySold : Bool) : Bool :=
  (decide (channel = .lawfulWholesale) || decide (channel = .lawfulRetail)) && !illegallySold

def encouragedAlternative (safe environmentallyFriendly : Bool) : Bool :=
  safe && environmentallyFriendly

theorem illegalSaleDisqualifiesPurchase (channel : PurchaseChannel) :
    purchaseComplies channel true = false := by
  cases channel <;> decide

theorem alternativeConditions (safe environmentallyFriendly : Bool) :
    encouragedAlternative safe environmentallyFriendly = true ↔
      safe = true ∧ environmentallyFriendly = true := by
  cases safe <;> cases environmentallyFriendly <;> decide

example : purchaseComplies .lawfulRetail false = true := rfl
example : purchaseComplies .other false = false := rfl
example : encouragedAlternative true true = true := rfl
example : encouragedAlternative true false = false := rfl

/- 原文
第十四条　本规定第三条、第四条规定区域、地点范围内，从事餐饮、住宿、婚庆典礼、殡葬服务的单位和个人，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹的有关服务。
-/

/- 禁放范围内服务提供者义务。在第三条或第四条范围内从事餐饮、住宿、婚庆典礼或殡葬服务的单位和个人须告知服务对象禁放规定，且不得提供相关燃放服务。 -/
inductive ServiceKind where
  | food | lodging | wedding | funeral | other
  deriving DecidableEq

def serviceComplies (kind : ServiceKind) (inArticleThree inArticleFour notified providedDischarge : Bool) : Bool :=
  !(decide (kind ≠ .other) && (inArticleThree || inArticleFour)) ||
    (notified && !providedDischarge)

theorem coveredServiceDuties (kind : ServiceKind) (inArticleThree inArticleFour notified providedDischarge : Bool)
    (coveredKind : kind ≠ .other) (coveredPlace : (inArticleThree || inArticleFour) = true) :
    serviceComplies kind inArticleThree inArticleFour notified providedDischarge = true ↔
      notified = true ∧ providedDischarge = false := by
  simp [serviceComplies, coveredKind, coveredPlace]

example : serviceComplies .wedding false true true false = true := rfl
example : serviceComplies .food true false true true = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市禁止销售燃放烟花爆竹规定».Extra4
