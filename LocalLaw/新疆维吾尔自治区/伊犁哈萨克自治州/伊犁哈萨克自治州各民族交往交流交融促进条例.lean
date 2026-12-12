import Std

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2023-12-13，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州各民族交往交流交融促进条例»

/- 原文
第七条　县级以上人民政府文化和旅游、民族宗教事务、发展和改革等部门应当加强对旅游产业发展的规划、服务和监管，指导旅游企业、旅游景区（点）、旅游民宿挖掘自治州人文资源和文化底蕴，开发彰显铸牢中华民族共同体意识的旅游精品线路、旅游演艺项目、旅游特色产品。
鼓励各类景区（点）对县级以上民族团结进步模范个人出台门票减免优惠政策。
-/

/- 景区门票减免优惠政策的鼓励对象。该款鼓励景区对县级以上民族团结进步模范个人出台门票减免优惠政策。授予层级用是否达到县级表示。 -/
def article7TicketPolicyTarget (individual unityProgressModel countyLevelOrAbove : Prop) : Prop :=
  individual ∧ unityProgressModel ∧ countyLevelOrAbove

theorem article7_belowCountyLevel
    {individual awarded countyLevelOrAbove : Prop}
    (belowCounty : ¬ countyLevelOrAbove) :
    ¬ article7TicketPolicyTarget individual awarded countyLevelOrAbove :=
  fun h => belowCounty h.2.2

example : article7TicketPolicyTarget True True True := by
  unfold article7TicketPolicyTarget
  decide

example : ¬ article7TicketPolicyTarget True True False := by
  unfold article7TicketPolicyTarget
  decide

/- 原文
第十一条　各级人民政府应当将铸牢中华民族共同体意识教育纳入国民教育、干部教育和社会教育体系，广泛组织开展宣传教育和实践活动。
-/

/- 各级人民政府的共同体意识教育工作。各级人民政府须将相关教育纳入国民教育、干部教育和社会教育体系，并广泛组织宣传教育和实践活动。 -/
def article11EducationRequirements
    (nationalEducation cadreEducation socialEducation publicity practicalActivities : Prop) : Prop :=
  nationalEducation ∧ cadreEducation ∧ socialEducation ∧ publicity ∧ practicalActivities

theorem article11_missingSocialEducation
    {national cadre social publicity practice : Prop}
    (missing : ¬ social) :
    ¬ article11EducationRequirements national cadre social publicity practice :=
  fun h => missing h.2.2.1

example : article11EducationRequirements True True True True True := by
  unfold article11EducationRequirements
  decide

example : ¬ article11EducationRequirements True True False True True := by
  unfold article11EducationRequirements
  decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州各民族交往交流交融促进条例»
