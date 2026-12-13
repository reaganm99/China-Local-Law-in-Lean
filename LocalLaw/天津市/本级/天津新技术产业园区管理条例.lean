import Std

/- 《天津新技术产业园区管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2016-03-30，施行日 2016-03-30
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
-/

namespace LocalLaw.«天津市».«天津新技术产业园区管理条例»

/- 原文
第二十条　初审合格的高新技术企业经营期满一年的，应当向园区管委会提出认定申请。经园区管委会审核，符合本条例第十七条规定的，即认定为高新技术企业，发给高新技术企业认定证书，并批准其正式享受本条例规定的优惠待遇。经审核不合格的企业，不得享受本条例规定的优惠待遇，并由税务部门追缴该企业已被减免的税款。
-/

/- 初审合格企业的认定申请时点。初审合格的高新技术企业经营期满一年后，应向园区管委会提出认定申请。 -/
def recognitionApplicationRequired (passedPreliminaryReview : Bool)
    (completedOperatingYears : Nat) : Prop :=
  passedPreliminaryReview = true ∧ 1 ≤ completedOperatingYears

theorem recognitionApplicationAtCompletedYear (years : Nat) :
    recognitionApplicationRequired true years ↔ 1 ≤ years := by
  simp [recognitionApplicationRequired]

example : recognitionApplicationRequired true 1 := by
  unfold recognitionApplicationRequired
  decide
example : ¬ recognitionApplicationRequired true 0 := by
  unfold recognitionApplicationRequired
  decide
example : ¬ recognitionApplicationRequired false 2 := by
  unfold recognitionApplicationRequired
  decide

end LocalLaw.«天津市».«天津新技术产业园区管理条例»


/- 《天津新技术产业园区管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2016-03-30，施行日 2016-03-30
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
-/

namespace LocalLaw.«天津市».«本级».«天津新技术产业园区管理条例».Extra2

/- 原文
第二条　天津新技术产业园区（以下简称园区）是经中华人民共和国国务院批准的国家高新技术产业开发区。园区由华苑产业区，政策区和京津塘高速公路沿线高新技术产业带各辐射区（以下简称辐射区）组成。
华苑产业区、政策区和辐射区按照国务院批准的区域范围和面积界定。
-/

/- 园区组成与范围。华苑产业区政策区辐射区按国务院批准范围界定 -/
def tianjinTechnologyParkArea (approvedScope huayuan policyArea radiationArea : Bool) : Bool :=
  approvedScope && (huayuan || policyArea || radiationArea)

theorem technologyParkAreaBoundary : tianjinTechnologyParkArea true false false true = true := by decide

example : tianjinTechnologyParkArea true true false false = true := by decide
example : tianjinTechnologyParkArea false true false false = false := by decide

/- 原文
第十九条　初审合格的高新技术企业，位于华苑产业区和政策区内的依法到园区工商、税务管理部门办理工商、税务登记；位于辐射区内的依法到所在区、县工商、税务管理部门办理工商、税务登记。
-/

/- 高新企业工商税务登记机关。初审合格后华苑产业区和政策区到园区部门登记，辐射区去所在区县登记 -/
def highTechRegistrationAtProperOffice
    (prequalified huayuanOrPolicy radiationArea parkOffice districtCountyOffice : Bool) : Bool :=
  prequalified && ((huayuanOrPolicy && parkOffice) || (radiationArea && districtCountyOffice))

theorem technologyParkRegistrationBoundary : highTechRegistrationAtProperOffice true true false true false = true ∧ highTechRegistrationAtProperOffice true true false false true = false := by decide

example : highTechRegistrationAtProperOffice true false true false true = true := by decide
example : highTechRegistrationAtProperOffice false false true false true = false := by decide

/- 原文
第三十一条　园区内的高新技术企业，按百分之十五的税率征收企业所得税。
-/

/- 历史文本税率。园区高新技术企业档案规定企业所得税税率为百分之十五 -/
def highTechTaxRateMatches (eligibleParkEnterprise : Bool) (percent : Nat) : Bool :=
  eligibleParkEnterprise && decide (percent = 15)

theorem highTechEnterpriseTaxRateBoundary : highTechTaxRateMatches true 15 = true ∧ highTechTaxRateMatches true 16 = false := by decide

example : highTechTaxRateMatches true 15 = true := by decide
example : highTechTaxRateMatches false 15 = false := by decide

/- 原文
第三十二条　新办的高新技术企业自投产年度起，第一年和第二年免征企业所得税。
对被认定为高新技术企业的生产性外商投资企业，从获利年度起，第一年和第二年免征企业所得税，第三年至第五年减半征收企业所得税。
-/

/- 档案版本免减企业所得税期间。新办高企投产后头两年免税；认定为高企的生产性外企自获利后头两年免税、第三至第五年减半 -/
inductive HighTechHistoricRelief where
  | exempt | halfRate | ordinary
  deriving DecidableEq

def newHighTechHistoricRelief (yearFromProduction : Nat) : HighTechHistoricRelief :=
  if 1 ≤ yearFromProduction ∧ yearFromProduction ≤ 2 then .exempt else .ordinary

def foreignHighTechHistoricRelief (yearFromProfit : Nat) : HighTechHistoricRelief :=
  if 1 ≤ yearFromProfit ∧ yearFromProfit ≤ 2 then .exempt
  else if 3 ≤ yearFromProfit ∧ yearFromProfit ≤ 5 then .halfRate else .ordinary

theorem highTechEnterpriseTaxReliefBoundary : foreignHighTechHistoricRelief 2 = .exempt ∧ foreignHighTechHistoricRelief 3 = .halfRate ∧ foreignHighTechHistoricRelief 6 = .ordinary := by decide

example : newHighTechHistoricRelief 2 = .exempt := by decide
example : newHighTechHistoricRelief 3 ≠ .exempt := by decide

/- 原文
第三十三条　园区内的高新技术企业进行技术转让，以及在技术转让过程中发生的与技术转让有关的技术咨询、技术服务、技术培训的所得，年净收入在五十万元以下部分，免征企业所得税。
-/

/- 技术转让相关所得免税部分。经确认符合的技术转让及所列活动年净收入中免税部分最多五十万元 -/
def eligibleTechnicalIncomeExemptPortion (coveredParkEnterprise eligibleIncome : Bool) (annualNetYuan : Nat) : Nat :=
  if coveredParkEnterprise && eligibleIncome then min annualNetYuan 500000 else 0

theorem technologyTransferIncomeExemptionBoundary : eligibleTechnicalIncomeExemptPortion true true 500001 = 500000 := by decide

example : eligibleTechnicalIncomeExemptPortion true true 499999 = 499999 := by decide
example : eligibleTechnicalIncomeExemptPortion false true 499999 = 0 := by decide

/- 原文
第三十五条　园区内高新技术企业自筹资金新建的技术开发和生产经营用房，按照国家产业政策规定，免征固定资产投资方向调节税。
-/

/- 历史文本中新建开发经营用房调节税免税条件。园区高新企业自筹新建技术开发或产营用房并符合国家产业政策时免征 -/
def developmentBuildingHistoricRelief (parkHighTech selfFinanced newlyBuilt coveredUses agreesWithNationalPolicy : Bool) : Bool :=
  parkHighTech && selfFinanced && newlyBuilt && coveredUses && agreesWithNationalPolicy

theorem developmentBuildingInvestmentTaxReliefBoundary : developmentBuildingHistoricRelief true true true true false = false := by decide

example : developmentBuildingHistoricRelief true true true true true = true := by decide
example : developmentBuildingHistoricRelief true false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津新技术产业园区管理条例».Extra2
