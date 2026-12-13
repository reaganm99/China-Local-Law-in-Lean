import Std

/- 《张家口市烟花爆竹安全管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市烟花爆竹安全管理条例»

/- 原文
第五条　各级人民政府、街道办事处和居民委员会、村民委员会，以及机关、团体、企事业单位和其他组织，应当利用广播、电视、报刊、互联网等媒体开展烟花爆竹安全管理和移风易俗的公益宣传。
-/

/- 公益宣传。条列机关及组织应通过媒体开展涵盖安全管理和移风易俗的公益宣传。 -/
def PublicityDutySatisfied (coveredActor usesMedia safetyTopic customsTopic : Bool) : Prop :=
  coveredActor = true → usesMedia = true ∧ safetyTopic = true ∧ customsTopic = true

theorem publicityIncludesBothTopics {coveredActor usesMedia safetyTopic customsTopic : Bool}
    (covered : coveredActor = true)
    (satisfied : PublicityDutySatisfied coveredActor usesMedia safetyTopic customsTopic) :
    safetyTopic = true ∧ customsTopic = true :=
  (satisfied covered).2

example : PublicityDutySatisfied true true true true := by
  unfold PublicityDutySatisfied
  decide

example : ¬ PublicityDutySatisfied true true true false := by
  unfold PublicityDutySatisfied
  decide

/- 原文
第三十一条　察北管理区、塞北管理区依照本条例执行。
-/

/- 管理区适用范围。察北管理区和塞北管理区依照本条例执行。 -/
inductive ManagementDistrict where
  | chabei | saibei | other
  deriving DecidableEq

def CoveredByArticle31 (district : ManagementDistrict) : Prop :=
  district = .chabei ∨ district = .saibei

theorem eitherListedDistrictApplies {district : ManagementDistrict}
    (listed : district = .chabei ∨ district = .saibei) :
    CoveredByArticle31 district :=
  listed

example : CoveredByArticle31 .saibei := by
  unfold CoveredByArticle31
  decide

example : ¬ CoveredByArticle31 .other := by
  unfold CoveredByArticle31
  decide

end LocalLaw.«河北省».«张家口市».«张家口市烟花爆竹安全管理条例»


/- 《张家口市烟花爆竹安全管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市烟花爆竹安全管理条例».Extra8

/- 原文
第八条　鼓励单位和个人通过110报警电话等途径，举报非法生产、经营、运输、燃放烟花爆竹的行为。
-/

/- 违法行为举报。鼓励单位、个人举报非法生产、经营、运输、燃放行为。报警电话只是列举途径之一。 -/
def reportEncouraged (eligible illegalProduction illegalBusiness illegalTransport illegalUse : Bool) : Bool :=
  eligible && (illegalProduction || illegalBusiness || illegalTransport || illegalUse)

theorem reportEncouragedRule : reportEncouraged true false false true false = true := by decide

example : reportEncouraged true false false false true = true := by decide
example : reportEncouraged true false false false false = false := by decide

/- 原文
第九条　未经许可，任何单位和个人不得在禁止燃放烟花爆竹的区域和场所内销售烟花爆竹。
-/

/- 禁放区域和场所内的销售。在禁放区域、场所内未获许可销售，属于本条禁止情形。 -/
def saleBarred (selling prohibitedLocation licensed : Bool) : Bool :=
  selling && prohibitedLocation && !licensed

theorem saleBarredRule : saleBarred true true true = false := by decide

example : saleBarred true true false = true := by decide
example : saleBarred true false false = false := by decide

/- 原文
第十一条　从事烟花爆竹批发的企业，应当向生产烟花爆竹的企业采购烟花爆竹，向从事烟花爆竹零售的经营者供应烟花爆竹。从事烟花爆竹零售的经营者，应当向从事烟花爆竹批发的企业采购烟花爆竹。
从事烟花爆竹批发的企业、零售经营者不得采购和销售非法生产、经营的烟花爆竹。
-/

/- 批发、零售供应链。批发企业从生产企业采购并向零售经营者供货。零售经营者从批发企业采购。批零各自不得采购或销售非法生产、经营的产品。 -/
def supplyCompliant (wholesaleFromProducer wholesaleToRetail retailFromWholesale noIllegalPurchaseOrSale : Bool) : Bool :=
  wholesaleFromProducer && wholesaleToRetail && retailFromWholesale && noIllegalPurchaseOrSale

theorem supplyCompliantRule : supplyCompliant true true true false = false := by decide

example : supplyCompliant true true true true = true := by decide
example : supplyCompliant true true false true = false := by decide

/- 原文
第十二条　经营的烟花爆竹，应当符合有关技术标准和本市关于准予经营的烟花爆竹规格、品种的规定。
本市准予经营的烟花爆竹规格、品种应当通过政府网站、新闻媒体等途径予以公布。
-/

/- 经营产品及目录公开。经营产品须满足技术标准以及市准予经营的规格和品种规定。市准予经营的规格和品种须通过政府网站、新闻媒体等公布。 -/
def productAndPublicationCompliant (technical approvedSpecification approvedType listPublic : Bool) : Bool :=
  technical && approvedSpecification && approvedType && listPublic

theorem productAndPublicationCompliantRule : productAndPublicationCompliant false true true true = false := by decide

example : productAndPublicationCompliant true true true true = true := by decide
example : productAndPublicationCompliant true true true false = false := by decide

/- 原文
第十四条　烟花爆竹批发企业、零售点和临时销售网点应当遵循国家、省市有关安全管理规定，在经营场所明显位置悬挂经营许可证，并按照经营许可证的规定经营烟花爆竹。
-/

