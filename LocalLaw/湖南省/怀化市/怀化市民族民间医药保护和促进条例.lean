import Std

/- 《怀化市民族民间医药保护和促进条例》
怀化市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市民族民间医药保护和促进条例»

/- 原文
第四条　市、县（市、区）人民政府应当将民族民间医药事业和产业发展纳入国民经济和社会发展规划，制定保护发展规划，将保护、传承、发展所需工作经费纳入本级财政预算，加强政策支持，加大资金投入。
市、县（市、区）人民政府中医药主管部门负责本行政区域的民族民间医药管理、保护和促进工作。
市、县（市、区）人民政府其他有关主管部门在各自职责范围内负责与民族民间医药管理、保护和促进有关的工作。
-/

/- 第一款的规划和财政保障。市、县级政府应纳入发展规划，制定保护发展规划，将所需工作经费纳入本级财政预算，并加强政策支持和资金投入。 -/
def protectionPlanningDone (inDevelopmentPlan protectionPlan localBudget
    strongerPolicySupport increasedFunding : Bool) : Bool :=
  inDevelopmentPlan && protectionPlan && localBudget && strongerPolicySupport && increasedFunding

theorem protectionPlanningIncludesLocalBudget (a b d e : Bool) :
    protectionPlanningDone a b false d e = false := by
  cases a <;> cases b <;> rfl

example : protectionPlanningDone true true true true true = true := rfl
example : protectionPlanningDone true false true true true = false := rfl

/- 原文
第八条　市、县（市、区）人民政府中医药主管部门应当对民族民间医药文化遗产开展调查、收集、整理工作。文化主管部门应当建立民族民间医药非物质文化遗产保护和传承机制，指导、帮助民族民间医药代表性项目列入非物质文化遗产代表性项目名录，分期分批确定代表性传承项目和传承人，采取认定、记录、建档等措施予以保护和传承。
-/

/- 主管部门的文化遗产行政分工。中医药主管部门承担调查、收集、整理，文化主管部门建立保护和传承机制并指导、帮助代表性项目列入名录。 -/
def heritageActionsDone (investigated collected organized protectionMechanism
    listingAssistance : Bool) : Bool :=
  investigated && collected && organized && protectionMechanism && listingAssistance

theorem heritageActionsRequireInvestigation (b c d e : Bool) :
    heritageActionsDone false b c d e = false := rfl

example : heritageActionsDone true true true true true = true := rfl
example : heritageActionsDone true true true true false = false := rfl

end LocalLaw.«湖南省».«怀化市».«怀化市民族民间医药保护和促进条例»
