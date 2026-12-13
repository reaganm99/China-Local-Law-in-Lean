import Std

/- 《重庆市人口与计划生育条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-11-25
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人口与计划生育条例»

/- 原文
第二十八条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，由当地乡镇人民政府或者街道办事处分别发给《独生子女父母光荣证》。
获得《独生子女父母光荣证》的夫妻，享受以下独生子女父母奖励：
（一）独生子女父母从取得《独生子女父母光荣证》之月起至子女十四周岁止，每月分别发给二点五元至五元的奖励金，或者给予总额不低于三百元的一次性奖励；
（二）在招工、录（聘）用、解决住房、扶贫、救济以及子女入托、入学、养老、医疗等方面，在同等条件下优先照顾;
（三）居民年老后，所在区县（自治县）人民政府或者集体经济组织通过提供必需的生产生活资料、办理养老保险、发给奖励扶助金等方式，对其生产、生活、就医等给予照顾；
（四）职工未参加城镇职工基本养老保险的，退休后增发百分之五的退休金；职工参加城镇职工基本养老保险的，退休后按照基本养老保险有关规定增发基本养老金；
获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。市、区县（自治县）人民政府建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
独生子女父母奖励金，财政拨款的国家机关、事业单位由财政开支，企业单位列入成本税前开支。职工以外的其他人员由当地人民政府统筹解决。
-/

/- 第二款第一项的金额标准。适用奖励的持证夫妻，每位父母的月奖励金在二点五元至五元之间，或者适用总额不低于三百元的一次性奖励。金额以分计。 -/
inductive RewardPayment where
  | monthly (firstParentFen secondParentFen : Nat)
  | lumpSum (totalFen : Nat)

def rewardAmountValid : RewardPayment → Prop
  | .monthly first second => (250 ≤ first ∧ first ≤ 500) ∧ (250 ≤ second ∧ second ≤ 500)
  | .lumpSum total => 30000 ≤ total

instance (payment : RewardPayment) : Decidable (rewardAmountValid payment) := by
  cases payment <;> unfold rewardAmountValid <;> infer_instance

theorem monthlyRewardWithinBounds (first second : Nat)
    (h : rewardAmountValid (.monthly first second)) :
    250 ≤ first ∧ first ≤ 500 ∧ 250 ≤ second ∧ second ≤ 500 :=
  ⟨h.1.1, h.1.2, h.2.1, h.2.2⟩

example : rewardAmountValid (.monthly 250 500) := by decide
example : ¬ rewardAmountValid (.monthly 500 501) := by decide
example : rewardAmountValid (.lumpSum 30000) := by decide
example : ¬ rewardAmountValid (.lumpSum 29999) := by decide

/- 原文
第二十九条　各级人民政府对农村实行计划生育的家庭发展经济，给予资金、技术、培训等方面的支持、优惠；对实行计划生育的贫困家庭，在扶贫贷款、以工代赈、扶贫项目和社会救济等方面给予优先照顾。
-/

/- 农村家庭发展经济支持与贫困家庭优先照顾。农村实行计划生育的家庭发展经济适用支持、优惠。实行计划生育的贫困家庭适用扶贫等方面的优先照顾。 -/
def economicSupportApplies (practicesFamilyPlanning rural developingEconomy : Bool) : Bool :=
  practicesFamilyPlanning && rural && developingEconomy

def assistancePriorityApplies (practicesFamilyPlanning poor : Bool) : Bool :=
  practicesFamilyPlanning && poor

theorem ruralPoorFamilyTriggersBoth (planning rural developing poor : Bool)
    (hSupport : economicSupportApplies planning rural developing = true) (hPoor : poor = true) :
    assistancePriorityApplies planning poor = true := by
  cases planning <;> simp_all [economicSupportApplies, assistancePriorityApplies]

example : economicSupportApplies true true true = true := by decide
example : economicSupportApplies true false true = false := by decide
example : assistancePriorityApplies true true = true := by decide
example : assistancePriorityApplies false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人口与计划生育条例»


/- 《重庆市人口与计划生育条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-11-25
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人口与计划生育条例».Extra17

/- 原文
第十七条　计划生育科学研究、宣传教育、药具管理和技术服务等机构负责人口与计划生育科学技术研究、宣传教育、免费避孕药具供应、技术服务和生殖保健工作。
-/

/- 计划生育机构职责。所列机构承担科研宣传、免费药具供应、技术服务及保健工作的组织管理。 -/
def familyPlanningInstitutionMandate (research publicEducation freeSupplyAdministration technicalServiceAdministration reproductiveHealthAdministration : Bool) : Bool :=
  research && publicEducation && freeSupplyAdministration && technicalServiceAdministration && reproductiveHealthAdministration

theorem familyPlanningInstitutionMandateIff (research publicEducation freeSupplyAdministration technicalServiceAdministration reproductiveHealthAdministration : Bool) :
    familyPlanningInstitutionMandate research publicEducation freeSupplyAdministration technicalServiceAdministration reproductiveHealthAdministration = true ↔ research = true ∧ publicEducation = true ∧ freeSupplyAdministration = true ∧ technicalServiceAdministration = true ∧ reproductiveHealthAdministration = true := by
  simp [familyPlanningInstitutionMandate, Bool.and_eq_true, and_assoc]

example : familyPlanningInstitutionMandate true true true true true = true := by decide
example : familyPlanningInstitutionMandate false true true true true = false := by decide
example : familyPlanningInstitutionMandate true false true true true = false := by decide
example : familyPlanningInstitutionMandate true true false true true = false := by decide
example : familyPlanningInstitutionMandate true true true false true = false := by decide
example : familyPlanningInstitutionMandate true true true true false = false := by decide

/- 原文
第二十七条　职工接受计划生育手术的，享受国家规定的假期，计划生育手术假期视为工作时间。计划生育手术住院期间确需护理的，根据手术单位建议，给予其配偶护理假，护理假视为工作时间。
-/

/- 职工假期与配偶护理假。职工接受条文所指手术，享受国家规定的假期并视为工作时间。住院期间确需护理且手术单位提出建议时，配偶享受计入工作时间的护理假。 -/
def familyPlanningLeaveAsWork (employee coveredProcedure nationalLeaveDay : Bool) : Bool :=
  employee && coveredProcedure && nationalLeaveDay
example : familyPlanningLeaveAsWork true true true = true := by decide
example : familyPlanningLeaveAsWork true true false = false := by decide
def spouseCareLeaveAsWork (inpatient necessaryCare recommendedByProvider : Bool) : Bool :=
  inpatient && necessaryCare && recommendedByProvider
theorem spouseCareLeaveRequirements (inpatient necessaryCare recommendedByProvider : Bool) :
    spouseCareLeaveAsWork inpatient necessaryCare recommendedByProvider = true ↔
    inpatient = true ∧ necessaryCare = true ∧ recommendedByProvider = true := by
  simp [spouseCareLeaveAsWork, Bool.and_eq_true, and_assoc]
example : spouseCareLeaveAsWork true true true = true := by decide
example : spouseCareLeaveAsWork true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人口与计划生育条例».Extra17
