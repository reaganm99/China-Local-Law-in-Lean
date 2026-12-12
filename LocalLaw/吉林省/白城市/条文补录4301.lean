import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十条（节选）　公民应当自觉遵守下列旅游文明行为规范：（一）信守旅游合同，遵守景区的秩序与安全规定，不从事危及他人和自身人身财产安全的活动；（二）保护英雄烈士纪念设施，不参与有辱国家尊严和民族感情的活动，不从事破坏纪念英雄烈士环境和氛围的活动；（三）尊重历史文化、风俗习惯、文化传统和宗教信仰；（四）爱护旅游资源，保护环境和旅游设施，拍照摄像遵守规定，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物；（五）与他人友善相处，尊重服务者，服从引导。
逐项履行核对
-/
def check_54c40e0d3ebe_20 : Rule := ⟨.duty, "公民应当自觉遵守下列旅游文明行为规范：", ["信守旅游合同，遵守景区的秩序与安全规定，不从事危及他人和自身人身财产安全的活动", "保护英雄烈士纪念设施，不参与有辱国家尊严和民族感情的活动，不从事破坏纪念英雄烈士环境和氛围的活动", "尊重历史文化、风俗习惯、文化传统和宗教信仰", "爱护旅游资源，保护环境和旅游设施，拍照摄像遵守规定，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物", "与他人友善相处，尊重服务者，服从引导"]⟩
theorem rule_54c40e0d3ebe_20 (e : Evidence) (k : Nat) (s : String) (h : check_54c40e0d3ebe_20.items[k]? = some s) :
    (review check_54c40e0d3ebe_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_54c40e0d3ebe_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_54c40e0d3ebe_20 e k s h, applicable check_54c40e0d3ebe_20 e k s h⟩
example : probes check_54c40e0d3ebe_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十一条（节选）　公民应当自觉遵守下列社区公共文明行为规范：（一）不占用或者损坏公用设施设备、不侵占公共活动空间和绿地，不在公共区域堆放杂物、私搭乱建，不违规私拉电线；（二）不在室外悬挂摆放有碍观瞻或者危害公共安全的物品，不高空抛物；（三）不非法悬挂、胶贴、张贴、涂写广告；（四）在室内进行装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动的，应遵守有关规定，采取有效措施，避免干扰周边居民正常生活；（五）将车辆停放在划定或者设置的车位、车库区域内，不占用小区消防通道，不妨碍他人正常通行。
逐项履行核对
-/
def check_54c40e0d3ebe_21 : Rule := ⟨.duty, "公民应当自觉遵守下列社区公共文明行为规范：", ["不占用或者损坏公用设施设备、不侵占公共活动空间和绿地，不在公共区域堆放杂物、私搭乱建，不违规私拉电线", "不在室外悬挂摆放有碍观瞻或者危害公共安全的物品，不高空抛物", "不非法悬挂、胶贴、张贴、涂写广告", "在室内进行装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动的，应遵守有关规定，采取有效措施，避免干扰周边居民正常生活", "将车辆停放在划定或者设置的车位、车库区域内，不占用小区消防通道，不妨碍他人正常通行"]⟩
theorem rule_54c40e0d3ebe_21 (e : Evidence) (k : Nat) (s : String) (h : check_54c40e0d3ebe_21.items[k]? = some s) :
    (review check_54c40e0d3ebe_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_54c40e0d3ebe_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_54c40e0d3ebe_21 e k s h, applicable check_54c40e0d3ebe_21 e k s h⟩
example : probes check_54c40e0d3ebe_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
