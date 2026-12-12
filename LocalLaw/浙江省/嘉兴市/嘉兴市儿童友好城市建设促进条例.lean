import Std

/- 《嘉兴市儿童友好城市建设促进条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2026-06-04，施行日 2026-06-15
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市儿童友好城市建设促进条例»

/- 原文
第九条　市、县（市、区）人民政府以及镇人民政府、街道办事处应当将儿童友好理念融入年度民生实事候选项目的征集、确定工作，建立儿童实事项目常态化征集机制和儿童实事项目储备库。
-/

/- 所列机关的年度民生实事工作。征集和确定两个环节都要融入儿童友好理念，并建立常态征集机制和项目储备库 -/
def meetsChildFriendlyProjectDuties
    (friendlySolicitation friendlySelection regularSolicitation projectReserve : Bool) : Bool :=
  friendlySolicitation && friendlySelection && regularSolicitation && projectReserve

theorem projectWorkRequiresReserve (solicitation selection regular : Bool) :
    meetsChildFriendlyProjectDuties solicitation selection regular false = false := by
  simp [meetsChildFriendlyProjectDuties]

example : meetsChildFriendlyProjectDuties true true true true = true := by decide

example : meetsChildFriendlyProjectDuties true false true true = false := by decide

/- 原文
第二十一条　实行儿童友好空间管理人制度。
儿童友好空间管理人按照下列规定确定：
（一）政府投资建设的设施、场所，政府及其有关部门确定的单位为管理人；
（二）社会力量投资建设的设施、场所，产权人或者由其确定的单位为管理人；
（三）社会捐赠建设的设施、场所，受捐赠单位为管理人；
（四）居民住宅区配套建设的设施、场所，业主为管理人，委托物业服务人的，物业服务人为管理人；
（五）村集体出资建设的设施、场所，村民委员会为管理人。
按照前款规定不能确定管理人的，由县（市、区）人民政府负责妇女儿童工作的机构会同所在地的镇人民政府、街道办事处确定。
-/

/- 第二款第四项的居民住宅区配套设施、场所。由业主管理，委托物业服务人时由该物业服务人管理 -/
inductive ResidentialSpaceManager where
  | owner
  | propertyService (provider : Nat)
  deriving DecidableEq

def residentialSpaceManager (appointedProvider : Option Nat) : ResidentialSpaceManager :=
  match appointedProvider with
  | none => .owner
  | some provider => .propertyService provider

theorem residentialManagerFollowsAppointment (provider : Nat) :
    residentialSpaceManager (some provider) = .propertyService provider ∧
    residentialSpaceManager none = .owner := by
  exact ⟨rfl, rfl⟩

example : residentialSpaceManager (some 1) = .propertyService 1 := by decide

example : residentialSpaceManager (some 1) ≠ .owner := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市儿童友好城市建设促进条例»
