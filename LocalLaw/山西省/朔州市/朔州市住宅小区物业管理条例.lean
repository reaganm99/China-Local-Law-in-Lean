import Std

/- 《朔州市住宅小区物业管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2023-08-01，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市住宅小区物业管理条例»

/- 原文
第十七条　物业管理区域内，房屋出售并已交付使用的面积超过建筑物总面积百分之五十时，建设单位应当按照物业所在地的县（市、区）物业管理主管部门、街道办事处、乡（镇）人民政府的要求，及时报送筹备首次业主大会会议所需的文件资料：
（一）物业管理区域证明；
（二）房屋及建筑物面积清册；
（三）业主名册；
（四）建筑规划总平面图；
（五）交付使用共用设施设备的证明；
（六）物业服务用房配置证明；
（七）其他有关的文件资料。
-/

/- 首次业主大会筹备文件报送。出售并已交付使用的面积严格超过建筑物总面积百分之五十时，建设单位按主管部门和基层政府要求及时报送筹备文件。 -/
def submissionRequired (soldAndDelivered total : Nat) : Prop :=
  total < 2 * soldAndDelivered

theorem exactly_half_does_not_trigger_submission (soldAndDelivered total : Nat)
    (h : 2 * soldAndDelivered = total) : ¬ submissionRequired soldAndDelivered total := by
  simp [submissionRequired, h]

example : submissionRequired 51 100 := by
  unfold submissionRequired
  decide
example : ¬ submissionRequired 50 100 := by
  unfold submissionRequired
  decide

/- 原文
第四十二条　业主可以决定自行管理物业，也可以委托物业服务人管理。
一个物业管理区域由一个物业服务人实施物业管理，但是业主自行管理的除外。
暂不具备专业化物业管理的城镇老、旧小区，物业所在地的街道办事处、乡（镇）人民政府可以通过社区居委会托管、社会组织代管、业主委员会或者物业管理委员会自管等方式进行管理。
-/

/- 同一物业管理区域的物业服务人数。业主不自行管理时，一个物业管理区域由一个物业服务人实施管理。 -/
def meetsSingleProviderRule (selfManaged : Bool) (providers : Nat) : Bool :=
  selfManaged || (providers == 1)

theorem two_providers_fail_in_delegated_management :
    meetsSingleProviderRule false 2 = false := by decide

example : meetsSingleProviderRule false 1 = true := by decide
example : meetsSingleProviderRule true 0 = true := by decide

end LocalLaw.«山西省».«朔州市».«朔州市住宅小区物业管理条例»
