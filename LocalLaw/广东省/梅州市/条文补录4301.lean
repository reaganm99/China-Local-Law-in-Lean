import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十五条（节选）　市气象、水文、水行政、自然资源、应急管理等部门，以及与龙岩市相邻的县级有关部门，应当会同龙岩市、县（区）有关部门，共同开展下列工作：（一）加强韩江—汀江流域上下游区域气象、水文监测站点布设的沟通协调，统筹规划、科学合理加密布设气象、水文监测站网，协同做好监测、预报、预警信息共享；（二）强化韩江—汀江流域上下游、左右岸协调联动，发现重大防洪风险隐患、实施水工程调度运用等可能影响邻市的，应当及时通知邻市，并采取措施及时协调处理；（三）探索地质灾害协同防治，加强极端天气情况下突发地质灾害的协同应急处置工作；（四）推行隐患排查协作，共同开展交界区域排水、防洪等设施的维修、管护等工作；（五）加强应急救援方面的沟通与协同，及时相互通报情况，实现信息、通信、交通、救援队伍等资源共享，提高应急救援和基础设施修复能力。
逐项履行核对
-/
def check_4ea2c4fcaf04_35 : Rule := ⟨.duty, "市气象、水文、水行政、自然资源、应急管理等部门，以及与龙岩市相邻的县级有关部门，应当会同龙岩市、县（区）有关部门，共同开展下列工作：", ["加强韩江—汀江流域上下游区域气象、水文监测站点布设的沟通协调，统筹规划、科学合理加密布设气象、水文监测站网，协同做好监测、预报、预警信息共享", "强化韩江—汀江流域上下游、左右岸协调联动，发现重大防洪风险隐患、实施水工程调度运用等可能影响邻市的，应当及时通知邻市，并采取措施及时协调处理", "探索地质灾害协同防治，加强极端天气情况下突发地质灾害的协同应急处置工作", "推行隐患排查协作，共同开展交界区域排水、防洪等设施的维修、管护等工作", "加强应急救援方面的沟通与协同，及时相互通报情况，实现信息、通信、交通、救援队伍等资源共享，提高应急救援和基础设施修复能力"]⟩
theorem rule_4ea2c4fcaf04_35 (e : Evidence) (k : Nat) (s : String) (h : check_4ea2c4fcaf04_35.items[k]? = some s) :
    (review check_4ea2c4fcaf04_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4ea2c4fcaf04_35 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4ea2c4fcaf04_35 e k s h, applicable check_4ea2c4fcaf04_35 e k s h⟩
example : probes check_4ea2c4fcaf04_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
