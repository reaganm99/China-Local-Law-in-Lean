import Std

/- 《扬州市居家养老服务条例》
扬州市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市居家养老服务条例»

/- 原文
第二十五条　新建住宅区的社区养老服务用房等设施应当与住宅项目同步规划、同步建设、同步验收、同步交付使用。土地出让合同中约定产权属于乡镇人民政府、街道办事处的，竣工验收后移交给设施所在地的乡镇人民政府、街道办事处，并依法办理不动产权属登记。
-/

/- 新建住宅区社区养老设施的进度要求。社区养老服务用房等设施与住宅项目同步规划、建设、验收和交付使用 -/
def communityFacilitySynchronized (planning construction acceptance delivery : Bool) : Bool :=
  planning && construction && acceptance && delivery

theorem asynchronousDeliveryFails (planning construction acceptance : Bool) :
    communityFacilitySynchronized planning construction acceptance false = false := by
  simp [communityFacilitySynchronized]

example : communityFacilitySynchronized true true true true = true := by decide
example : communityFacilitySynchronized true true true false = false := by decide

/- 原文
第三十一条　社会福利彩票公益金的百分之六十以上应当用于支持发展养老服务。
-/

/- 社会福利彩票公益金用于养老服务的比例。用于支持发展养老服务的金额至少占社会福利彩票公益金的百分之六十，金额按同一最小单位计 -/
def elderlyServiceAllocationMeetsThreshold (allocated total : Nat) : Prop :=
  3 * total ≤ 5 * allocated

theorem threeFifthsMeetsAllocationThreshold (unit : Nat) :
    elderlyServiceAllocationMeetsThreshold (3 * unit) (5 * unit) := by
  unfold elderlyServiceAllocationMeetsThreshold
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : elderlyServiceAllocationMeetsThreshold 60 100 := by
  unfold elderlyServiceAllocationMeetsThreshold
  decide

example : ¬ elderlyServiceAllocationMeetsThreshold 59 100 := by
  unfold elderlyServiceAllocationMeetsThreshold
  decide

end LocalLaw.«江苏省».«扬州市».«扬州市居家养老服务条例»
