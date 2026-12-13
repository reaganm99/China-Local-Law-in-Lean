import Std

/- 《沈阳市安全生产条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市安全生产条例»

/- 原文
第十四条　市和区、县（市）人民政府及其有关部门对在以下方面取得显著成绩和重要贡献的单位和个人，按照规定给予表彰奖励：
（一）改善安全生产条件；
（二）防止生产安全事故发生；
（三）如实并及时报告重大事故隐患或者举报安全生产违法行为；
（四）及时妥当处置突发事件、参加抢险救护；
（五）研究、推广和应用安全生产先进技术；
（六）加强安全生产监督管理；
（七）依法予以奖励的其他情形。
-/

/- 限政府及有关部门对单位或个人的表彰奖励条件。用穷举类型归纳七种依据。本模型以相应方面取得显著成绩和重要贡献及符合奖励规定为外部事实，不涉及所列活动的实施方法 -/
inductive Article14Ground
  | conditions | prevention | reporting | emergencyResponse | technology | supervision | otherLegal
  deriving DecidableEq

def Article14 (ground : Option Article14Ground)
    (significantAchievement importantContribution followsRules : Prop) : Prop :=
  ground.isSome = true ∧ significantAchievement ∧ importantContribution ∧ followsRules

theorem article14_requires_important_contribution {ground : Option Article14Ground}
    {significantAchievement importantContribution followsRules : Prop}
    (eligible : Article14 ground significantAchievement importantContribution followsRules) :
    importantContribution :=
  eligible.2.2.1

example : Article14 (some .supervision) True True True := by unfold Article14; decide
example : ¬ Article14 (some .supervision) True False True := by unfold Article14; decide

/- 原文
第三十二条　负有安全生产监督管理职责的部门在监督检查中，应当互相配合，实行联合检查；确需分别进行检查的，应当互通情况，发现存在的安全问题应当由其他有关部门进行处理的，应当及时移送其他有关部门并形成记录备查，接受移送的部门应当及时进行处理。
-/

/- 限负有监督管理职责的部门在检查中的协调和移送程序。通常互相配合并实行联合检查，确需分别检查时应互通情况；发现应由其他有关部门处理的问题时须及时移送、留存记录并由收件部门及时处理。检查需要、管辖和及时性由外部认定 -/
def Article32 (separateNeeded jointCooperation informationExchanged otherDepartmentHandles
    promptlyTransferred recordKept promptlyHandled : Prop) : Prop :=
  (¬ separateNeeded → jointCooperation) ∧
  (separateNeeded → informationExchanged) ∧
  (otherDepartmentHandles → promptlyTransferred ∧ recordKept ∧ promptlyHandled)

theorem article32_transfer_requires_record
    {separateNeeded jointCooperation informationExchanged otherDepartmentHandles
      promptlyTransferred recordKept promptlyHandled : Prop}
    (complies : Article32 separateNeeded jointCooperation informationExchanged
      otherDepartmentHandles promptlyTransferred recordKept promptlyHandled)
    (underOtherJurisdiction : otherDepartmentHandles) : recordKept :=
  (complies.2.2 underOtherJurisdiction).2.1

example : Article32 True False True True True True True := by unfold Article32; decide
example : ¬ Article32 True False True True True False True := by unfold Article32; decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市安全生产条例»
