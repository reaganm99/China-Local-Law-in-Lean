import Std

/- 《宁夏回族自治区气象灾害防御条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2020-11-25
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区气象灾害防御条例»

/- 原文
第五条　县级以上人民政府应当加强对气象灾害防御工作的领导，建立健全气象灾害防御工作的协调机制，将气象灾害防御工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并根据经济社会发展和气象灾害防御工作的需要相应加大投入。
-/

/- 第五条的规划、预算与投入要求。县级以上人民政府须将工作纳入本级规划，经费列入本级预算，并按需要相应加大投入。 -/
def fundingRequirementsMet (inDevelopmentPlan inBudget needsIncrease increased : Bool) : Bool :=
  inDevelopmentPlan && inBudget && (!needsIncrease || increased)

theorem additionalFundingNecessary (increased : Bool) :
    fundingRequirementsMet true true true increased = increased := by
  cases increased <;> decide

example : fundingRequirementsMet true true false false = true := by decide
example : fundingRequirementsMet true true true false = false := by decide

/- 原文
第三十六条　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼；逾期不申请复议，也不提起诉讼，又不履行处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
-/

/- 第三十六条的法院强制执行申请。复议与起诉期限届满而二者均未提出，当事人又未履行处罚决定时，由作出处罚决定的机关申请法院强制执行。 -/
def enforcementApplicationRequired (periodsExpired reconsideration lawsuit performed : Bool) : Bool :=
  periodsExpired && !reconsideration && !lawsuit && !performed

theorem lawsuitPrecludesApplication (expired reconsideration performed : Bool) :
    enforcementApplicationRequired expired reconsideration true performed = false := by
  cases expired <;> cases reconsideration <;> cases performed <;> decide

example : enforcementApplicationRequired true false false false = true := by decide
example : enforcementApplicationRequired true true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区气象灾害防御条例»
