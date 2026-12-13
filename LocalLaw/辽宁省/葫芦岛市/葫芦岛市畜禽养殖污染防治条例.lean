import Std

/- 《葫芦岛市畜禽养殖污染防治条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2026-08-19，施行日 2026-08-19
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市畜禽养殖污染防治条例»

/- 原文
第十五条　新建、改建和扩建畜禽养殖场，应当符合畜牧业发展规划、畜禽养殖污染防治规划，满足动物防疫条件，依法进行生态环境影响评价。
畜禽养殖场应当根据养殖规模和污染防治需要，按照法律、法规等有关要求建设相应的雨污分流、粪污贮存、废弃物综合利用和无害化处理配套设施。
-/

/- 第一款的规划与环评义务。仅检验新建、改建或扩建项目的两项规划符合性及依法环评。是否属于上述项目和三项行政事实由外部提供，其他要求未在此判断。 -/
def planningAndReview (inScope developmentPlan pollutionPlan assessed : Bool) : Bool :=
  !inScope || (developmentPlan && pollutionPlan && assessed)

theorem impactReviewRequired (a b : Bool) :
    planningAndReview true a b false = false := by
  cases a <;> cases b <;> rfl

example : planningAndReview true true true true = true := rfl
example : planningAndReview true false true true = false := rfl
example : planningAndReview true true true false = false := rfl

/- 原文
第二十六条　从事畜禽养殖，应当依照《中华人民共和国动物防疫法》的规定，做好畜禽疫病防治工作。
染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照法律、法规和国家、省有关动物防疫的规定进行无害化处理，不得随意处置。
对染疫畜禽、病死或者死因不明的畜禽尸体进行无害化处理，市、县（市）区人民政府按照国家有关规定对处理费用给予适当补偿。
-/

/- 第三款的补偿主体与费用范围。由外部认定是否属于第三款列举的补偿对象以及是否为该款处理费用。在这两个条件下，市、县（市）区人民政府属于本款所列补偿主体。具体金额与国家规定另核。 -/
inductive PayerLevel where
  | municipal
  | countyOrDistrict
  | other

def listedPayer : PayerLevel → Bool
  | .municipal | .countyOrDistrict => true
  | .other => false

def compensationScope (level : PayerLevel) (eligibleObject specifiedExpense : Bool) : Bool :=
  specifiedExpense && eligibleObject && listedPayer level

theorem expenseCategoryRequired (l : PayerLevel) (b : Bool) :
    compensationScope l b false = false := rfl

example : compensationScope .municipal true true = true := rfl
example : compensationScope .countyOrDistrict true true = true := rfl
example : compensationScope .other true true = false := rfl
example : compensationScope .municipal false true = false := rfl

/- 原文
第三十六条　本条例所称的畜禽养殖场是指达到农业农村部确定的畜禽养殖场规模标准的养殖场。
养殖专业户，是指常年生猪存栏量一百头以上不满五百头的从事畜禽养殖活动的单位和个人。
散养户，是指常年生猪存栏量十头以上不满一百头的从事畜禽养殖活动的单位和个人。
其他畜禽养殖量以折算成猪的当量确定养殖规模。
-/

/- 第二款至第四款的两类主体区间。以已确定的常年存栏量或折算后的猪当量为前提，输入为从事该活动的单位或个人的整头数。十至不满一百为散养户，一百至不满五百为养殖专业户。区间外不据此推断养殖场资格。 -/
def smallHousehold (n : Nat) : Prop := 10 ≤ n ∧ n < 100
def specializedHousehold (n : Nat) : Prop := 100 ≤ n ∧ n < 500

theorem disjointCategories (n : Nat) :
    ¬ (smallHousehold n ∧ specializedHousehold n) := by
  unfold smallHousehold specializedHousehold
  omega

example : smallHousehold 10 := by unfold smallHousehold; decide
example : ¬ smallHousehold 100 := by unfold smallHousehold; decide
example : specializedHousehold 100 := by unfold specializedHousehold; decide
example : ¬ specializedHousehold 500 := by unfold specializedHousehold; decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市畜禽养殖污染防治条例»
