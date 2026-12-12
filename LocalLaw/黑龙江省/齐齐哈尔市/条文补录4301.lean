import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第十九条（节选）　物业服务合同终止，原物业服务人应当按时办理退出手续，履行下列交接义务：（一）移交保管的物业档案、服务档案；（二）提供物业服务期间形成的有关物业以及设施设备改造、维修、运行、保养的有关资料；（三）交还物业共用部位、共用设施设备、物业服务用房等资产和相关设施，以及物业服务所必须的相关资料；（四）结清预收、代收和预付、代付的有关费用；（五）法律、法规规定和物业服务合同约定的其他事项。
逐项履行核对
-/
def check_03e880ae9453_19 : Rule := ⟨.duty, "物业服务合同终止，原物业服务人应当按时办理退出手续，履行下列交接义务：", ["移交保管的物业档案、服务档案", "提供物业服务期间形成的有关物业以及设施设备改造、维修、运行、保养的有关资料", "交还物业共用部位、共用设施设备、物业服务用房等资产和相关设施，以及物业服务所必须的相关资料", "结清预收、代收和预付、代付的有关费用", "法律、法规规定和物业服务合同约定的其他事项"]⟩
theorem rule_03e880ae9453_19 (e : Evidence) (k : Nat) (s : String) (h : check_03e880ae9453_19.items[k]? = some s) :
    (review check_03e880ae9453_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_03e880ae9453_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_03e880ae9453_19 e k s h, applicable check_03e880ae9453_19 e k s h⟩
example : probes check_03e880ae9453_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十四条（节选）　在历史街区保护范围内，禁止下列活动：（一）违反保护规划进行拆除或者建设；（二）改变保护规划确定的土地用途；（三）突破建筑高度、容积率等控制指标，违反建筑体量、色彩等要求；（四）破坏保护规划确定的院落布局、街巷格局和街道路面特色；（五）其他不符合保护规划的行为。
逐项禁令核对
-/
def check_7677cf8e5ebb_24 : Rule := ⟨.prohibition, "在历史街区保护范围内，禁止下列活动：", ["违反保护规划进行拆除或者建设", "改变保护规划确定的土地用途", "突破建筑高度、容积率等控制指标，违反建筑体量、色彩等要求", "破坏保护规划确定的院落布局、街巷格局和街道路面特色", "其他不符合保护规划的行为"]⟩
theorem rule_7677cf8e5ebb_24 (e : Evidence) (k : Nat) (s : String) (h : check_7677cf8e5ebb_24.items[k]? = some s) :
    (review check_7677cf8e5ebb_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7677cf8e5ebb_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7677cf8e5ebb_24 e k s h, applicable check_7677cf8e5ebb_24 e k s h⟩
example : probes check_7677cf8e5ebb_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第二十一条（节选）　任何单位和个人不得擅自从事下列行为：（一）移动城市供水设施及其附属设施、电力等配套设施；（二）启闭城市供水设施阀门；（三）穿越城市供水设施敷设工程管线；（四）改建、改装二次供水设施。
逐项禁令核对
-/
def check_1245f874bc44_21 : Rule := ⟨.prohibition, "任何单位和个人不得擅自从事下列行为：", ["移动城市供水设施及其附属设施、电力等配套设施", "启闭城市供水设施阀门", "穿越城市供水设施敷设工程管线", "改建、改装二次供水设施"]⟩
theorem rule_1245f874bc44_21 (e : Evidence) (k : Nat) (s : String) (h : check_1245f874bc44_21.items[k]? = some s) :
    (review check_1245f874bc44_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1245f874bc44_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1245f874bc44_21 e k s h, applicable check_1245f874bc44_21 e k s h⟩
example : probes check_1245f874bc44_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
