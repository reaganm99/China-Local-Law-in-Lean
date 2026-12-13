import Std

/- 《杭州市企业工资集体协商条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-04-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市企业工资集体协商条例»

/- 原文
第十条　实行计件工资制的企业,应当通过协商确定劳动定额和计件单价标准。
协商确定的劳动定额标准，应当是本企业同岗位百分之九十以上的职工在法定工作时间内、正常劳动条件下能够完成的工作量。
-/

/- 第十条 计件工资制下的劳动定额和计件单价。两项标准均须经协商确定，且在法定工作时间和正常劳动条件下能够完成定额的同岗位职工至少占九成 -/
def pieceRateCompliant (quotaNegotiated priceNegotiated : Bool)
    (eligible samePosition : Nat) : Prop :=
  quotaNegotiated = true ∧ priceNegotiated = true ∧
    0 < samePosition ∧ eligible ≤ samePosition ∧ 9 * samePosition ≤ 10 * eligible

theorem quota_at_ninety_percent (groups : Nat) (positive : 0 < groups) :
    pieceRateCompliant true true (9 * groups) (10 * groups) := by
  refine ⟨rfl, rfl, by omega, by omega, ?_⟩
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : pieceRateCompliant true true 90 100 := by
  unfold pieceRateCompliant
  decide

example : ¬ pieceRateCompliant true true 89 100 := by
  unfold pieceRateCompliant
  decide

example : ¬ pieceRateCompliant true false 90 100 := by
  unfold pieceRateCompliant
  decide

/- 原文
第十七条　工资集体协商双方首席代表可以书面委托本企业以外的工资集体协商指导员等其他具有专业知识的人员担任协商代表，但受委托的人数不得超过本方协商代表的三分之一。
-/

/- 第十七条 外部专业人员担任协商代表。首席代表须以书面形式委托具专业知识的企业外人员，且受委托人数不得超过本方代表总数三分之一 -/
def externalDelegationAllowed (byChief written externalProfessional : Bool)
    (delegated total : Nat) : Prop :=
  byChief = true ∧ written = true ∧ externalProfessional = true ∧
    3 * delegated ≤ total

theorem external_delegate_requires_three {delegated total : Nat}
    (positive : 0 < delegated)
    (allowed : externalDelegationAllowed true true true delegated total) :
    3 ≤ total := by
  have limit := allowed.2.2.2
  omega

example : externalDelegationAllowed true true true 2 6 := by
  unfold externalDelegationAllowed
  decide

example : ¬ externalDelegationAllowed true true true 2 5 := by
  unfold externalDelegationAllowed
  decide

example : ¬ externalDelegationAllowed true false true 1 3 := by
  unfold externalDelegationAllowed
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市企业工资集体协商条例»


/- 《杭州市企业工资集体协商条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-04-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市企业工资集体协商条例».Extra3

/- 原文
第三条　本条例所称工资集体协商,是指职工方和企业方依法就企业内部工资分配制度、工资分配形式、工资收入水平、工资支付办法等工资专项集体合同事项进行平等协商的行为。
工资专项集体合同，是指职工方与企业方在协商一致基础上签订的有关工资等事项的书面协议，包括企业工资专项集体合同、行业性工资专项集体合同和区域性工资专项集体合同。
-/

/- 工资集体协商及专项集体合同。将依法平等协商与协商一致后签订书面协议区分，列明合同的企业、行业、区域三类 -/
inductive WageContractScope where
  | enterprise | industry | region

def isWageNegotiation (workerAndEnterprise lawful equal wageContractMatter : Bool) : Bool :=
  workerAndEnterprise && lawful && equal && wageContractMatter

def isWageCollectiveContract (_scope : WageContractScope)
    (workerAndEnterprise consensus signedWrittenAgreement wageMatter : Bool) : Bool :=
  workerAndEnterprise && consensus && signedWrittenAgreement && wageMatter

theorem writtenAgreementRequired (scope : WageContractScope) :
    isWageCollectiveContract scope true true false true = false := by rfl

example : isWageNegotiation true true true true = true := by decide
example : isWageNegotiation true true false true = false := by decide
example : isWageCollectiveContract .industry true true true true = true := by decide
example : isWageCollectiveContract .region true false true true = false := by decide

/- 原文
第三十二条　职工方协商代表由行业工会或者区域工会推荐，并经行业、区域职工代表大会审议通过，首席代表由行业工会或者区域工会负责人担任。
企业方协商代表由行业协会、商会或者工商联、企业联合会、企业家协会等企业代表组织选派或者协调区域内的企业，通过民主推选或者授权委托等方式产生，首席代表由企业方代表民主推选产生。
-/

/- 行业或区域工资协商代表。职工方代表须经工会推荐和职代会审议通过，工会负责人担任首席代表。企业方代表可由企业代表组织选派，或由该组织协调区域企业产生，首席代表由企业方代表民主推选 -/
def workerRepresentation (unionRecommendation congressApproval unionHeadAsChief : Bool) :
    Bool :=
  unionRecommendation && congressApproval && unionHeadAsChief

def enterpriseRepresentation
    (selectedByRepresentativeOrganization organizationCoordinatedRegionalSelection
      chiefElectedByRepresentatives : Bool) : Bool :=
  (selectedByRepresentativeOrganization || organizationCoordinatedRegionalSelection) &&
    chiefElectedByRepresentatives

theorem chiefElectionRequired (direct coordinated : Bool) :
    enterpriseRepresentation direct coordinated false = false := by
  simp [enterpriseRepresentation]

example : workerRepresentation true true true = true := by decide
example : workerRepresentation true false true = false := by decide
example : enterpriseRepresentation false true true = true := by decide
example : enterpriseRepresentation true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市企业工资集体协商条例».Extra3
