import Std

/- 《衢州市人大代表联络站工作条例》
衢州市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市人大代表联络站工作条例»

/- 原文
第十一条　下列信息应当在人大代表联络站公示：
（一）编入本站的人大代表基本信息；
（二）人大代表联络站工作人员的基本信息和工作职责；
（三）主要工作制度、年度工作计划；
（四）群众意见建议受理、交办、反馈、上报等流程；
（五）人大代表联络站有关应用场景的使用方式；
（六）其他应当公开的信息。
-/

/- 联络站公示。前五项必须公示，第六项按是否属于其他应当公开的信息处理。 -/
def stationDisclosureComplete
    (representatives staff systemsAndPlan handlingProcess applicationGuide otherRequired otherPosted : Bool) : Bool :=
  representatives && staff && systemsAndPlan && handlingProcess && applicationGuide &&
    (!otherRequired || otherPosted)

theorem stationDisclosureRequirements (required posted : Bool) :
    stationDisclosureComplete true true true true true required posted = (!required || posted) := by
  rfl

example : stationDisclosureComplete true true true true true true true = true := by decide
example : stationDisclosureComplete true true true true true true false = false := by decide
example : stationDisclosureComplete true true true true true false false = true := by decide
example : stationDisclosureComplete true false true true true false false = false := by decide

/- 原文
第十二条　市、县（市、区）人大常委会和乡（镇）人大主席团应当将人大代表编入人大代表联络站依法开展履职活动，并根据省人大常委会要求，将全国人大代表和省人大代表编入人大代表联络站。
全国人大代表和省人大代表按照国家和省有关规定进站（点）联系人民群众；市人大代表每年进站（点）联系人民群众不少于两次；县（市、区）、乡（镇）人大代表每年进站（点）联系人民群众不少于三次。
-/

/- 市、县乡人大代表年度进站联系次数。市人大代表每年不少于两次；县级和乡镇人大代表每年不少于三次。 -/
inductive LocalRepresentativeLevel where
  | city
  | county
  | township

def meetsAnnualContactVisits (level : LocalRepresentativeLevel) (visits : Nat) : Bool :=
  match level with
  | .city => decide (2 ≤ visits)
  | .county | .township => decide (3 ≤ visits)

theorem annualContactVisitThresholds (visits : Nat) :
    meetsAnnualContactVisits .city visits = decide (2 ≤ visits) ∧
    meetsAnnualContactVisits .county visits = decide (3 ≤ visits) ∧
    meetsAnnualContactVisits .township visits = decide (3 ≤ visits) := by
  exact ⟨rfl, rfl, rfl⟩

example : meetsAnnualContactVisits .city 2 = true := by decide
example : meetsAnnualContactVisits .city 1 = false := by decide
example : meetsAnnualContactVisits .county 2 = false := by decide
example : meetsAnnualContactVisits .township 3 = true := by decide

/- 原文
第二十一条　人大代表联络总站、人大代表联络中心站的建设和工作经费，应当列入市、县（市、区）财政预算予以保障。
乡（镇）、街道的人大代表联络站建设和工作经费，应当列入当地财政预算予以保障。
-/

/- 联络站经费的预算保障。市总站对应市财政预算，县中心站对应县级财政预算，乡镇及街道站对应当地财政预算。 -/
inductive ContactStationKind where
  | cityHub
  | countyCenter
  | townshipOrStreet

structure ContactStationBudget where
  construction : Bool
  operations : Bool

def stationBudgetCovered (kind : ContactStationKind)
    (city county localBudget : ContactStationBudget) : Bool :=
  let budget := match kind with
    | .cityHub => city
    | .countyCenter => county
    | .townshipOrStreet => localBudget
  budget.construction && budget.operations

theorem stationBudgetFundsBothItems (city county localBudget : ContactStationBudget) :
    stationBudgetCovered .cityHub city county localBudget = (city.construction && city.operations) ∧
    stationBudgetCovered .countyCenter city county localBudget = (county.construction && county.operations) ∧
    stationBudgetCovered .townshipOrStreet city county localBudget = (localBudget.construction && localBudget.operations) := by
  exact ⟨rfl, rfl, rfl⟩

example : stationBudgetCovered .countyCenter ⟨false, false⟩ ⟨true, true⟩ ⟨false, true⟩ = true := by decide
example : stationBudgetCovered .countyCenter ⟨true, true⟩ ⟨true, false⟩ ⟨true, true⟩ = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市人大代表联络站工作条例»
