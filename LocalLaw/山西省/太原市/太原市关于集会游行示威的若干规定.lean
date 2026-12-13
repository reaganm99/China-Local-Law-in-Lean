import Std

/- 《太原市关于集会游行示威的若干规定》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287832ad3608
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
-/

namespace LocalLaw.«山西省».«太原市».«太原市关于集会游行示威的若干规定»

/- 原文
第二条　本市集会、游行、示威的主管机关是集会、游行、示威举行地的区公安分局，县（市）公安局。游行、示威路线经过两个以上区（县、市）的，主管机关是市公安局。
-/

/- 主管机关。按活动种类和路线跨越的行政区数量区分市局与举行地主管机关 -/
inductive Event where
  | assembly | march | demonstration

def cityAuthority (event : Event) (districts : Nat) : Bool :=
  match event with
  | .assembly => false
  | .march | .demonstration => decide (2 ≤ districts)

theorem cityAuthorityOfCrossDistrictRoute (event : Event) (districts : Nat)
    (kind : event = .march ∨ event = .demonstration) (count : 2 ≤ districts) :
    cityAuthority event districts = true := by
  rcases kind with h | h <;> subst event <;> simp [cityAuthority, count]

example : cityAuthority .march 2 = true := by decide
example : cityAuthority .demonstration 1 = false := by decide
example : cityAuthority .assembly 2 = false := by decide

/- 原文
第五条　举行集会、游行、示威，其负责人须持本人居民身份证或者其他能证明身份的有效证件，在举行集会、游行、示威的五日前，直接向主管机关办理申请事宜。
以口头、信件、电报、电话提出申请的，主管机关不予受理。
-/

/- 申请手续。负责人本人持有效身份证明并于举行五日前直接向主管机关申请 -/
def applicationRequirements (responsiblePerson validId direct : Bool)
    (daysBefore : Nat) : Bool :=
  responsiblePerson && validId && direct && decide (5 ≤ daysBefore)

theorem directApplicationMeetsRequirements (daysBefore : Nat) (h : 5 ≤ daysBefore) :
    applicationRequirements true true true daysBefore = true := by
  simp [applicationRequirements, h]

example : applicationRequirements true true true 5 = true := by decide
example : applicationRequirements true true true 4 = false := by decide
example : applicationRequirements true true false 7 = false := by decide

end LocalLaw.«山西省».«太原市».«太原市关于集会游行示威的若干规定»
