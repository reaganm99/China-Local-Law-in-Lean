import Std

/- 《宁夏回族自治区节约用水条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区节约用水条例»

/- 原文
第十三条　依法制定地方用水定额，由自治区人民政府有关行业主管部门提出，经本级水行政、标准化主管部门审核同意后，由自治区人民政府公布，并按照规定报送备案。
用水定额应当根据经济社会发展水平、水资源状况、产业结构变化和技术进步等情况适时修订。
-/

/- 地方用水定额制定。有关行业主管部门提出定额，经本级水行政及标准化主管部门审核同意后，由自治区人民政府公布并按规定备案。 -/
def quotaProcedure (industryProposal : Bool) (waterApproval standardsApproval publication : Nat)
    (publishedByRegion filedAsRequired : Bool) : Prop :=
  industryProposal = true ∧ waterApproval < publication ∧ standardsApproval < publication ∧
    publishedByRegion = true ∧ filedAsRequired = true
theorem publicationBeforeApprovalInsufficient
    (proposed published filed : Bool) (waterApproval standardsApproval publication : Nat)
    (early : publication ≤ waterApproval ∨ publication ≤ standardsApproval) :
    ¬ quotaProcedure proposed waterApproval standardsApproval publication published filed := by
  intro compliance
  cases early with
  | inl water => exact Nat.not_lt_of_ge water compliance.2.1
  | inr standards => exact Nat.not_lt_of_ge standards compliance.2.2.1
example : quotaProcedure true 1 2 3 true true := by unfold quotaProcedure; decide
example : ¬ quotaProcedure true 1 4 3 true true := by unfold quotaProcedure; decide
example : ¬ quotaProcedure true 1 2 3 true false := by unfold quotaProcedure; decide

/- 原文
第三十一条　县级以上人民政府有关部门应当加强对公共供水管网设施运行的监督管理，支持和推动老旧供水管网设施改造。
公共供水企业和自建用水管网设施的单位应当加强供水、用水管网设施运行和维护管理，建立供水、用水管网设施漏损控制体系，采取措施控制水的漏损。超出供水管网设施漏损控制国家标准的漏水损失，不得计入公共供水企业定价成本。
-/

/- 供水企业定价成本。超出国家漏损控制标准的漏水损失不得计入公共供水企业定价成本。 -/
def leakageCostRestriction (publicSupplier excessLossIncluded : Bool) (loss standard : Nat) : Prop :=
  publicSupplier = true → standard < loss → excessLossIncluded = false
theorem excessLossInclusionViolates (loss standard : Nat) (above : standard < loss) :
    ¬ leakageCostRestriction true true loss standard := by
  intro compliant
  cases compliant rfl above
example : leakageCostRestriction true false 11 10 := by unfold leakageCostRestriction; decide
example : leakageCostRestriction true true 10 10 := by unfold leakageCostRestriction; decide
example : ¬ leakageCostRestriction true true 11 10 := by unfold leakageCostRestriction; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区节约用水条例»
