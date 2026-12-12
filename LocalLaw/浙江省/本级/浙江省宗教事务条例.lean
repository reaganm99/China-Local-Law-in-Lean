import Std

/- 《浙江省宗教事务条例》
浙江省人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省宗教事务条例»

/- 原文
第九条　宗教院校应当按照审批核定的招生对象、范围、学制和规模进行招生。
宗教院校应当在招生前制定招生简章，经省宗教团体同意后，报省宗教事务部门备案。
宗教院校招生，应当由信仰宗教的公民自愿报名，经户籍所在地或者宗教教职资格认定备案地宗教团体推荐，通过考试，并征求省宗教事务部门意见后，择优录取。
-/

/- 第三款的个人录取条件。本人自愿报名、依法推荐、通过考试并征求省宗教事务部门意见后择优录取 -/
def admission (religiousCitizen volunteered domicileRecommendation qualificationRecommendation passed consulted selectedOnMerit : Bool) : Bool :=
  religiousCitizen && volunteered &&
  (domicileRecommendation || qualificationRecommendation) &&
  passed && consulted && selectedOnMerit

theorem recommendationFromEitherPlace (domicile qualification : Bool) :
    admission true true domicile qualification true true true = (domicile || qualification) := by
  simp [admission]

example : admission true true false true true true true = true := rfl
example : admission true true true false true false true = false := rfl

/- 原文
第二十七条　宗教活动场所和宗教建筑中属于文物保护单位、历史建筑的，应当按照有关规定划定其保护范围，并可以根据保护的实际需要在文物保护单位、历史建筑的周围划出一定的建设控制地带。在保护范围和建设控制地带的建设活动，应当遵守有关规定。
前款所列的宗教活动场所改作他用的，应当征求省宗教事务部门的意见，并经相关管理部门批准或者备案。
-/

/- 第二款的特定宗教活动场所改作他用。属于文物保护单位或历史建筑的宗教活动场所改作他用，须征求省宗教事务部门意见并经相关管理部门批准或备案 -/
def changeOfUseProcedure (provincialConsultation managementApproval managementFiling : Bool) : Bool :=
  provincialConsultation && (managementApproval || managementFiling)

theorem consultationAndDepartmentProcedure (approved filed : Bool) :
    changeOfUseProcedure true approved filed = (approved || filed) ∧
    changeOfUseProcedure false approved filed = false := by
  simp [changeOfUseProcedure]

example : changeOfUseProcedure true false true = true := rfl
example : changeOfUseProcedure false true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省宗教事务条例»
