import Std

/- 《河北省终身教育促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
-/

namespace LocalLaw.«河北省».«本级».«河北省终身教育促进条例»

/- 原文
第二十六条　终身教育经费应当用于终身教育公共服务，任何单位和个人不得侵占、截留或者挪用。
-/

/- 终身教育经费的用途及禁止行为。经费用于终身教育公共服务，任何单位和个人不得侵占、截留或挪用。 -/
def educationFundingComplies (publicService occupation withholding diversion : Bool) : Bool :=
  publicService && !occupation && !withholding && !diversion

theorem withholdingViolatesFundingRule (publicService occupation diversion : Bool) :
    educationFundingComplies publicService occupation true diversion = false := by
  cases publicService <;> cases occupation <;> cases diversion <;> decide

example : educationFundingComplies true false false false = true := by decide
example : educationFundingComplies false false false false = false := by decide
example : educationFundingComplies true false false true = false := by decide

/- 原文
第三十八条　违反本条例第二十四条第二款、第二十六条规定的，由县级以上人民政府有关行政主管部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 违法责令改正与直接责任人员处分。违反第二十四条第二款或第二十六条时责令改正，情节严重时依法处分直接负责的主管人员和其他直接责任人员。 -/
inductive ResponsibleRole where
  | supervisingOfficial
  | otherDirectlyResponsible
  | unrelated

def educationCorrectionRequired (violatesArticle24Paragraph2 violatesArticle26 : Bool) : Bool :=
  violatesArticle24Paragraph2 || violatesArticle26

def educationDisciplineApplies (violatesArticle24Paragraph2 violatesArticle26 serious : Bool)
    (role : ResponsibleRole) : Bool :=
  educationCorrectionRequired violatesArticle24Paragraph2 violatesArticle26 && serious &&
    (match role with
     | .supervisingOfficial | .otherDirectlyResponsible => true
     | .unrelated => false)

theorem seriousViolationDiscipline (v24 v26 : Bool)
    (h : educationCorrectionRequired v24 v26 = true) :
    educationDisciplineApplies v24 v26 true .supervisingOfficial = true ∧
    educationDisciplineApplies v24 v26 true .otherDirectlyResponsible = true := by
  simp [educationDisciplineApplies, h]

example : educationDisciplineApplies false true true .otherDirectlyResponsible = true := by decide
example : educationDisciplineApplies true false false .supervisingOfficial = false := by decide
example : educationDisciplineApplies true false true .unrelated = false := by decide

end LocalLaw.«河北省».«本级».«河北省终身教育促进条例»
