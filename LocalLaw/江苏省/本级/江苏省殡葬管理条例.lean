import Std

/- 《江苏省殡葬管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省殡葬管理条例»

/- 原文
第三十条　公墓、骨灰堂的运营管理单位提供墓（格）位应当凭死亡证明或者遗体火化证明，但按照国家和省有关规定向特殊人群提供墓（格）位并确保自用的除外。
设区的市、县（市、区）人民政府以及乡镇人民政府、街道办事处建设的公益性公墓和骨灰堂，应当按照民政部门批准建设时确定的服务区域提供服务，不得向户籍不在服务区域内的人员提供墓（格）位，但配偶的户籍、本人或者配偶的原籍在服务区域内的除外。
-/

/- 公益性公墓、骨灰堂服务区域。本人或配偶的户籍、原籍在服务区域内，即可满足区域条件。 -/
def meetsServiceArea
    (residence spouseResidence origin spouseOrigin : Bool) : Bool :=
  residence || spouseResidence || origin || spouseOrigin

theorem eligibleBySpouseResidence (origin spouseOrigin : Bool) :
    meetsServiceArea false true origin spouseOrigin = true := by
  rfl

example : meetsServiceArea false false false true = true := by decide
example : meetsServiceArea false false false false = false := by decide

/- 原文
第三十三条　经营性公墓和骨灰堂的运营管理单位应当提取墓葬费的百分之五建立维护基金，实行专账管理，在当地民政部门的监督下专门用于墓（格）位的维护和管理。
-/

/- 经营性公墓和骨灰堂维护基金。提取额按墓葬费的百分之五计算，采用交叉相乘表达比例。 -/
def meetsMaintenanceShare (burialFee contribution : Nat) : Prop :=
  100 * contribution = 5 * burialFee

theorem maintenanceSharePerTwenty (n : Nat) :
    meetsMaintenanceShare (20 * n) n := by
  unfold meetsMaintenanceShare
  rw [← Nat.mul_assoc]

example : meetsMaintenanceShare 200 10 := by
  unfold meetsMaintenanceShare
  decide
example : ¬ meetsMaintenanceShare 200 9 := by
  unfold meetsMaintenanceShare
  decide

end LocalLaw.«江苏省».«本级».«江苏省殡葬管理条例»
