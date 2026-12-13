import Std

/- 《防城港市机动车停车管理条例》
防城港市人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2023-11-15
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市机动车停车管理条例»

/- 原文
第二条　本市城市规划区以及县（市）人民政府划定和公布的其他实行城市化管理区域内机动车停车设施的规划、建设以及停车管理和服务等活动，适用本条例。
公共交通、道路客运、道路货运、危险物品运输等车辆的停车设施建设和管理，按照国家、自治区有关规定执行。
-/

/- 地域及活动适用范围。城市规划区和已划定公布的其他城市化管理区域都在地域范围内，特别车辆建设和管理走专项规则 -/
def localParkingApplies (urbanPlan otherUrban designated published coveredActivity specialVehicleConstructionOrManagement : Bool) : Bool :=
  (urbanPlan || (otherUrban && designated && published)) && coveredActivity &&
    !specialVehicleConstructionOrManagement

theorem unpublishedZoneInsufficient (otherUrban designated activity special : Bool) :
    localParkingApplies false otherUrban designated false activity special = false := by
  cases otherUrban <;> cases designated <;> rfl

example : localParkingApplies false true true true true false = true := by decide
example : localParkingApplies true false false false true true = false := by decide

/- 原文
第六条　城市管理主管部门统筹、协调和指导机动车停车管理工作，负责机动车停车设施专项规划的编制，以及除专用停车场、城市道路以外的机动车停车监督管理工作。
公安机关交通管理部门负责城市道路停车监督管理工作，以及道路停车泊位的施划、调整和撤除。
自然资源主管部门负责审核、指导机动车停车设施专项规划的编制，确定建筑物停车设施配建标准，并对规划的实施进行监督管理。
住房城乡建设主管部门负责机动车停车设施建设的质量安全和专用停车场的监督管理工作。
发展改革、财政、交通运输、应急、市场监管、大数据发展和行政审批、消防救援、人民防空等主管部门按照各自职责，负责机动车停车管理相关工作。
乡镇人民政府、街道办事处应当协助做好本辖区机动车停车管理工作。
-/

/- 监督管理的部门分工。城市道路停车、专用停车场及其余机动车停车分别归公安交管、住建、城市管理主管部门监督 -/
inductive ParkingSite where
  | urbanRoad | dedicatedLot | other
  deriving DecidableEq

inductive ParkingSupervisor where
  | trafficPolice | housingConstruction | urbanManagement
  deriving DecidableEq

def parkingSupervisor : ParkingSite → ParkingSupervisor
  | .urbanRoad => .trafficPolice
  | .dedicatedLot => .housingConstruction
  | .other => .urbanManagement

theorem ordinaryParkingUrbanManagement (site : ParkingSite)
    (notRoad : site ≠ .urbanRoad) (notDedicated : site ≠ .dedicatedLot) :
    parkingSupervisor site = .urbanManagement := by
  cases site with
  | urbanRoad => exact False.elim (notRoad rfl)
  | dedicatedLot => exact False.elim (notDedicated rfl)
  | other => rfl

example : parkingSupervisor .dedicatedLot = .housingConstruction := by decide
example : parkingSupervisor .urbanRoad ≠ .urbanManagement := by decide

/- 原文
第十条　鼓励单位和个人投资建设停车楼、机械式立体停车场，市、县（市、区）人民政府可以在资金和政策上给予适当支持。
-/

/- 立体停车设施投资及政府支持。鼓励单位和个人投资建设停车楼和机械式立体停车场，市县区政府可给予资金或政策支持 -/
inductive ParkingInvestment where
  | parkingBuilding | mechanicalMultilevel | other

def encouragedParkingInvestment : ParkingInvestment → Bool
  | .parkingBuilding | .mechanicalMultilevel => true
  | .other => false

def maySupportParkingInvestment (isCityOrCountyLevelGovernment : Bool)
    (project : ParkingInvestment) : Bool :=
  isCityOrCountyLevelGovernment && encouragedParkingInvestment project

theorem encouragementDoesNotBroadenAuthority (project : ParkingInvestment) :
    maySupportParkingInvestment false project = false := rfl

example : maySupportParkingInvestment true .mechanicalMultilevel = true := by decide
example : maySupportParkingInvestment true .other = false := by decide

/- 原文
第十二条　下列建筑、场所未配建停车设施或者配建停车设施未达到现行标准的，在具备规划空间、满足建设条件的前提下，应当补建：
（一）火车站、客运站、港口码头等交通枢纽；
（二）医院、公园、旅游景区、体育（场）馆、影（剧）院、图书馆、展览馆和博物馆等场所；
（三）集贸市场、商业街区、大中型商场和商务办公场所；
（四）应当配建停车设施的其他公共场所。
-/

