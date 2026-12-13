import Std

/- 《重庆市促进科技成果转化条例》
重庆市人民代表大会常务委员会 · 索引公布日 1999-07-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
-/

namespace LocalLaw.«重庆市».«重庆市促进科技成果转化条例»

/- 原文
第十一条　按照国家有关规定，金融机构应当在信贷方面支持科技成果转化，增加用于科技成果转化的贷款。
金融机构对符合贷款条件的重大科技成果转化项目，应优先予以安排，并可在贷款利率上给予优惠。
-/

/- 重大科技成果转化项目的信贷安排。对符合贷款条件的重大科技成果转化项目优先安排，并可给予贷款利率优惠。 -/
def priorityCredit (major eligible : Bool) : Bool := major && eligible

theorem priorityCredit_requires_both (major eligible : Bool) :
    priorityCredit major eligible = true ↔ major = true ∧ eligible = true := by
  simp [priorityCredit]

example : priorityCredit true true = true := by decide
example : priorityCredit true false = false := by decide
example : priorityCredit false true = false := by decide

/- 原文
第十二条　科研机构、高等学校及其科技人员可以采取多种方式转化高新技术成果，创办高新技术企业。以高新技术成果出资、入股的，高新技术成果的作价金额可达到公司或企业注册资本的百分之三十五，合作各方另有约定的，从其约定。
-/

/- 以高新技术成果出资或入股的作价。未另行约定时以注册资本的百分之三十五为上限，另有约定时按约定判断。 -/
def contributionWithinLimit (valuation capital : Nat) (agreementCompliance : Option Bool) : Bool :=
  match agreementCompliance with
  | some complies => complies
  | none => decide (100 * valuation ≤ 35 * capital)

theorem defaultContribution_accepts_exact_limit (valuation capital : Nat)
    (exactLimit : 100 * valuation = 35 * capital) :
    contributionWithinLimit valuation capital none = true := by
  simp [contributionWithinLimit, exactLimit]

example : contributionWithinLimit 35 100 none = true := by decide
example : contributionWithinLimit 36 100 none = false := by decide
example : contributionWithinLimit 36 100 (some true) = true := by decide
example : contributionWithinLimit 30 100 (some false) = false := by decide

/- 原文
第十三条　科技成果完成单位将其职务科技成果转让给他人实施的，单位应当从转让该项职务科技成果所取得的净收入中，按照不低于百分之二十的比例提取资金，对完成该项科技成果及其转让做出重要贡献的人员给予一次性奖励。
-/

/- 职务科技成果转让的一次性奖励。完成单位转让职务科技成果供他人实施时，应从转让净收入按不低于百分之二十提取资金，向完成及转让作出重要贡献的人员给付一次性奖励。 -/
def transferAwardComplies (netIncome extracted : Nat)
    (importantContribution oneTime : Bool) : Bool :=
  decide (20 * netIncome ≤ 100 * extracted) && importantContribution && oneTime

theorem transferAward_accepts_exact_minimum (netIncome extracted : Nat)
    (exactMinimum : 20 * netIncome = 100 * extracted) :
    transferAwardComplies netIncome extracted true true = true := by
  simp [transferAwardComplies, exactMinimum]

example : transferAwardComplies 100 20 true true = true := by decide
example : transferAwardComplies 100 19 true true = false := by decide
example : transferAwardComplies 100 20 true false = false := by decide

/- 原文
第十五条　科技成果实施转化成功投产后，成果实施单位应当连续三至五年，每年从实施该项科技成果的净收入中按照不低于百分之五的比例提取资金，对在实施过程中做出重要贡献的管理决策人给予奖励。其奖励总额超过该实施转化项目年净收入百分之二十的，由该单位职工代表大会或相应组织讨论决定。年净收入由税务部门核定。
-/

/- 科技成果成功转化投产后的管理决策人奖励。连续三至五年按年提取至少净收入的百分之五奖励作出重要贡献的管理决策人；超过年净收入百分之二十时须由职工代表大会或相应组织讨论决定。 -/
def validAwardDuration (years : Nat) : Bool := decide (3 ≤ years ∧ years ≤ 5)

def annualAwardComplies (assessedIncome reward : Nat) (assemblyDecided : Bool) : Bool :=
  decide (5 * assessedIncome ≤ 100 * reward) &&
    (decide (100 * reward ≤ 20 * assessedIncome) || assemblyDecided)

theorem annualAward_exact_twenty_percent (assessedIncome reward : Nat)
    (exactThreshold : 100 * reward = 20 * assessedIncome) :
    annualAwardComplies assessedIncome reward false = true := by
  have minimum : 5 * assessedIncome ≤ 20 * assessedIncome :=
    Nat.mul_le_mul_right assessedIncome (by decide)
  simp [annualAwardComplies, exactThreshold, minimum]

example : (validAwardDuration 3 && annualAwardComplies 100 5 false) = true := by decide
example : (validAwardDuration 6 && annualAwardComplies 100 5 false) = false := by decide
example : annualAwardComplies 100 21 false = false := by decide
example : annualAwardComplies 100 21 true = true := by decide

end LocalLaw.«重庆市».«重庆市促进科技成果转化条例»


/- 《重庆市促进科技成果转化条例》
重庆市人民代表大会常务委员会 · 索引公布日 1999-07-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市促进科技成果转化条例».Extra18

/- 原文
第十八条　科研机构、高等学校的技术转让收入免征营业税。服务于各行业的技术成果转让、技术培训、技术咨询、技术服务、技术承包所取得的技术性服务收入免征企业所得税。
-/

/- 历史文本税收豁免。科研机构高校技术转让收入免营业税；条文列明技术性服务收入免企业所得税。不判断现行效力。 -/
def archivedTechnologyTaxExemptions (researchOrHigherEdTransferIncome coveredTechnicalServiceIncome : Bool) : Bool × Bool :=
  (researchOrHigherEdTransferIncome, coveredTechnicalServiceIncome)
theorem legacyScienceIncomeTaxTreatment :
    archivedTechnologyTaxExemptions true false = (true, false) := by rfl
example : archivedTechnologyTaxExemptions false true = (false, true) := by decide
example : archivedTechnologyTaxExemptions false true ≠ (true, true) := by decide

end LocalLaw.«重庆市».«本级».«重庆市促进科技成果转化条例».Extra18
