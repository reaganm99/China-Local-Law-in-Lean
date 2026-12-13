import Std

/- 《吉林市防洪条例》
吉林市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-08-08
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市防洪条例»

/- 原文
第二十条　县级以上人民政府应依据有关规定，筹集防洪工程建设和维护、河道整治、防洪规划制定、防汛抢险物资储备及防汛现代化建设等所需资金和安排劳务。
水利建设基金、小型农田水利补助费应优先安排防洪工程建设和维护、河道整治、防洪规划制定、防汛抢险物资储备及防汛现代化建设所需资金。
对投资较大、本级财政无力安排的防洪工程项目，在采取临时应急度汛措施的同时，按其立项程序逐级请批，列入水利建设计划。
-/

/- 第三款。投资较大且本级财政无力安排时，防洪工程应采取临时应急度汛措施、依立项程序逐级请批并列入水利建设计划 -/
def FloodProjectResponseRequired (largeInvestment localFundingAvailable : Bool) : Prop :=
  largeInvestment = true ∧ localFundingAvailable = false

def FloodProjectResponseComplete (temporaryMeasures approvalRequestedByLevel includedInPlan : Bool) : Prop :=
  temporaryMeasures = true ∧ approvalRequestedByLevel = true ∧ includedInPlan = true

def FloodProjectMeetsResponseRule (largeInvestment localFundingAvailable temporaryMeasures
    approvalRequestedByLevel includedInPlan : Bool) : Prop :=
  FloodProjectResponseRequired largeInvestment localFundingAvailable →
    FloodProjectResponseComplete temporaryMeasures approvalRequestedByLevel includedInPlan

theorem largeUnfundedFloodProjectRequiresAllMeasures
    (largeInvestment localFundingAvailable temporaryMeasures approvalRequestedByLevel includedInPlan : Bool)
    (large : largeInvestment = true) (unfunded : localFundingAvailable = false)
    (complies : FloodProjectMeetsResponseRule largeInvestment localFundingAvailable temporaryMeasures
      approvalRequestedByLevel includedInPlan) :
    temporaryMeasures = true ∧ approvalRequestedByLevel = true ∧ includedInPlan = true :=
  complies ⟨large, unfunded⟩

example : FloodProjectMeetsResponseRule true false true true true := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired, FloodProjectResponseComplete]
example : ¬ FloodProjectMeetsResponseRule true false true false true := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired, FloodProjectResponseComplete]
example : FloodProjectMeetsResponseRule true true false false false := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired]

end LocalLaw.«吉林省».«吉林市».«吉林市防洪条例»


/- 《吉林市防洪条例》
吉林市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-08-08
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市防洪条例».Extra19

/- 原文
第十九条　对水源涵养林、水土保持林等防护林须加强管理和保护，只准进行抚育和更新性质的采伐。
-/

/- 全文。水源涵养林等防护林仅准抚育更新性质采伐。 -/
def protectedForestFelling19 (protectedForest tendingFelling renewalFelling : Bool) : Bool := protectedForest && (tendingFelling || renewalFelling)
theorem protectedForestFelling19Positive : protectedForestFelling19 true false true = true := rfl
example : protectedForestFelling19 true false true = true := rfl
example : protectedForestFelling19 true false false = false := rfl

/- 原文
第二十四条　本条例自公告之日起施行。
-/

/- 施行日。自公告之日起施行，档案公布和施行同为2023年8月8日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def floodRuleCommenced24 (date : Nat) : Bool := decide (20230808 ≤ date)
theorem floodRuleAnnouncement24 : floodRuleCommenced24 20230808 = true := by decide
example : floodRuleCommenced24 20230809 = true := by decide
example : floodRuleCommenced24 20230807 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市防洪条例».Extra19
