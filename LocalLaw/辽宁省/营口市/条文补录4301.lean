import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十三条（节选）　市物业行政主管部门履行下列职责:（一）组织实施物业管理的法律、法规，执行国家关于物业管理的有关规定;（二）研究拟定或者制定物业管理相关政策措施;（三）指导、协调各县（市）区物业行政主管部门以及相关行政主管部门、街道办事处、乡（镇）人民政府、物业服务行业协会等依法开展物业管理相关工作;（四）法律、法规规定的其他职责。
逐项分工核对
-/
def check_c3e7ee6c0924_53 : Rule := ⟨.responsibility, "市物业行政主管部门履行下列职责:", ["组织实施物业管理的法律、法规，执行国家关于物业管理的有关规定", "研究拟定或者制定物业管理相关政策措施", "指导、协调各县（市）区物业行政主管部门以及相关行政主管部门、街道办事处、乡（镇）人民政府、物业服务行业协会等依法开展物业管理相关工作", "法律、法规规定的其他职责"]⟩
theorem rule_c3e7ee6c0924_53 (e : Evidence) (k : Nat) (s : String) (h : check_c3e7ee6c0924_53.items[k]? = some s) :
    (review check_c3e7ee6c0924_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c3e7ee6c0924_53 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_c3e7ee6c0924_53 e k s h, applicable check_c3e7ee6c0924_53 e k s h⟩
example : probes check_c3e7ee6c0924_53 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
