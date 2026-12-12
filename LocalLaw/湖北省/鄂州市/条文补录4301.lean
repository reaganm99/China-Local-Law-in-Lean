import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第十二条（节选）　中心城区不得设置下列形式的户外广告：（一）在城市主干道上设置固定的跨街广告；（二）在非指定位置张贴小广告；（三）其他禁止设置的情形。
逐项禁令核对
-/
def check_4cf09c1a358b_12 : Rule := ⟨.prohibition, "中心城区不得设置下列形式的户外广告：", ["在城市主干道上设置固定的跨街广告", "在非指定位置张贴小广告", "其他禁止设置的情形"]⟩
theorem rule_4cf09c1a358b_12 (e : Evidence) (k : Nat) (s : String) (h : check_4cf09c1a358b_12.items[k]? = some s) :
    (review check_4cf09c1a358b_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4cf09c1a358b_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4cf09c1a358b_12 e k s h, applicable check_4cf09c1a358b_12 e k s h⟩
example : probes check_4cf09c1a358b_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
