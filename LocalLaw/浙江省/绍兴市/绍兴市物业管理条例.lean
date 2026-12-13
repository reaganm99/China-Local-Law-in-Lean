import Std

/- 《绍兴市物业管理条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-03-31
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市物业管理条例»

/- 原文
第十七条　业主委员会未产生的，街道办事处、乡镇人民政府应当按照规定组建物业管理委员会，由其代为履行业主委员会职责，推动产生业主委员会。
业主委员会产生后，物业管理委员会自业主委员会备案之日起停止履行职责。
-/

/- 物业管理委员会的组建与停止履职。业主委员会未产生时组建物业管理委员会，业主委员会产生后从备案之日起停止履职 -/
def mustFormManagementCommittee (ownersCommitteeFormed : Bool) : Bool :=
  !ownersCommitteeFormed

def dutiesEndOnDay (ownersCommitteeFormed : Bool) (filingDay : Option Nat)
    (day : Nat) : Bool :=
  ownersCommitteeFormed && (filingDay.any (fun filed => decide (filed ≤ day)))

theorem beforeFilingDoesNotEndDuties (filingDay day : Nat) (prior : day < filingDay) :
    dutiesEndOnDay true (some filingDay) day = false := by
  have notReached : ¬ filingDay ≤ day := Nat.not_le_of_lt prior
  simp [dutiesEndOnDay, notReached]

example : mustFormManagementCommittee false = true := by decide
example : dutiesEndOnDay true (some 10) 10 = true := by decide
example : dutiesEndOnDay true (some 10) 9 = false := by decide
example : dutiesEndOnDay true none 10 = false := by decide

/- 原文
第三十九条　已竣工但尚未出售或者尚未交付给买受人的物业，其物业费由建设单位全额交纳。已交付使用的物业，其物业费由业主承担。业主应当按照物业服务合同约定按时支付物业费，不得以房屋空置、开发建设存在遗留问题、未接受或者无需接受相关物业服务等为由拒绝支付。
-/

/- 建设单位全额交纳物业费的条件。已竣工的物业尚未出售或者尚未交付买受人的，物业费由建设单位全额交纳 -/
def developerPaysFullFee (completed sold deliveredToBuyer : Bool) : Bool :=
  completed && (!sold || !deliveredToBuyer)

theorem saleWithoutDeliveryStillRequiresFullPayment (deliveredToBuyer : Bool) :
    developerPaysFullFee true true deliveredToBuyer = true ↔ deliveredToBuyer = false := by
  cases deliveredToBuyer <;> decide

example : developerPaysFullFee true true false = true := by decide
example : developerPaysFullFee true true true = false := by decide
example : developerPaysFullFee false false false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市物业管理条例»


/- 《绍兴市物业管理条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-03-31
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市物业管理条例».Extra28

/- 原文
第二十八条　前期物业服务合同约定期限尚未届满，但业主大会已按规定选聘物业服务人的，自业主委员会与新选聘的物业服务人签订的物业服务合同生效之日起，该前期物业服务合同终止。
-/

/- 全文。前期合同未到期且业主大会按规定选聘新的服务人时，前期合同自业委会签订的新合同生效之日起终止。 -/
def priorContractTerminated28
    (priorTermStillRunning lawfulSelection committeeSignedWithSelectedProvider : Bool)
    (newEffectiveDay today : Nat) : Bool :=
  priorTermStillRunning && lawfulSelection && committeeSignedWithSelectedProvider &&
    decide (newEffectiveDay ≤ today)

theorem terminatesOnNewEffectiveDate28 : priorContractTerminated28 true true true 10 10 = true := by decide
example : priorContractTerminated28 true true true 10 11 = true := by decide
example : priorContractTerminated28 true true true 10 9 = false := by decide
example : priorContractTerminated28 true true false 10 10 = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市物业管理条例».Extra28
