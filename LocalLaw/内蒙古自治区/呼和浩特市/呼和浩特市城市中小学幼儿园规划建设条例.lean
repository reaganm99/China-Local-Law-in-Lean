import Std

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2021-11-26
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市中小学幼儿园规划建设条例»

/- 原文
第六条　市规划行政主管部门会同教育、国土和发展改革等行政主管部门，编制本市城市中小学、幼儿园布局规划，经市人民政府批准后公布实施。各区人民政府应当依据本市城市中小学、幼儿园布局规划，编制本区中小学、幼儿园布局方案，确定中小学、幼儿园建设用地位置和界线。
城市中小学、幼儿园布局规划因城市发展和人口变化确需调整、变更的，应当由区人民政府提出，经市教育、规划行政主管部门同意，报市人民政府批准。
-/

/- 第二款布局规划调整。城市发展和人口变化导致确需调整时，区政府提出，市教育和规划主管部门同意，市政府批准。 -/
def layoutAdjustmentProcedure (required districtProposal educationConsent planningConsent cityApproval : Bool) : Bool :=
  required && districtProposal && educationConsent && planningConsent && cityApproval

theorem layoutAdjustmentRequiresCityApproval (required district education planning : Bool) :
    layoutAdjustmentProcedure required district education planning false = false := by
  simp [layoutAdjustmentProcedure]

example : layoutAdjustmentProcedure true true true true true = true := by decide
example : layoutAdjustmentProcedure true true false true true = false := by decide

/- 原文
第九条　中小学、幼儿园的生均用地标准，应当符合下列规定：
（一）新区开发建设的中小学、幼儿园，中学生均用地不低于20平方米，小学生均用地不低于15平方米，幼儿园生均用地不低于13平方米；
（二）旧城区改造建设的中小学、幼儿园，中学生均用地不低于15平方米，小学生均用地不低于12平方米，幼儿园生均用地不低于10平方米；
（三）职业中学和寄宿制学校应当根据需要适当提高生均用地标准。
-/

/- 第一至三项生均用地。以整数面积和学生人数交叉相乘检验基础标准，职业中学和寄宿制学校所需的额外面积按外部评估录入。 -/
inductive SchoolLevel where
  | middle | primary | kindergarten

def minimumAreaPerStudent (newDistrict : Bool) (level : SchoolLevel) : Nat :=
  match newDistrict, level with
  | true, .middle => 20
  | true, .primary => 15
  | true, .kindergarten => 13
  | false, .middle => 15
  | false, .primary => 12
  | false, .kindergarten => 10

def landAreaMeetsStandard (newDistrict : Bool) (level : SchoolLevel)
    (students area extraPerStudent : Nat) : Prop :=
  0 < students ∧ students * (minimumAreaPerStudent newDistrict level + extraPerStudent) ≤ area

theorem oldDistrictPrimaryBase (students area : Nat) :
    landAreaMeetsStandard false .primary students area 0 ↔
      0 < students ∧ students * 12 ≤ area := by rfl

example : landAreaMeetsStandard false .primary 10 120 0 := by
  unfold landAreaMeetsStandard minimumAreaPerStudent
  decide
example : ¬ landAreaMeetsStandard true .middle 10 209 1 := by
  unfold landAreaMeetsStandard minimumAreaPerStudent
  decide

/- 原文
第十四条　城市新区开发时按规划配套建设的中小学、幼儿园，应当与开发建设项目同时规划、同时征地、同时设计、同时交付使用。
-/

/- 新区按规划配套建设。在城市新区开发按规划配建学校、幼儿园时，检验与开发项目的四项同步。 -/
def coordinatedSchoolConstruction (newDistrictPlannedSupport
    planning landAcquisition design delivery : Bool) : Bool :=
  !newDistrictPlannedSupport || (planning && landAcquisition && design && delivery)

theorem nonsynchronousDeliveryFails (planning landAcquisition design : Bool) :
    coordinatedSchoolConstruction true planning landAcquisition design false = false := by
  simp [coordinatedSchoolConstruction]

example : coordinatedSchoolConstruction true true true true true = true := by decide
example : coordinatedSchoolConstruction true true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市中小学幼儿园规划建设条例»
