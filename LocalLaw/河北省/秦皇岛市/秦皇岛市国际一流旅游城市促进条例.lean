import Std

/- 《秦皇岛市国际一流旅游城市促进条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市国际一流旅游城市促进条例»

/- 原文
第八条　为旅游者提供食、住、行、游、购、娱等服务的旅游经营者和从业人员，应当认真履行法定和约定的义务，诚信经营，文明服务，不得误导、欺骗、强迫或者变相强迫旅游者消费。
-/

/- 旅游者消费权益。为旅游者提供旅游服务的经营者和从业人员，不得以误导、欺骗、强迫或者变相强迫诱使旅游者消费 -/
inductive TourismServiceRole where
  | operator | employee | other

inductive TourismSalesConduct where
  | misleading | deceptive | coercive | indirectlyCoercive | ordinary

def tourismSalesProhibited (role : TourismServiceRole)
    (servesTourists : Bool) (conduct : TourismSalesConduct) : Bool :=
  match role, servesTourists, conduct with
  | .other, _, _ | _, false, _ | _, _, .ordinary => false
  | _, true, _ => true

theorem deceptionOrIndirectCoercionProhibited (role : TourismServiceRole)
    (covered : role = .operator ∨ role = .employee) :
    tourismSalesProhibited role true .deceptive = true ∧
    tourismSalesProhibited role true .indirectlyCoercive = true := by
  rcases covered with h | h <;> subst role <;> decide

example : tourismSalesProhibited .operator true .misleading = true := by decide
example : tourismSalesProhibited .employee true .ordinary = false := by decide
example : tourismSalesProhibited .employee false .coercive = false := by decide

/- 原文
第二十五条　本市主要道路、机场、车站、码头以及景区、景点等公共场所应当设置符合国际标准的标识。
-/

/- 公共场所标识。本市主要道路、机场、车站、码头、景区、景点及其他适用公共场所应设置符合国际标准的标识 -/
inductive SignageVenue where
  | majorRoad | airport | station | terminal | scenicArea | attraction
  | otherApplicablePublicVenue | outsideScope

def tourismSignageRequired (inCity : Bool) (venue : SignageVenue) : Bool :=
  match venue with
  | .outsideScope => false
  | _ => inCity

def tourismSignageDutyMet (inCity : Bool) (venue : SignageVenue)
    (installed internationalStandard : Bool) : Bool :=
  !tourismSignageRequired inCity venue || (installed && internationalStandard)

theorem requiredSignageNeedsBoth (inCity installed internationalStandard : Bool)
    (venue : SignageVenue) (required : tourismSignageRequired inCity venue = true) :
    tourismSignageDutyMet inCity venue installed internationalStandard = true ↔
      installed = true ∧ internationalStandard = true := by
  unfold tourismSignageDutyMet
  rw [required]
  cases installed <;> cases internationalStandard <;> decide

example : tourismSignageDutyMet true .airport true true = true := by decide
example : tourismSignageDutyMet true .scenicArea true false = false := by decide
example : tourismSignageDutyMet true .majorRoad false true = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市国际一流旅游城市促进条例»
