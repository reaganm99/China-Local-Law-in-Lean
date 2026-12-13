import Std

/- 《廊坊市教育设施规划建设管理条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2025-04-16，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市教育设施规划建设管理条例»

/- 原文
第九条　城市新建中小学、幼儿园设置规模和占地面积，应当符合下列规定：
（一）每十万人设置不少于一所普通高级中学，生均占地面积不低于三十一平方米，总用地面积不少于一百亩。
（二）每千人按照三十名初中生计算建设相应规模初级中学。每二万四千人至六万四千人设置不少于一所十八班至四十八班初级中学，生均占地面积不低于三十一平方米。
（三）每千人按照六十名小学生计算建设相应规模小学。每一万二千人至二万四千人设置不少于一所十八班至三十六班小学，生均占地面积不低于二十六平方米。
（四）每千人按照三十名学龄前儿童计算建设相应规模幼儿园。每六千人至一万二千人设置不少于一所六班至十二班幼儿园，生均占地面积不低于二十三平方米。
寄宿制学校应当根据需要适当增加占地面积。九年一贯制学校规划占地面积不小于相应小学和初级中学分别占地面积之和。因用地形状不规则而无法满足总平面布局要求的学校，应当适当增加占地面积。
-/

/- 第一项普通高中设置标准。在每十万人核算单元内，普通高中至少一所，生均至少三十一平方米且总用地至少一百亩 -/
def seniorHighBaseline (schools squareMetersPerStudent totalMu : Nat) : Prop :=
  1 ≤ schools ∧ 31 ≤ squareMetersPerStudent ∧ 100 ≤ totalMu

theorem seniorHigh_areaPerStudent {schools area total : Nat}
    (h : seniorHighBaseline schools area total) : 31 ≤ area :=
  h.2.1

example : seniorHighBaseline 1 31 100 := by
  unfold seniorHighBaseline
  decide

example : ¬ seniorHighBaseline 1 31 99 := by
  unfold seniorHighBaseline
  decide

/- 原文
第十六条　配套建设教育设施应当与建设项目同时办理规划、土地、建设等审批手续，与建设项目首期项目同步审批、同步规划建设、同步验收、同步交付。
-/

/- 配套教育设施审批及首期同步要求。规划、土地、建设审批手续与建设项目同时办理，配套设施与首期项目同步审批、规划建设、验收和交付 -/
def synchronizedFacilities
    (planningProcedure landProcedure constructionProcedure firstPhaseApproval
      planningAndConstruction acceptance delivery : Bool) : Prop :=
  planningProcedure = true ∧ landProcedure = true ∧ constructionProcedure = true ∧
    firstPhaseApproval = true ∧ planningAndConstruction = true ∧
    acceptance = true ∧ delivery = true

theorem synchronizedFacilities_acceptanceAndDelivery
    {planning land construction approval development acceptance delivery : Bool}
    (h : synchronizedFacilities planning land construction approval development acceptance delivery) :
    acceptance = true ∧ delivery = true :=
  h.2.2.2.2.2

example : synchronizedFacilities true true true true true true true := by
  unfold synchronizedFacilities
  decide

example : ¬ synchronizedFacilities true true true true true true false := by
  unfold synchronizedFacilities
  decide

end LocalLaw.«河北省».«廊坊市».«廊坊市教育设施规划建设管理条例»
