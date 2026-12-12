import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十七条（节选）　建设单位应当建立扬尘控制责任制度，履行下列扬尘污染防治措施：（一）将防治扬尘污染的费用列入工程造价；（二）在施工承包合同中明确施工单位扬尘污染防治责任并监督落实；（三）对暂时不能开工的建设用地裸露地面进行覆盖，超过三个月的，应当进行绿化、铺装或者遮盖；（四）法律、法规规定的其他扬尘污染防治措施。
逐项履行核对
-/
def check_4b13ea9cd0e2_17 : Rule := ⟨.duty, "建设单位应当建立扬尘控制责任制度，履行下列扬尘污染防治措施：", ["将防治扬尘污染的费用列入工程造价", "在施工承包合同中明确施工单位扬尘污染防治责任并监督落实", "对暂时不能开工的建设用地裸露地面进行覆盖，超过三个月的，应当进行绿化、铺装或者遮盖", "法律、法规规定的其他扬尘污染防治措施"]⟩
theorem rule_4b13ea9cd0e2_17 (e : Evidence) (k : Nat) (s : String) (h : check_4b13ea9cd0e2_17.items[k]? = some s) :
    (review check_4b13ea9cd0e2_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4b13ea9cd0e2_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4b13ea9cd0e2_17 e k s h, applicable check_4b13ea9cd0e2_17 e k s h⟩
example : probes check_4b13ea9cd0e2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
