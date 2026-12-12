import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三十七条（节选）　新建、改建交通设施和停车场应当为残疾人提供下列方便：（一）有信号控制的交叉道口设置语音提示系统；（二）公交车站设置盲文站牌；（三）公交汽车设置语音和电子字幕报站提示系统；（四）道路及公交车站设置方便残疾人通行的通道；（五）停车场设置方便残疾人的专用停车位。
逐项履行核对
-/
def check_c08150552c65_37 : Rule := ⟨.duty, "新建、改建交通设施和停车场应当为残疾人提供下列方便：", ["有信号控制的交叉道口设置语音提示系统", "公交车站设置盲文站牌", "公交汽车设置语音和电子字幕报站提示系统", "道路及公交车站设置方便残疾人通行的通道", "停车场设置方便残疾人的专用停车位"]⟩
theorem rule_c08150552c65_37 (e : Evidence) (k : Nat) (s : String) (h : check_c08150552c65_37.items[k]? = some s) :
    (review check_c08150552c65_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c08150552c65_37 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c08150552c65_37 e k s h, applicable check_c08150552c65_37 e k s h⟩
example : probes check_c08150552c65_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十九条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费用；（六）法律、法规规定的其他义务。
逐项分工核对
-/
def check_aebbb4524b01_19 : Rule := ⟨.responsibility, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_aebbb4524b01_19 (e : Evidence) (k : Nat) (s : String) (h : check_aebbb4524b01_19.items[k]? = some s) :
    (review check_aebbb4524b01_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aebbb4524b01_19 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_aebbb4524b01_19 e k s h, applicable check_aebbb4524b01_19 e k s h⟩
example : probes check_aebbb4524b01_19 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
