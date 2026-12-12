import Std

/- 《宁夏回族自治区旅游条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2020-11-25
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区旅游条例»

/- 原文
第三十二条　利用公共资源建设的旅游景区的门票实行政府定价或者政府指导价，严格控制价格上涨；已收回投资成本的，应当相应降低价格或者取消收费。
-/

/- 公共资源建设景区的门票价格。公共资源建设景区适用政府定价或政府指导价，收回投资成本后还应降价或者免收费。 -/
def ticketPricingRequirements
    (governmentPrice governmentGuidedPrice investmentRecovered
      priceReduced feeWaived : Bool) : Bool :=
  (governmentPrice || governmentGuidedPrice) &&
    (!investmentRecovered || priceReduced || feeWaived)

theorem recovered_cost_requires_price_relief
    (governmentPrice governmentGuidedPrice priceReduced feeWaived : Bool) :
    ticketPricingRequirements governmentPrice governmentGuidedPrice true priceReduced feeWaived =
      ((governmentPrice || governmentGuidedPrice) && (priceReduced || feeWaived)) := by
  simp [ticketPricingRequirements]

example : ticketPricingRequirements false true true false true = true := by decide
example : ticketPricingRequirements true false true false false = false := by decide

/- 原文
第四十二条　县级以上人民政府应当完善旅游投诉机制，指定或者设立统一的旅游投诉受理机构，公布旅游投诉受理地点、电话、网络地址等信息，受理投诉。
文化和旅游主管部门和有关部门接到旅游投诉后，应当当即作出处理。不能当即处理，属于本部门职责范围的，应当自接到投诉之日起四十日内作出处理；属于其他部门的，应当在三个工作日内移交有关部门处理，并告知投诉者。旅游投诉受理机构、受移交部门之间不得相互推诿。
-/

/- 不能当即处理的旅游投诉。属于本部门职责的，自接到投诉起四十日内处理。属于其他部门职责的，三个工作日内移交，并告知投诉者。 -/
def delayedComplaintRequirements (withinJurisdiction : Bool)
    (handledInDays transferredInWorkingDays : Option Nat) (complainantNotified : Bool) :
    Prop :=
  if withinJurisdiction then
    ∃ days : Nat, handledInDays = some days ∧ days ≤ 40
  else
    (∃ days : Nat, transferredInWorkingDays = some days ∧ days ≤ 3) ∧
      complainantNotified = true

theorem outside_jurisdiction_requires_transfer_and_notice
    (handledInDays transferredInWorkingDays : Option Nat) (complainantNotified : Bool) :
    delayedComplaintRequirements false handledInDays transferredInWorkingDays complainantNotified ↔
      (∃ days : Nat, transferredInWorkingDays = some days ∧ days ≤ 3) ∧
        complainantNotified = true := by
  simp [delayedComplaintRequirements]

example : delayedComplaintRequirements false none (some 3) true := by
  exact ⟨⟨3, rfl, by decide⟩, rfl⟩

example : ¬ delayedComplaintRequirements false none (some 3) false := by
  intro h
  exact Bool.noConfusion h.2

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区旅游条例»
