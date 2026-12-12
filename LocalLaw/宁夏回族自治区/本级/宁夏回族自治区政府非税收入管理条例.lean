import Std

/- 《宁夏回族自治区政府非税收入管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2014-07-23，施行日 2014-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区政府非税收入管理条例»

/- 原文
第九条　执收单位依法委托其他单位征收的，应当将委托事项报自治区财政部门备案。
执收单位应当监督受委托单位的征收行为，并对征收行为的后果承担法律责任；受委托单位应当在委托范围内以执收单位的名义征收非税收入，不得转委托。
-/

/- 受委托单位征收。征收须在委托范围内，以执收单位名义实施，且不得转委托。 -/
def delegatedCollection (withinScope inCollectorName subdelegates : Bool) : Prop :=
  (withinScope && inCollectorName && !subdelegates) = true

theorem delegatedCollection_noSubdelegation (withinScope inCollectorName subdelegates : Bool)
    (h : delegatedCollection withinScope inCollectorName subdelegates) :
    subdelegates = false := by
  cases withinScope <;> cases inCollectorName <;> cases subdelegates <;> simp [delegatedCollection] at h ⊢

example : delegatedCollection true true false := by simp [delegatedCollection]
example : ¬ delegatedCollection true true true := by simp [delegatedCollection]

/- 原文
第十八条　非税收入应当直接缴入国库，或者通过财政汇缴结算账户按照规定期限划转国库。国家和自治区规定缴入财政专户的除外。
任何单位和个人不得隐瞒、截留、滞留、挤占、坐支、挪用、私分或者变相私分非税收入资金。
-/

/- 非税收入缴库路径。依法缴入财政专户的属于缴库规则的例外，其他收入须直接缴库或经财政汇缴结算账户按期划转。 -/
def treasuryRoute (specialAccountException directDeposit timelySettlementTransfer : Bool) : Prop :=
  (specialAccountException || directDeposit || timelySettlementTransfer) = true

theorem treasuryRoute_requiresTimelyTransfer (timelySettlementTransfer : Bool)
    (h : treasuryRoute false false timelySettlementTransfer) :
    timelySettlementTransfer = true := by
  simpa [treasuryRoute] using h

example : treasuryRoute true false false := by simp [treasuryRoute]
example : ¬ treasuryRoute false false false := by simp [treasuryRoute]

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区政府非税收入管理条例»
