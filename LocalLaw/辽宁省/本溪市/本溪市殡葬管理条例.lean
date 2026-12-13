import Std

/- 《本溪市殡葬管理条例》
本溪市人民代表大会常务委员会 · 施行日 2002-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市殡葬管理条例»

/- 原文
第十三条　安葬骨灰的公墓和农村公益性墓地墓穴每个占地面积不得超过1平方米，国家规定可以土葬的少数民族埋葬遗体的墓穴每个占地面积不得超过4平方米。
-/

/- 两类墓穴的面积上限。对条文所列骨灰墓穴和国家规定可以土葬的少数民族遗体墓穴分别建模，面积以平方厘米计 -/
inductive CoveredGrave where
  | ashesInCoveredCemetery
  | nationalMinorityBurialException

def areaLimitCm2 : CoveredGrave → Nat
  | .ashesInCoveredCemetery => 10000
  | .nationalMinorityBurialException => 40000

def withinGraveAreaLimit (kind : CoveredGrave) (areaCm2 : Nat) : Prop :=
  areaCm2 ≤ areaLimitCm2 kind

theorem graveAreaCaps :
    areaLimitCm2 .ashesInCoveredCemetery = 10000 ∧
      areaLimitCm2 .nationalMinorityBurialException = 40000 := ⟨rfl, rfl⟩

example : withinGraveAreaLimit .ashesInCoveredCemetery 10000 := by
  unfold withinGraveAreaLimit areaLimitCm2
  decide

example : ¬ withinGraveAreaLimit .nationalMinorityBurialException 40001 := by
  unfold withinGraveAreaLimit areaLimitCm2
  decide

/- 原文
第三十条　除国家规定允许土葬的少数民族外，各单位和相关部门在支付丧葬抚恤金、丧葬补助费等费用时，必须凭殡仪馆或市、自治县殡葬管理机构出具的火化证明，无火化证明的一律不得支付。
-/

/- 丧葬费用支付的凭证要求。以国家规定允许土葬的少数民族为例外，其他情形须持法定机构出具的火化证明 -/
def meetsPaymentEvidenceRule (nationalMinorityBurialException funeralHomeCertificate
    municipalOfficeCertificate autonomousCountyOfficeCertificate : Bool) : Bool :=
  nationalMinorityBurialException || funeralHomeCertificate || municipalOfficeCertificate ||
    autonomousCountyOfficeCertificate

theorem nonExemptPaymentRequiresCremationCertificate :
    meetsPaymentEvidenceRule false false false false = false := rfl

example : meetsPaymentEvidenceRule true false false false = true := by decide
example : meetsPaymentEvidenceRule false false true false = true := by decide
example : meetsPaymentEvidenceRule false false false false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市殡葬管理条例»


/- 《本溪市殡葬管理条例》
本溪市人民代表大会常务委员会 · 施行日 2002-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市殡葬管理条例».Extra25

/- 原文
第二十五条　患传染病死亡的或腐烂的遗体，按照《中华人民共和国传染病防治法》的有关规定处理。
-/

/- 传染病遗体处理的法律适用。患传染病死亡或腐烂的遗体依传染病防治法有关规定处理。 -/
def funeralInfectiousDiseaseLawApplies (diedFromInfectiousDisease decomposed : Bool) : Bool :=
  diedFromInfectiousDisease || decomposed
theorem funeralInfectiousDiseaseLawReference (diedFromInfectiousDisease decomposed : Bool) :
    funeralInfectiousDiseaseLawApplies diedFromInfectiousDisease decomposed = true ↔
    diedFromInfectiousDisease = true ∨ decomposed = true := by
  simp [funeralInfectiousDiseaseLawApplies, Bool.or_eq_true]
example : funeralInfectiousDiseaseLawApplies false true = true := by decide
example : funeralInfectiousDiseaseLawApplies false false = false := by decide

/- 原文
第四十七条　采取强制执行措施所需费用，由被执行人承担。
-/

/- 强制执行费用承担。采取强制执行措施所需费用由被执行人承担。 -/
inductive FuneralEnforcementActor where
  | enforcementSubject | enforcementAuthority | other
  deriving DecidableEq
def bearsFuneralEnforcementCost (measuresTaken : Bool) (actor : FuneralEnforcementActor) : Bool :=
  measuresTaken && (actor == .enforcementSubject)
theorem enforcementCostBearerIff (actor : FuneralEnforcementActor) :
    bearsFuneralEnforcementCost true actor = true ↔ actor = .enforcementSubject := by
  simp [bearsFuneralEnforcementCost]
example : bearsFuneralEnforcementCost true .enforcementSubject = true := by decide
example : bearsFuneralEnforcementCost true .enforcementAuthority = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市殡葬管理条例».Extra25
