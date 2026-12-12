import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十五条（节选）　居民委员会、村民委员会应当协助政府做好下列居家养老服务工作：（一）登记老年人基本信息，了解老年人服务需求；（二）提供居家养老服务资源信息，收集居民、村民对居家养老服务的意见、建议；（三）定期巡访高龄独居老年人，做好巡访记录；（四）协助建立老年人互助组织、居家养老志愿服务组织；（五）法律、法规规定的其他居家养老服务工作。
逐项履行核对
-/
def check_1904fff16654_15 : Rule := ⟨.duty, "居民委员会、村民委员会应当协助政府做好下列居家养老服务工作：", ["登记老年人基本信息，了解老年人服务需求", "提供居家养老服务资源信息，收集居民、村民对居家养老服务的意见、建议", "定期巡访高龄独居老年人，做好巡访记录", "协助建立老年人互助组织、居家养老志愿服务组织", "法律、法规规定的其他居家养老服务工作"]⟩
theorem rule_1904fff16654_15 (e : Evidence) (k : Nat) (s : String) (h : check_1904fff16654_15.items[k]? = some s) :
    (review check_1904fff16654_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1904fff16654_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1904fff16654_15 e k s h, applicable check_1904fff16654_15 e k s h⟩
example : probes check_1904fff16654_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
