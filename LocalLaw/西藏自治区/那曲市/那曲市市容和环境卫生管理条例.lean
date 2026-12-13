import Std

/- 《那曲市市容和环境卫生管理条例》
那曲市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
-/

namespace LocalLaw.«西藏自治区».«那曲市».«那曲市市容和环境卫生管理条例»

/- 原文
第三条　本市市容和环境卫生管理工作遵循统一领导、分级管理、公众参与、社会监督的原则。
-/

/- 管理原则。统一领导、分级管理、公众参与与社会监督为并列原则。 -/
def administrationPrinciples (leadership levels participation oversight : Bool) : Bool :=
  leadership && levels && participation && oversight
theorem social_oversight_required (a b c : Bool) :
    administrationPrinciples a b c false = false := by
  simp [administrationPrinciples]
example : administrationPrinciples true true true true = true := by decide
example : administrationPrinciples true true true false = false := by decide

/- 原文
第十三条　建（构）筑物或者设施、场所的所有权人是市容和环境卫生责任人。所有权人、使用人、管理人之间约定管理责任的，从其约定。
市容和环境卫生责任人按照以下规定确定：
（一）城市街道、桥梁、地下通道、公共广场、公园、绿地等城市公共区域及公共厕所、垃圾中转站等设施，由市容和环境卫生主管部门负责；
（二）城市范围内的河道、水渠、湖泊由管理单位负责；
（三）火车站、公共汽车站、加油（气）站、电动车辆充电站（点）和超市商场、集贸市场、停车场、展览展销场所、批发店铺、娱乐场所、宾馆、饭店等，由经营管理者负责；
（四）开发区（园区）、旅游景区、风景名胜区、赛马场等，由经营管理者负责；
（五）机关、团体、部队、学校、警务站和企事业单位的周边区域，由本单位负责；
（六）实行物业管理的住宅区，由物业管理企业负责。未实行物业管理的住宅区，由所在地乡（镇）人民政府、街道办事处负责；
（七）建设工程的施工场地由施工单位负责；
（八）政府征用和规划的发展用地，在未明确使用权人时，由市容和环境卫生主管部门负责。待建地块由产权单位负责；
（九）其他已明确有关单位或者部门负责的除外。
-/

/- 卫生责任分配。优先采用约定或已明确的责任安排，否则按场地种类定责，普通设施归所有权人。 -/
inductive HygieneHolder where
  | owner | sanitationOffice | managingEntity | operator | occupyingEntity
  | propertyManager | townshipOrSubdistrict | builder | titleHoldingEntity
  deriving DecidableEq
inductive HygieneSite where
  | ordinary | publicAreaOrFacility | urbanWater | businessFacility | tourismOrDevelopmentArea
  | institutionPerimeter | residential (managed : Bool) | constructionSite
  | publicDevelopmentLandWithoutUser | plotAwaitingConstruction
def siteHolder (agreement explicitAssignment : Option HygieneHolder) (site : HygieneSite) :
    HygieneHolder :=
  match agreement, explicitAssignment with
  | some holder, _ | none, some holder => holder
  | none, none =>
    match site with
    | .ordinary => .owner
    | .publicAreaOrFacility | .publicDevelopmentLandWithoutUser => .sanitationOffice
    | .urbanWater => .managingEntity
    | .businessFacility | .tourismOrDevelopmentArea => .operator
    | .institutionPerimeter => .occupyingEntity
    | .residential true => .propertyManager
    | .residential false => .townshipOrSubdistrict
    | .constructionSite => .builder
    | .plotAwaitingConstruction => .titleHoldingEntity
theorem residential_management_changes_duty_holder :
    siteHolder none none (.residential true) ≠ siteHolder none none (.residential false) :=
  by decide
example : siteHolder none none .constructionSite = .builder := by decide
example : siteHolder (some .owner) none .constructionSite ≠ .builder := by decide

/- 原文
第十七条　城市雕塑和各种街景小品应当规范设置，其造型、风格、色彩应当与周边环境相协调，并定期维护，保持完好、整洁、美观。
-/

