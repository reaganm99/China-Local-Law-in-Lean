import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第十条（节选）　森林防火区和城市建成区以外区域禁止下列野外用火行为：（一）焚烧秸秆、田基草、果园草等；（二）烧野蜂、熏蛇鼠等；（三）其他容易引起火灾或者大气污染的用火行为。
逐项禁令核对
-/
def check_7d65edd5e64d_10 : Rule := ⟨.prohibition, "森林防火区和城市建成区以外区域禁止下列野外用火行为：", ["焚烧秸秆、田基草、果园草等", "烧野蜂、熏蛇鼠等", "其他容易引起火灾或者大气污染的用火行为"]⟩
theorem rule_7d65edd5e64d_10 (e : Evidence) (k : Nat) (s : String) (h : check_7d65edd5e64d_10.items[k]? = some s) :
    (review check_7d65edd5e64d_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7d65edd5e64d_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7d65edd5e64d_10 e k s h, applicable check_7d65edd5e64d_10 e k s h⟩
example : probes check_7d65edd5e64d_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
