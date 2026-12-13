import Std

/- 《衢州市烟花爆竹经营燃放管理规定》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市烟花爆竹经营燃放管理规定»

/- 原文
第四条　本市行政区域内城市建成区禁止经营、燃放烟花爆竹，城市建成区的具体范围由市、县（市）人民政府确定并向社会公布。
县（市、区）人民政府可以根据本行政区域的实际情况，确定城市建成区外的其他禁止经营、燃放烟花爆竹的区域并向社会公布。
-/

/- 建成区及另划区域的行政公示。建成区范围由市或县（市）政府确定并公布，县（市、区）政府另划区域也须公布 -/
inductive AreaPublicationCase where
  | builtUpBoundary
  | designatedOutsideBoundary
  | outsideWithoutDesignation

def mustPublishArea : AreaPublicationCase → Bool
  | .builtUpBoundary | .designatedOutsideBoundary => true
  | .outsideWithoutDesignation => false

theorem determinedAreaMustBePublished :
    mustPublishArea .builtUpBoundary = true ∧
    mustPublishArea .designatedOutsideBoundary = true := ⟨rfl, rfl⟩

example : mustPublishArea .designatedOutsideBoundary = true := rfl
example : mustPublishArea .outsideWithoutDesignation = false := rfl

/- 原文
第十二条　在本规定第四条规定区域内，具有餐饮住宿综合功能的宾馆、酒店，应当在醒目位置明示禁止燃放烟花爆竹。
从事餐饮住宿、婚庆典礼、殡葬服务的单位和个人，在本规定第四条、第五条规定区域、地点开展经营活动的，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹的有关服务。
-/

/- 第一款宾馆酒店公示义务。位于第四条区域内且具餐饮住宿综合功能的宾馆酒店应在醒目位置明示 -/
def mustPostHotelNotice (inArticleFourArea hasDiningAndLodging : Bool) : Bool :=
  inArticleFourArea && hasDiningAndLodging

theorem hotelPostingRequiresBothConditions (inArea combined : Bool) :
    mustPostHotelNotice inArea combined = true ↔ inArea = true ∧ combined = true := by
  cases inArea <;> cases combined <;> decide

example : mustPostHotelNotice true true = true := rfl
example : mustPostHotelNotice true false = false := rfl
example : mustPostHotelNotice false true = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市烟花爆竹经营燃放管理规定»


/- 《衢州市烟花爆竹经营燃放管理规定》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市烟花爆竹经营燃放管理规定».Extra5

/- 原文
第五条　禁止在本规定第四条规定区域外的下列地点及其周边五十米距离范围内燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位、历史建筑保护范围；
（三）车站、码头、机场等交通枢纽及铁路线路安全保护区内；
（四）医疗机构、幼儿园、中小学校、敬老院、宗教活动场所；
（五）旅游景区、商品交易市场、公园、公墓等公共场所；
（六）易燃易爆物品、危险化学品的生产、储存单位和重点消防安全工矿企业；
（七）输变电设施安全保护区内；
（八）军事设施保护区域；
（九）山林、草原等重点防火区；
（十）高层建筑住宅小区；
（十一）法律、法规和规章禁止的其他地点。
-/

/- 第四条规定区域外列明的民用公共场所本址。列举的旅游景区、商品交易市场、公园和公墓本址属于本条禁放地点。此模型只涵盖第五项列举的场所本址。 -/
inductive PublicVenue where
  | touristAttraction | tradingMarket | park | cemetery | unclassified
  deriving DecidableEq

def articleFiveListedPublicSite (outsideArticleFourArea : Bool) (venue : PublicVenue) : Bool :=
  outsideArticleFourArea &&
    match venue with
    | .touristAttraction | .tradingMarket | .park | .cemetery => true
    | .unclassified => false

theorem public_park_covered_by_site_prohibition :
    articleFiveListedPublicSite true .park = true := rfl

example : articleFiveListedPublicSite true .cemetery = true := rfl
example : articleFiveListedPublicSite false .park = false := rfl
example : articleFiveListedPublicSite true .unclassified = false := rfl

/- 原文
第十条　烟花爆竹零售经营网点在本规定第四条禁止区域外的布设，应当按照总量控制、保障安全、合理布局的原则，由县（市、区）应急管理部门征求乡（镇）人民政府、街道办事处的意见后确定。
-/

/- 第四条禁止区域外零售网点的行政布设程序。县级应急管理部门征求乡镇政府、街道办事处意见后确定，同时遵守三个布设原则。 -/
def retailLayoutComplies (countyDepartment consulted totalControl safety rationalLayout : Bool) : Bool :=
  countyDepartment && consulted && totalControl && safety && rationalLayout

theorem layout_requires_consultation (department totalControl safety layout : Bool) :
    retailLayoutComplies department false totalControl safety layout = false := by
  cases department <;> rfl

example : retailLayoutComplies true true true true true = true := rfl
example : retailLayoutComplies true false true true true = false := rfl
example : retailLayoutComplies true true false true true = false := rfl

/- 原文
第二十三条　在烟花爆竹管理工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 管理工作中公职责任处分。有管理职责且发生所列失职、滥权或徇私行为时，由有权机关依法对直接责任人员处分。 -/
def disciplinaryConditions (managementDuty neglect abuse favoritism directResponsibility competentAuthority : Bool) : Bool :=
  managementDuty && (neglect || abuse || favoritism) && directResponsibility && competentAuthority

theorem discipline_requires_direct_responsibility (d n a f c : Bool) :
    disciplinaryConditions d n a f false c = false := by
  simp [disciplinaryConditions]

example : disciplinaryConditions true false true false true true = true := rfl
example : disciplinaryConditions true false true false false true = false := rfl
example : disciplinaryConditions true false false false true true = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市烟花爆竹经营燃放管理规定».Extra5
