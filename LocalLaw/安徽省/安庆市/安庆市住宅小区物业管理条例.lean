import Std

/- 《安庆市住宅小区物业管理条例》
国家库镜像公布日 2024-01-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。
-/

namespace LocalLaw.«安徽省».«安庆市».«物业收支公示»

/- 原文 · 第二十三条（全文）
第二十三条　物业服务企业应当在物业管理区域内显著位置公开并及时更新下列事项：
（一）物业服务企业的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
（二）物业服务内容和标准、收费标准和方式等；
（三）物业管理区域内车位、车库的出售和出租情况；
（四）电梯、消防等设施设备技术服务机构名称、资质、联系方式、维护方案和应急处置方案等；
（五）法律、法规规定应当公开的其他事项。
物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。业主对公示内容有异议的，物业服务企业应当及时答复，经核查确认有误的，应当及时纠正。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«安徽省».«安庆市».«物业收支公示»
