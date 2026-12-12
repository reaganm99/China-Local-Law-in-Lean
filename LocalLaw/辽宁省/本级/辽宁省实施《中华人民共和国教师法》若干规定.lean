import Std

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285ec4cc1df7
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国教师法》若干规定»

/- 原文
第五条　高等学校、中等职业学校以及成建制的成人学校按照有关法规的规定，自主进行教师管理；中小学校经县以上教育行政部门批准，可对教师的聘任、考核、奖惩、培训等进行自主管理。
-/

/- 中小学教师自主管理。以县级以上教育行政部门批准为条件。 -/
def schoolAutonomy (primaryOrSecondary countyOrHigher approved : Bool) : Bool :=
  primaryOrSecondary && countyOrHigher && approved

theorem schoolAutonomyRequirements (s c a : Bool) :
    schoolAutonomy s c a = true ↔ s = true ∧ c = true ∧ a = true := by
  cases s <;> cases c <;> cases a <;> decide

example : schoolAutonomy true true true = true := by decide
example : schoolAutonomy true false true = false := by decide

/- 原文
第七条　在学期间免交学费、享受专业奖学金的师范院校和非师范学校中师范专业的毕业生以及由国家补助、集体支付工资的教师转为国家支付工资的教师，应在教育教学单位至少服务5年。
由国家补助、集体支付工资的教师转为国家支付工资的教师在教育教学单位的服务期自转正之日起算。
-/

/- 指定师范毕业生和转为国家支付工资教师的服务年限。师范毕业生须同时具备免交学费和享受专业奖学金，转为国家支付工资的相应教师自转正起算。 -/
def teacherService (normalGraduate tuitionWaived scholarship converted : Bool)
    (educationYears yearsSinceRegularization : Nat) : Prop :=
  ((normalGraduate = true ∧ tuitionWaived = true ∧ scholarship = true) →
    5 ≤ educationYears) ∧ (converted = true → 5 ≤ yearsSinceRegularization)

theorem teacherServiceRequirements (n w s c : Bool) (y r : Nat)
    (h : teacherService n w s c y r) :
    (n = true ∧ w = true ∧ s = true → 5 ≤ y) ∧ (c = true → 5 ≤ r) := by
  exact h

example : teacherService true true true false 5 0 := by unfold teacherService; decide
example : ¬ teacherService false false false true 8 4 := by unfold teacherService; decide
example : teacherService true true false false 2 0 := by unfold teacherService; decide

/- 原文
第九条　高等学校及中等职业学校由校长按有关规定在上级有关部门核定的编制、职务限额、结构比例、职务工资总额内，自主聘用符合任职条件的人员担任相应的教师职务。中小学教师由学校或县以上教育行政部门聘任。
-/

/- 高校和中等职业学校校长自主聘用教师。有关规定及核定限额作为外部输入，核验编制、职务限额、结构比例、职务工资总额和任职条件。 -/
def principalAppointment (higherOrVocational byPrincipal otherRules qualified
    establishment postLimit structureRatio wageTotal : Bool) : Bool :=
  higherOrVocational && byPrincipal && otherRules && qualified &&
    establishment && postLimit && structureRatio && wageTotal

theorem appointmentRespectsAllLimits (s p r q e l a w : Bool)
    (h : principalAppointment s p r q e l a w = true) :
    e = true ∧ l = true ∧ a = true ∧ w = true ∧ q = true := by
  simp only [principalAppointment, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2, h.2, h.1.1.1.1.2⟩

example : principalAppointment true true true true true true true true = true := by decide
example : principalAppointment true true true true true true false true = false := by decide

/- 原文
第二十一条　各级人民政府的教育经费支出，应在财政预算中单独列项。各级人民政府教育财政拨款的增长，应当高于财政经常性收入的增长，并保证教师工资逐步增长，按月足额发放。拖欠教师工资的地区，应实行县统筹的办法。
-/

/- 本级人民政府教育预算与工资发放。预算单列、拨款增长率严格高于财政经常性收入增长率，工资逐步增长且按月足额发放，有拖欠地区须实行县统筹。 -/
def educationBudget (separate wageGrowing paidMonthlyInFull arrears countyPooling : Bool)
    (fundingGrowth recurringRevenueGrowth : Int) : Bool :=
  separate && decide (recurringRevenueGrowth < fundingGrowth) && wageGrowing &&
    paidMonthlyInFull && (!arrears || countyPooling)

theorem educationBudgetGrowthAndPooling (s g p a c : Bool) (f r : Int)
    (h : educationBudget s g p a c f r = true) :
    r < f ∧ (a = true → c = true) := by
  simp only [educationBudget, Bool.and_eq_true] at h
  exact ⟨of_decide_eq_true h.1.1.1.2, fun ha => by simpa [ha] using h.2⟩

example : educationBudget true true true true true 3 2 = true := by decide
example : educationBudget true true true false false 2 2 = false := by decide
example : educationBudget true true true true false 3 2 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国教师法》若干规定»
