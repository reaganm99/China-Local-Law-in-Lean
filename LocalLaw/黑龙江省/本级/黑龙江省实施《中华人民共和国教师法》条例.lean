import Std

/- 《黑龙江省实施《中华人民共和国教师法》条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612840fc840080
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国教师法》条例»

/- 原文
第五条　高等学校、中等专业学校、技工学校及依法设立的民办学校对本校的教师进行自主管理。有条件的中小学校经县级以上人民政府教育行政部门批准，对教师的聘任、考核、奖惩、培训等进行自主管理;不具备条件的中小学校教师的管理工作由县级人民政府教育行政部门负责。成人学校及其他教育机构参照前款规定办理。\
-/

/- 具备条件的中小学。经县级以上教育行政部门批准，可自主管理聘任、考核、奖惩和培训。 -/
def mayManageTeachers (eligible approvedByEducationAuthority : Bool) : Bool :=
  eligible && approvedByEducationAuthority

theorem selfManagementRequiresApproval (eligible approved : Bool)
    (h : mayManageTeachers eligible approved = true) : approved = true := by
  cases approved <;> simp [mayManageTeachers] at *

example : mayManageTeachers true true = true := by decide
example : mayManageTeachers true false = false := by decide

/- 原文
第十九条　教师培养与培训所需经费，按教师工资总额百分之二的比例安排，各级人民政府应予以保证。\
每年应从城乡教育费附加中提取百分之十以上用于教师培训。社会力量举办的学校，教师培训所需经费由办学者负责。任何部门和学校不得侵占、挪用教师培训经费。\
-/

/- 教师培训经费。工资总额按百分之二安排培养培训经费，每年教育费附加至少提取百分之十用于培训。 -/
def fundingMeetsRatios (wages allocation surcharge training : Nat) : Prop :=
  allocation * 100 = wages * 2 ∧ surcharge * 10 ≤ training * 100

theorem teacherFundingAtThresholds (wageUnit surchargeUnit : Nat) :
    fundingMeetsRatios (wageUnit * 100) (wageUnit * 2)
      (surchargeUnit * 100) (surchargeUnit * 10) := by
  unfold fundingMeetsRatios
  constructor <;> simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

example : fundingMeetsRatios 1000 20 200 20 := by
  unfold fundingMeetsRatios
  decide

example : ¬ fundingMeetsRatios 1000 20 200 19 := by
  unfold fundingMeetsRatios
  decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国教师法》条例»
