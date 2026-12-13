import Std

/- 《玉树藏族自治州促进藏医药发展条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州促进藏医药发展条例»

/- 原文
第三十八条　州、县（市）人民政府应当将藏医药文化传承、保护、发展纳入文化产业发展规划，作为藏族文化（玉树）生态保护实验区建设内容，支持建设具有本地藏医药特色的博物馆、展示馆、体验馆和藏医药文化宣传教育基地，开展藏医药文化传播活动，推动藏医药文化产业发展。
鼓励创作富有藏医药文化特色的创意产品、文化精品和科普作品。鼓励和支持藏医药机构开展藏医药文化建设，弘扬藏医药文化核心价值和理念。
-/

/- 文化传承保护发展规划。核对文化产业发展规划及文化生态保护实验区建设内容 -/
def culturalPlanningCovered (inIndustryPlan inPilotArea : Bool) : Bool :=
  inIndustryPlan && inPilotArea

theorem culture_requires_both_planning_measures (industry pilot : Bool) :
    culturalPlanningCovered industry pilot = true ↔
      industry = true ∧ pilot = true := by
  cases industry <;> cases pilot <;> decide

example : culturalPlanningCovered true true = true := by decide
example : culturalPlanningCovered false true = false := by decide

/- 原文
第四十三条　州、县（市）人民政府应当在卫生健康投入中统筹安排藏医药事业发展经费，加大扶持力度，设立藏医药发展专项资金，并纳入本级财政预算。
-/

/- 发展经费与专项资金预算。核对统筹安排发展经费、设立专项资金及纳入本级预算 -/
def developmentFundingCovered
    (coordinated supportIncreased specialFund sameLevelBudget : Bool) : Bool :=
  coordinated && supportIncreased && specialFund && sameLevelBudget

theorem special_fund_requires_same_level_budget (c i s : Bool) :
    developmentFundingCovered c i s false = false := by
  simp [developmentFundingCovered]

example : developmentFundingCovered true true true true = true := by decide
example : developmentFundingCovered true true false true = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州促进藏医药发展条例»


/- 《玉树藏族自治州促进藏医药发展条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州促进藏医药发展条例».Extra3

/- 原文
第三条　发展藏医药事业应当遵循藏医药发展规律，坚持继承、保护、发展和创新相结合，实行藏医西医并重的方针，保持和发挥藏医药在治未病、疾病治疗、传染病防治、疾病康复等方面的特色和优势，运用现代科学技术，促进藏医药理论和实践的发展。
-/

/- 藏医药发展原则。坚持继承保护发展创新相结合，实行藏医西医并重 -/
def tibetanMedicineBalancedDevelopment (inheritanceAndProtection developmentAndInnovation equalEmphasisOnTibetanAndWesternMedicine : Bool) : Bool :=
  inheritanceAndProtection && developmentAndInnovation && equalEmphasisOnTibetanAndWesternMedicine

theorem tibetanMedicineBalancedDevelopmentBoundary :
    tibetanMedicineBalancedDevelopment true true true = true ∧ tibetanMedicineBalancedDevelopment true true false = false := by decide

example : tibetanMedicineBalancedDevelopment true true true = true := by decide
example : tibetanMedicineBalancedDevelopment true true false = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州促进藏医药发展条例».Extra3
