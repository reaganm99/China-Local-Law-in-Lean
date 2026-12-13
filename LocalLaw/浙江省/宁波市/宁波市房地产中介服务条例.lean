import Std

/- 《宁波市房地产中介服务条例》
宁波市人民代表大会常务委员会 · 索引公布日 2004-08-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市房地产中介服务条例»

/- 原文
第十三条　房地产中介合同未能履行或未能完全履行，中介服务机构不能收取或不能全额收取中介服务费，但因委托人过错造成的除外。
由于中介人员过错造成委托人经济损失的，由该中介服务机构承担赔偿责任，该机构可以对中介人员追偿。
-/

/- 第一款。按履行程度和委托人过错区分收费限制 -/
inductive Performance where
  | none | incomplete | complete

inductive FeeRestriction where
  | noFee | noFullFee | unrestrictedByThisClause
  deriving DecidableEq

def feeRestriction (performance : Performance) (causedByClientFault : Bool) :
    FeeRestriction :=
  match causedByClientFault, performance with
  | false, .none => .noFee
  | false, .incomplete => .noFullFee
  | _, _ => .unrestrictedByThisClause

theorem partialPerformancePrecludesFullFee :
    feeRestriction .incomplete false = .noFullFee := rfl

example : feeRestriction .none false = .noFee := rfl
example : feeRestriction .incomplete true = .unrestrictedByThisClause := rfl
example : feeRestriction .complete false = .unrestrictedByThisClause := rfl

/- 原文
第十五条　中介服务机构与当事人签订房地产中介合同后，转委托他人代理的，应当征得当事人的同意，并不得增收中介服务费。
-/

/- 签约后的转委托。转委托须取得当事人同意，并且不得增收服务费 -/
def delegationCompliant (consent : Bool) (additionalFee : Nat) : Prop :=
  consent = true ∧ additionalFee = 0

theorem delegationRequiresConsentAndNoIncrease (consent : Bool)
    (additionalFee : Nat) (compliant : delegationCompliant consent additionalFee) :
    consent = true ∧ additionalFee = 0 := compliant

example : delegationCompliant true 0 := ⟨rfl, rfl⟩
example : ¬ delegationCompliant false 0 := by
  intro compliant
  cases compliant.1
example : ¬ delegationCompliant true 1 := by
  intro compliant
  cases compliant.2

end LocalLaw.«浙江省».«宁波市».«宁波市房地产中介服务条例»


/- 《宁波市房地产中介服务条例》
宁波市人民代表大会常务委员会 · 索引公布日 2004-08-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市房地产中介服务条例».Extra14

/- 原文
第十四条　中介服务机构根据房地产中介合同为当事人提供中介服务后，当事人之间是否履约，不影响中介服务机构收取中介服务费，但中介服务机构与当事人另有约定的除外。
-/

/- 中介服务费。依合同已提供服务，中介收取服务费不受当事人履约影响；另有约定从其约定。 -/
def brokerageFeeDefaultApplies (serviceProvided alternativeAgreement : Bool) : Bool :=
  serviceProvided && !alternativeAgreement
theorem defaultBrokerageFeeEligibility (serviceProvided : Bool) :
    brokerageFeeDefaultApplies serviceProvided false = true ↔ serviceProvided = true := by
  simp [brokerageFeeDefaultApplies]
example : brokerageFeeDefaultApplies true false = true := by decide
example : brokerageFeeDefaultApplies true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市房地产中介服务条例».Extra14