/- 城市雕塑与街景小品。规范设置、造型风格色彩与环境协调、定期维护及完好整洁美观均为要求。 -/
def streetscapeCompliant (installedProperly formFits styleFits colorFits maintained intact clean attractive : Bool) : Bool :=
  installedProperly && formFits && styleFits && colorFits && maintained &&
    intact && clean && attractive
theorem maintenance_is_independently_required (a b c d e f g : Bool) :
    streetscapeCompliant a b c d false e f g = false := by
  simp [streetscapeCompliant]
example : streetscapeCompliant true true true true true true true true = true := by decide
example : streetscapeCompliant true true true false true true true true = false := by decide

/- 原文
第三十条　长期停放在公共停车泊位上的车辆，影响市容和环境卫生的，可以责令车辆所有人或者使用人限期驶离；逾期不驶离或者无法联系车辆所有人、使用人的，由公安机关交通主管部门或者市容和环境卫生主管部门依法拖离。
-/

/- 公共泊位车辆驶离。长期占用公共泊位并影响市容卫生时可责令限期驶离。逾期仍未驶离或无法联系所有人、使用人时，由交通主管部门或市容卫生主管部门依法拖离。 -/
def mayOrderParkingDeparture (longTermOnPublicSpace affectsAppearanceOrHygiene : Bool) : Bool :=
  longTermOnPublicSpace && affectsAppearanceOrHygiene
inductive TowingAuthority where
  | traffic | sanitation | other
def mayTowParkingVehicle (longTermOnPublicSpace affectsAppearanceOrHygiene overdueStillParked
    cannotContactOwnerOrUser : Bool) (authority : TowingAuthority) : Bool :=
  mayOrderParkingDeparture longTermOnPublicSpace affectsAppearanceOrHygiene &&
    (overdueStillParked || cannotContactOwnerOrUser) &&
    match authority with
    | .traffic | .sanitation => true
    | .other => false
theorem reachable_before_overdue_bars_towing (a b : Bool) (office : TowingAuthority) :
    mayTowParkingVehicle a b false false office = false := by
  simp [mayTowParkingVehicle]
example : mayTowParkingVehicle true true false true .sanitation = true := by decide
example : mayTowParkingVehicle true true true false .other = false := by decide

/- 原文
第五十八条　违反本条例第四十条规定，牲畜入城散游影响市容和环境卫生的，由市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处责令饲养人限期处理，给予警告。
-/

/- 牲畜入城散游的市容处置。违反第四十条且入城散游影响市容卫生的，由列明机关对饲养人责令限期处理并警告。 -/
inductive RoamingOffice where
  | sanitation | township | subdistrict | other
inductive KeeperMeasure where
  | rectifyByDeadline | warning
  deriving DecidableEq
def keeperMeasures (violatesArticle40 roamingInCity affectsSanitation : Bool)
    (office : RoamingOffice) : List KeeperMeasure :=
  if violatesArticle40 && roamingInCity && affectsSanitation then
    match office with
    | .sanitation | .township | .subdistrict => [.rectifyByDeadline, .warning]
    | .other => []
  else []
theorem township_applies_both_measures :
    keeperMeasures true true true .township = [.rectifyByDeadline, .warning] := rfl
example : keeperMeasures true true true .subdistrict = [.rectifyByDeadline, .warning] := by decide
example : keeperMeasures true true false .subdistrict = [] := by decide

/- 原文
第六十一条　违反本条例规定应当给予处罚的其他行为，按照有关法律、法规的规定执行。
-/

/- 其他应罚行为。违反条例的其他应受处罚行为适用有关法律、法规。 -/
inductive PenaltyRoute where
  | relevantLawsAndRegulations | noReferral
  deriving DecidableEq
def otherPenaltyRoute (otherConduct violatesRegulation punishable : Bool) : PenaltyRoute :=
  if otherConduct && violatesRegulation && punishable then .relevantLawsAndRegulations
  else .noReferral
theorem referral_requires_penalty_eligibility (a b : Bool) :
    otherPenaltyRoute a b false = .noReferral := by
  simp [otherPenaltyRoute]
example : otherPenaltyRoute true true true = .relevantLawsAndRegulations := by decide
example : otherPenaltyRoute true false true = .noReferral := by decide

end LocalLaw.«西藏自治区».«那曲市».«那曲市市容和环境卫生管理条例»
