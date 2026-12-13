import Std

/- 《石家庄市教育设施规划建设管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2024-11-30，施行日 2024-12-31
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市教育设施规划建设管理条例»

/- 原文
第十四条　城市新建中小学、幼儿园设置规模和占地面积，应当符合下列规定：
（一）每十万人设置不少于一所普通高级中学，生均占地面积不低于三十一平方米，总用地面积不少于一百亩。
（二）每千人按照三十名初中生计算建设相应规模初级中学。每二万四千人至六万四千人设置不少于一所十八班至四十八班初级中学，生均占地面积不低于三十一平方米。
（三）每千人按照六十名小学生计算建设相应规模小学。每一万二千人至二万四千人设置不少于一所十八班至三十六班小学，生均占地面积不低于二十六平方米。
（四）每千人按照三十名学龄前儿童计算建设相应规模幼儿园。每六千人至一万二千人设置不少于一所六班至十二班幼儿园，生均占地面积不低于二十三平方米。
寄宿制学校应当根据需要适当增加占地面积。九年一贯制学校规划占地面积不小于相应小学和初级中学分别占地面积之和。因用地形状不规则而无法满足总平面布局要求的学校，应当适当增加占地面积。
-/

/- 城市新建普通高级中学的划定服务单元。每十万人至少设置一所普通高中，生均用地面积至少三十一平方米，总用地面积至少一百亩 -/
def article14HighSchoolCompliant (schools perStudentSquareMeters totalMu : Nat) : Prop :=
  1 ≤ schools ∧ 31 ≤ perStudentSquareMeters ∧ 100 ≤ totalMu

theorem highSchoolMinimumInPopulationUnit (schools perStudentSquareMeters totalMu : Nat)
    (perStudent : 31 ≤ perStudentSquareMeters) (total : 100 ≤ totalMu) :
    article14HighSchoolCompliant schools perStudentSquareMeters totalMu ↔ 1 ≤ schools := by
  constructor
  · intro compliant
    exact compliant.1
  · intro minimum
    exact ⟨minimum, perStudent, total⟩

example : article14HighSchoolCompliant 1 31 100 := by
  unfold article14HighSchoolCompliant
  decide

example : ¬ article14HighSchoolCompliant 1 31 99 := by
  unfold article14HighSchoolCompliant
  decide

/- 原文
第二十条　对有权属争议的教育用地，在争议解决前，任何单位和个人不得改变土地利用现状。
-/

/- 教育用地现状保护。教育用地权属争议未解决时禁止改变土地利用现状 -/
def article20ProhibitsChange (educationalLand ownershipDispute resolved : Bool) : Bool :=
  educationalLand && ownershipDispute && !resolved

theorem pendingOwnershipDisputeBarsLandUseChange (resolved : Bool) :
    article20ProhibitsChange true true resolved = !resolved := by
  rfl

example : article20ProhibitsChange true true false = true := by decide
example : article20ProhibitsChange true true true = false := by decide
example : article20ProhibitsChange false true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市教育设施规划建设管理条例»


/- 《石家庄市教育设施规划建设管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2024-11-30，施行日 2024-12-31
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市教育设施规划建设管理条例».Extra36

/- 原文
第三十六条　井陉矿区的教育设施规划管理适用本条例对县域教育设施规划的规定。
-/

/- 教育设施县域规则的适用。井陉矿区教育设施规划管理适用县域教育设施规划规定 -/
def jingxingEducationPlanningReference (jingxingMiningDistrict educationFacilityPlanningAdministration : Bool) : Bool :=
  jingxingMiningDistrict && educationFacilityPlanningAdministration

theorem jingxingEducationPlanningReferenceBoundary :
    jingxingEducationPlanningReference true true = true ∧ jingxingEducationPlanningReference true false = false := by decide

example : jingxingEducationPlanningReference true true = true := by decide
example : jingxingEducationPlanningReference true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市教育设施规划建设管理条例».Extra36
