import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十八条（节选）　任何单位和个人不得对城市照明设施实施下列行为：（一）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；（二）擅自在城市照明设施上架设线缆、安置其它设施或者接用电源；（三）其他可能影响城市照明设施正常运行的行为。
逐项禁令核对
-/
def check_1dd3474418d0_18 : Rule := ⟨.prohibition, "任何单位和个人不得对城市照明设施实施下列行为：", ["在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液", "擅自在城市照明设施上架设线缆、安置其它设施或者接用电源", "其他可能影响城市照明设施正常运行的行为"]⟩
theorem rule_1dd3474418d0_18 (e : Evidence) (k : Nat) (s : String) (h : check_1dd3474418d0_18.items[k]? = some s) :
    (review check_1dd3474418d0_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1dd3474418d0_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1dd3474418d0_18 e k s h, applicable check_1dd3474418d0_18 e k s h⟩
example : probes check_1dd3474418d0_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十六条（节选）　物业服务人应当建立、保存下列档案和资料：（一）小区共有部分经营管理档案；（二）小区电梯、水泵、有限空间、监控系统等共用部位、共用设施设备档案及其管理、运行、维修、养护记录；（三）水箱清洗记录及水箱水质检测报告；（四）住宅装饰装修管理资料；（五）业主名册；（六）签订的供水、供电、垃圾清运等书面协议；（七）物业管理活动中形成的与业主相关的其他资料。
逐项履行核对
-/
def check_b6f896f333dd_26 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["小区共有部分经营管理档案", "小区电梯、水泵、有限空间、监控系统等共用部位、共用设施设备档案及其管理、运行、维修、养护记录", "水箱清洗记录及水箱水质检测报告", "住宅装饰装修管理资料", "业主名册", "签订的供水、供电、垃圾清运等书面协议", "物业管理活动中形成的与业主相关的其他资料"]⟩
theorem rule_b6f896f333dd_26 (e : Evidence) (k : Nat) (s : String) (h : check_b6f896f333dd_26.items[k]? = some s) :
    (review check_b6f896f333dd_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6f896f333dd_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6f896f333dd_26 e k s h, applicable check_b6f896f333dd_26 e k s h⟩
example : probes check_b6f896f333dd_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
