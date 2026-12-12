import Std

/- 《南京市教育督导条例》
南京市人民代表大会常务委员会 · 索引公布日 2019-06-11，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
-/

namespace LocalLaw.«江苏省».«南京市».«南京市教育督导条例»

/- 原文
第十九条　实施教育督导可以采取全面、系统的综合督导，单项或者局部的专项督导，以及对教育督导责任区内学校实施的经常性督导等形式。
教育督导机构实施综合督导或者专项督导，可以根据工作需要联合有关行政主管部门共同开展，也可以邀请相关专业人员参加。
-/

/- 第二款联合有关行政主管部门开展教育督导。教育督导机构实施综合或专项督导时，可以根据工作需要联合有关行政主管部门开展。 -/
inductive SupervisionForm where
  | comprehensive
  | special
  | routine

def jointSupervisionUnderArticle19 (form : SupervisionForm) (workNeed : Bool) : Bool :=
  match form with
  | .comprehensive | .special => workNeed
  | .routine => false

theorem comprehensiveAndSpecialSupervisionMayBeJoint :
    jointSupervisionUnderArticle19 .comprehensive true = true ∧
      jointSupervisionUnderArticle19 .special true = true := by decide

example : jointSupervisionUnderArticle19 .special true = true := by decide
example : jointSupervisionUnderArticle19 .comprehensive false = false := by decide
example : jointSupervisionUnderArticle19 .routine true = false := by decide

/- 原文
第二十四条　督学进行教育督导时应当出示督学证。
实施教育督导，应当听取学生及其家长、教师、社会公众、相关单位、社会组织等方面代表的意见。
-/

/- 实施教育督导时的出示证件和听取意见要求。督学进行督导时应出示督学证。实施督导还应听取学生及其家长、教师、社会公众、相关单位和社会组织等方面代表的意见。 -/
def satisfiesListedSupervisionSteps
    (credential students parents teachers publicRepresentatives units organizations : Bool) : Bool :=
  credential && students && parents && teachers && publicRepresentatives && units && organizations

theorem consultationDoesNotReplaceCredentials (credential : Bool) :
    satisfiesListedSupervisionSteps credential true true true true true true = credential := by
  cases credential <;> decide

example : satisfiesListedSupervisionSteps true true true true true true true = true := by decide
example : satisfiesListedSupervisionSteps false true true true true true true = false := by decide
example : satisfiesListedSupervisionSteps true true true true true true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市教育督导条例»
