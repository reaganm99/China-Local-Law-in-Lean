import Std

/- 《贵港市停车管理条例》
贵港市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市停车管理条例»

/- 原文
第十条　下列已建建设项目未达到停车设施配建标准的，应当在改建、扩建时补建，但确因客观条件限制无法补建的除外：
（一）火车站、客运站、港口码头等城市公共交通枢纽；
（二）体育场馆、影剧院、图书馆、展览馆、博物馆等公共场所；
（三）商场、集贸市场、旅馆、餐饮、娱乐等大中型经营性场所；
（四）对外承担行政事务的办公场所。
-/

/- 既有项目补建停车设施。列举范围内既有项目配建未达标时，改建或扩建应补建，客观条件导致无法补建时除外 -/
def retrofitRequired (covered belowStandard rebuild expand impossible : Bool) : Bool :=
  covered && belowStandard && (rebuild || expand) && !impossible

theorem objectiveImpossibilityExceptsProject (covered belowStandard rebuild expand : Bool) :
    retrofitRequired covered belowStandard rebuild expand true = false := by
  cases covered <;> cases belowStandard <;> cases rebuild <;> cases expand <;> decide

example : retrofitRequired true true false true false = true := by decide
example : retrofitRequired true true true false true = false := by decide

/- 原文
第十一条　停车供需矛盾突出的区域，其周边道路具备夜间、法定节假日等时段性停车条件的，由市、县（市）人民政府公安机关交通管理部门会同城市管理部门依据职责设置限时停车泊位，在显著位置公布停放时段、停放范围、违规停放处理等内容。
-/

/- 限时停车泊位的设置条件。停车供需矛盾突出且周边道路具备时段性停车条件时，由规定部门共同设置限时泊位 -/
def timeLimitedSpaceSetup (parkingImbalance suitableRoad : Bool) : Bool :=
  parkingImbalance && suitableRoad

theorem timeLimitedSpacesNeedRoadConditions (parkingImbalance : Bool) :
    timeLimitedSpaceSetup parkingImbalance false = false := by
  cases parkingImbalance <;> decide

example : timeLimitedSpaceSetup true true = true := by decide
example : timeLimitedSpaceSetup false true = false := by decide

/- 原文
第十三条　住宅小区建设的停车设施不能满足业主停车需求的，在不影响道路安全和畅通、不占用消防通道的情况下，可以按照有关法律、法规，统筹利用小区内共有场地、道路等设置停车设施。
-/

/- 住宅小区共有场地和道路设置停车设施。停车设施不能满足业主需求时，在道路安全畅通且不占用消防通道并符合法律法规的条件下，可统筹利用共有场地道路设置停车设施 -/
def sharedParkingAllowed (unmetDemand safeRoad clearRoad blocksFireAccess lawful : Bool) : Bool :=
  unmetDemand && safeRoad && clearRoad && !blocksFireAccess && lawful

theorem fireAccessBlocksSharedParking (unmetDemand safeRoad clearRoad lawful : Bool) :
    sharedParkingAllowed unmetDemand safeRoad clearRoad true lawful = false := by
  cases unmetDemand <;> cases safeRoad <;> cases clearRoad <;> cases lawful <;> decide

example : sharedParkingAllowed true true true false true = true := by decide
example : sharedParkingAllowed true true true false false = false := by decide

/- 原文
第十六条　政府投资建设或者依托公共资源设置的公共停车设施，根据需要采取市场化运营模式的，依法采取招标等方式确定停车设施经营者进行经营和管护。
非政府投资建设的公共停车设施，按照谁投资、谁受益的原则进行经营和管护。
-/

/- 市场化运营的公共停车设施经营者确定。政府投资建设或者依托公共资源设置的公共停车设施采用市场化运营时，依法采取招标等方式确定经营者 -/
def lawfulOperatorSelectionRequired (governmentInvestment publicResources marketOperation : Bool) : Bool :=
  (governmentInvestment || publicResources) && marketOperation

theorem publicResourceTriggersLawfulSelection (governmentInvestment : Bool) :
    lawfulOperatorSelectionRequired governmentInvestment true true = true := by
  cases governmentInvestment <;> decide

example : lawfulOperatorSelectionRequired true false true = true := by decide
example : lawfulOperatorSelectionRequired true true false = false := by decide

/- 原文
第二十四条　违反第二十二条规定，在路内停车泊位停放机动车，持续占用同一免费停车泊位超过四十八小时的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，处一百五十元罚款，并可以将该机动车拖移至指定地点停放。
-/

/- 免费路内泊位超时占用的罚款条件。机动车在同一免费路内泊位持续占用超过四十八小时，驾驶人不在现场或拒绝立即驶离的处一百五十元罚款 -/
def overstayFineApplies (sameFreeOnStreetSpace driverPresent refusesDeparture : Bool)
    (minutes : Nat) : Bool :=
  sameFreeOnStreetSpace && decide (48 * 60 < minutes) && (!driverPresent || refusesDeparture)

theorem exactlyFortyEightHoursInsufficient (present refuses : Bool) :
    overstayFineApplies true present refuses (48 * 60) = false := by
  cases present <;> cases refuses <;> decide

example : overstayFineApplies true false false (48 * 60 + 1) = true := by decide
example : overstayFineApplies true true false (48 * 60 + 1) = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市停车管理条例»
