import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第二十五条（节选）　燃气经营者应当履行下列安全管理责任：（一）对燃气用户的燃气设施和安全用气情况每年进行一次以上免费入户检查；（二）及时向燃气用户提出燃气计量表后的燃气设施维修、更新建议；（三）发现安全隐患后立即采取措施予以排除；（四）劝阻、制止违反安全用气规定的行为，并书面告知整改。
逐项履行核对
-/
def check_4d130ce14541_25 : Rule := ⟨.duty, "燃气经营者应当履行下列安全管理责任：", ["对燃气用户的燃气设施和安全用气情况每年进行一次以上免费入户检查", "及时向燃气用户提出燃气计量表后的燃气设施维修、更新建议", "发现安全隐患后立即采取措施予以排除", "劝阻、制止违反安全用气规定的行为，并书面告知整改"]⟩
theorem rule_4d130ce14541_25 (e : Evidence) (k : Nat) (s : String) (h : check_4d130ce14541_25.items[k]? = some s) :
    (review check_4d130ce14541_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4d130ce14541_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4d130ce14541_25 e k s h, applicable check_4d130ce14541_25 e k s h⟩
example : probes check_4d130ce14541_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
