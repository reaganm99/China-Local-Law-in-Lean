import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第七条（节选）　市、县级河（湖）长履行下列主要职责：（一）协调和督促解决责任水域管理保护的重大问题；（二）建立区域间协调联动机制；（三）督促本级人民政府相关部门、下级人民政府依法履行责任水域的河湖管理保护职责和查处相关违法行为；（四）组织开展责任水域的巡河巡湖工作并督促问题整改，推动责任水域流域生态综合治理；（五）完成上级河（湖）长交办的工作和责任水域内其他需要督促协调的工作事项。
逐项分工核对
-/
def check_cff69a0b8181_7 : Rule := ⟨.responsibility, "市、县级河（湖）长履行下列主要职责：", ["协调和督促解决责任水域管理保护的重大问题", "建立区域间协调联动机制", "督促本级人民政府相关部门、下级人民政府依法履行责任水域的河湖管理保护职责和查处相关违法行为", "组织开展责任水域的巡河巡湖工作并督促问题整改，推动责任水域流域生态综合治理", "完成上级河（湖）长交办的工作和责任水域内其他需要督促协调的工作事项"]⟩
theorem rule_cff69a0b8181_7 (e : Evidence) (k : Nat) (s : String) (h : check_cff69a0b8181_7.items[k]? = some s) :
    (review check_cff69a0b8181_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cff69a0b8181_7 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_cff69a0b8181_7 e k s h, applicable check_cff69a0b8181_7 e k s h⟩
example : probes check_cff69a0b8181_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第八条（节选）　乡级河（湖）长履行下列主要职责：（一）协调和督促责任水域管理、保护、治理具体工作任务的实施，对责任水域进行巡查，及时处理发现的问题；（二）对超出职责范围无权处理的问题，履行报告职责；（三）根据巡查情况，对相关部门提出相应建议；（四）完成上级河（湖）长交办的工作事项。
逐项分工核对
-/
def check_cff69a0b8181_8 : Rule := ⟨.responsibility, "乡级河（湖）长履行下列主要职责：", ["协调和督促责任水域管理、保护、治理具体工作任务的实施，对责任水域进行巡查，及时处理发现的问题", "对超出职责范围无权处理的问题，履行报告职责", "根据巡查情况，对相关部门提出相应建议", "完成上级河（湖）长交办的工作事项"]⟩
theorem rule_cff69a0b8181_8 (e : Evidence) (k : Nat) (s : String) (h : check_cff69a0b8181_8.items[k]? = some s) :
    (review check_cff69a0b8181_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cff69a0b8181_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_cff69a0b8181_8 e k s h, applicable check_cff69a0b8181_8 e k s h⟩
example : probes check_cff69a0b8181_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