/- 经营许可的展示和遵守。批发企业、零售点、临时网点须遵守适用管理规定，在经营场所明显位置悬挂许可证，并按证经营。 -/
def siteCompliant (rulesMet licenseDisplayed licenseTermsMet : Bool) : Bool :=
  rulesMet && licenseDisplayed && licenseTermsMet

theorem siteCompliantRule : siteCompliant true false true = false := by decide

example : siteCompliant true true true = true := by decide
example : siteCompliant false true true = false := by decide

/- 原文
第十五条　临时销售网点在许可的期限届满后，其经营者应当停止销售，并将未销售的烟花爆竹及时处理，不得继续储存。
-/

/- 临时网点许可期满。许可期满后须停止销售，及时处理未售物品，且不得继续储存。 -/
def temporarySiteCompliant (expired stopped timelyDisposition noContinuedStorage : Bool) : Bool :=
  !expired || (stopped && timelyDisposition && noContinuedStorage)

theorem temporarySiteCompliantRule : temporarySiteCompliant true true true false = false := by decide

example : temporarySiteCompliant true true true true = true := by decide
example : temporarySiteCompliant true false true true = false := by decide

/- 原文
第十七条　禁止携带烟花爆竹搭乘公共交通工具。
禁止邮寄、快递烟花爆竹，禁止在托运、邮寄、快递的行李、包裹和邮件中夹带烟花爆竹。
-/

/- 公共交通和寄递禁令。禁止携带乘坐公共交通、邮寄或快递，以及在托运、邮寄和快递物品中夹带。 -/
def carriageBarred (onPublicTransport mailed courier hiddenInConsignment hiddenInMail hiddenInCourier : Bool) : Bool :=
  onPublicTransport || mailed || courier || hiddenInConsignment || hiddenInMail || hiddenInCourier

theorem carriageBarredRule : carriageBarred false false false true false false = true := by decide

example : carriageBarred false false true false false false = true := by decide
example : carriageBarred false false false false false false = false := by decide

/- 原文
第十八条　禁止在下列区域燃放烟花爆竹：
（一）桥东区、桥西区、崇礼区及经开区所辖区域；
（二）万全区、宣化区、下花园区人民政府所在地的城区；
（三）由县级人民政府划定并公布的其他区域。
-/

/- 禁放区域的类别。桥东、桥西、崇礼、经开区辖区，万全、宣化、下花园区政府所在地城区，以及县政府已划定并公布的其他区域，均为禁放区域。 -/
def districtProhibition (qiaodong qiaoxi chongli developmentZone wanquanSeat xuanhuaSeat xiahuayuanSeat countyDesignated published : Bool) : Bool :=
  qiaodong || qiaoxi || chongli || developmentZone || wanquanSeat || xuanhuaSeat || xiahuayuanSeat || (countyDesignated && published)

theorem districtProhibitionRule : districtProhibition false false false false false false false true false = false := by decide

example : districtProhibition false false false false false false false true true = true := by decide
example : districtProhibition false false false false false false false false true = false := by decide

/- 原文
第十九条　禁止在第十八条规定以外的下列区域和场所燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位保护范围和建设控制地带内；
（三）医疗机构、养老机构、幼儿园、学校；
（四）公共文化单位、公众娱乐场所、商场、集贸市场和其他人员密集场所；
（五）车站、机场等交通枢纽以及铁路线路安全保护区；
（六）易燃易爆危险物品生产、经营、储存单位及其安全距离范围内；
（七）输变电、燃气、燃油等设施安全保护区内和架空通讯线路安全范围内；
（八）林地、草原等重点防火区域；
（九）法律、法规规定禁止燃放的其他区域和场所。
禁止燃放烟花爆竹的场所应当设置禁放警示标志，并做好安全提示和防范工作。
-/

/- 第十八条以外禁放场所及标示。第十八条以外九类区域和场所另属禁放范围。禁放场所须设置警示标志并做好提示和防范。 -/
def additionalSiteProhibition (insideArt18 offices heritage careOrEducation publicOrCrowded transport hazardous siteUtilities forestOrGrass otherByLaw : Bool) : Bool :=
  !insideArt18 && (offices || heritage || careOrEducation || publicOrCrowded || transport || hazardous || siteUtilities || forestOrGrass || otherByLaw)

theorem additionalSiteProhibitionRule : additionalSiteProhibition true true false false false false false false false false = false := by decide

example : additionalSiteProhibition false false true false false false false false false false = true := by decide
example : additionalSiteProhibition false false false false false false false false false false = false := by decide
def signageCompliant (prohibited sign notice prevention : Bool) : Bool :=
  !prohibited || (sign && notice && prevention)

example : signageCompliant true true false true = false := by decide

/- 原文
第二十条　重污染天气期间，禁止燃放烟花爆竹。
市生态环境部门应当通过新闻媒体及时发布重污染天气预警信息，并提示市民在此期间禁止燃放烟花爆竹。
-/

/- 重污染天气禁放及信息发布。重污染天气期间禁止燃放。市生态环境部门须通过新闻媒体及时发预警并提示期间禁放。 -/
def pollutionNoticeCompliant (heavyPollution timelyMediaWarning useBanReminder : Bool) : Bool :=
  !heavyPollution || (timelyMediaWarning && useBanReminder)

theorem pollutionNoticeCompliantRule : pollutionNoticeCompliant true true false = false := by decide

example : pollutionNoticeCompliant true true true = true := by decide
example : pollutionNoticeCompliant true false true = false := by decide
def pollutionUseBarred (heavyPollution : Bool) : Bool :=
  heavyPollution

example : pollutionUseBarred true = true := by decide

end LocalLaw.«河北省».«张家口市».«张家口市烟花爆竹安全管理条例».Extra8
