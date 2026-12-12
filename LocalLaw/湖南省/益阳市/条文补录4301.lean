import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第十一条（节选）　施工单位应当采取下列措施防治扬尘污染：（一）对扬尘污染防治费用应当专款专用，不得挪作他用;（二）落实扬尘污染防治措施，承担施工期间扬尘污染防治的主体责任；（三）制定具体的扬尘污染防治实施方案，报有关监督管理部门备案；（四）在项目工地设立公示牌，公示扬尘污染防治措施、施工现场负责人、环保监督员、扬尘污染防治监督管理部门及举报电话等信息，接受社会监督；（五）根据重污染天气预警等级和应急预案要求，落实相应的扬尘污染防治应急措施。
逐项履行核对
-/
def check_729396205fcc_11 : Rule := ⟨.duty, "施工单位应当采取下列措施防治扬尘污染：", ["对扬尘污染防治费用应当专款专用，不得挪作他用", "落实扬尘污染防治措施，承担施工期间扬尘污染防治的主体责任", "制定具体的扬尘污染防治实施方案，报有关监督管理部门备案", "在项目工地设立公示牌，公示扬尘污染防治措施、施工现场负责人、环保监督员、扬尘污染防治监督管理部门及举报电话等信息，接受社会监督", "根据重污染天气预警等级和应急预案要求，落实相应的扬尘污染防治应急措施"]⟩
theorem rule_729396205fcc_11 (e : Evidence) (k : Nat) (s : String) (h : check_729396205fcc_11.items[k]? = some s) :
    (review check_729396205fcc_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_729396205fcc_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_729396205fcc_11 e k s h, applicable check_729396205fcc_11 e k s h⟩
example : probes check_729396205fcc_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