/- 有关建筑和场所的配建不足补建。属于列举场所，配建缺失或低于现行标准，且具备规划空间和建设条件时应补建 -/
def mustRetrofitParking (listed missing belowStandard planningSpace constructionConditions : Bool) : Bool :=
  listed && (missing || belowStandard) && planningSpace && constructionConditions

theorem retrofitNeedsPlanningSpace (listed missing belowStandard constructionConditions : Bool) :
    mustRetrofitParking listed missing belowStandard false constructionConditions = false := by
  simp [mustRetrofitParking]

example : mustRetrofitParking true false true true true = true := by decide
example : mustRetrofitParking true true false true false = false := by decide

/- 原文
第十八条　新建交通客运换乘场站、学校、医院以及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用。
前款规定的场所在改建、扩建时，具备条件的应当在项目用地内设置落客区。
公安机关交通管理部门可以在交通客运换乘场站、商业聚集区、学校、幼儿园、医院等人员聚集区域的周边道路，设置临停快走区域，用于机动车临时停靠上下乘客。
-/

/- 客流集中的公共场所落客区。新建列举场所须在项目用地内设落客区并同步交付，改扩建时具备条件才须设置 -/
inductive DropoffProject where
  | newBuild | reconstructionOrExpansion

def mustProvideDropoff (listed : Bool) (project : DropoffProject) (conditions : Bool) : Bool :=
  listed && (match project with
  | .newBuild => true
  | .reconstructionOrExpansion => conditions)

def mustDeliverDropoffWithMainProject (listed : Bool) (project : DropoffProject) : Bool :=
  match project with
  | .newBuild => listed
  | .reconstructionOrExpansion => false

theorem newSiteDropoffIndependentOfRetrofitConditions (conditions : Bool) :
    mustProvideDropoff true .newBuild conditions = true ∧
    mustDeliverDropoffWithMainProject true .newBuild = true := ⟨rfl, rfl⟩

example : mustProvideDropoff true .reconstructionOrExpansion true = true := by decide
example : mustProvideDropoff true .reconstructionOrExpansion false = false := by decide

/- 原文
第十九条　鼓励国有土地使用权人和集体土地所有权人依法利用已有建设用地设置临时停车设施。
城市管理主管部门会同自然资源、住房城乡建设、公安机关交通管理等部门，在停车资源紧张的区域，应当利用城市边角空地、桥梁下空地、道路规划红线与建筑物之间的非业主所有的开放式场地等公共地块设置临时公共停车场或者停车泊位。涉及政府储备待建土地的，由城市管理主管部门提出申请，报市、县（市、区）人民政府批准实施。
-/

/- 公共地块的临时公共停车设施。停车资源紧张区域应利用合格公共地块，涉及政府储备待建土地须先申请并获政府批准 -/
def mustUsePublicLandForTemporaryParking (parkingScarce eligiblePublicLand : Bool) : Bool :=
  parkingScarce && eligiblePublicLand

def temporaryPublicParkingReady (parkingScarce eligiblePublicLand reserveLand
    application governmentApproval : Bool) : Bool :=
  mustUsePublicLandForTemporaryParking parkingScarce eligiblePublicLand &&
    (!reserveLand || (application && governmentApproval))

theorem reserveLandRequiresApproval (scarce eligible application : Bool) :
    temporaryPublicParkingReady scarce eligible true application false = false := by
  simp [temporaryPublicParkingReady]

example : temporaryPublicParkingReady true true true true true = true := by decide
example : temporaryPublicParkingReady true true true true false = false := by decide

/- 原文
第二十二条　市、县（市）人民政府应当建设城市智慧停车信息平台。城市管理主管部门负责城市智慧停车信息平台的运行，并会同公安机关交通管理部门制定停车泊位编码规则，向社会提供停车设施分布位置、准停车型、泊位数量和收费标准等停车引导服务。
公共停车场和道路停车泊位的经营者、管理者应当将停车设施使用情况及时上传到城市智慧停车信息平台。
-/

/- 停车设施使用信息上传。公共停车场或道路停车泊位的经营者或管理者，应及时上传设施使用情况 -/
def mustUploadParkingUse (publicLot roadSpace operator manager : Bool) : Bool :=
  (publicLot || roadSpace) && (operator || manager)

theorem roadSpaceManagerMustUpload (publicLot operator : Bool) :
    mustUploadParkingUse publicLot true operator true = true := by
  simp [mustUploadParkingUse]

example : mustUploadParkingUse true false true false = true := by decide
example : mustUploadParkingUse false false true true = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市机动车停车管理条例»
