import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十四条（节选）　任何单位和个人不得有下列用水行为：（一）在城市供水管道、管道直饮水供水管道上直接装泵抽水或者在水表外接管取水；（二）私自开启水表封印，改装、倒装、损坏、拆除水表或者干扰计量水表正常计量；（三）对磁卡水表的磁卡非法充值；（四）擅自使用消防用水；（五）转供、转售城市供水；（六）其他违法用水行为。
逐项禁令核对
-/
def check_4b196dc35cd1_24 : Rule := ⟨.prohibition, "任何单位和个人不得有下列用水行为：", ["在城市供水管道、管道直饮水供水管道上直接装泵抽水或者在水表外接管取水", "私自开启水表封印，改装、倒装、损坏、拆除水表或者干扰计量水表正常计量", "对磁卡水表的磁卡非法充值", "擅自使用消防用水", "转供、转售城市供水", "其他违法用水行为"]⟩
theorem rule_4b196dc35cd1_24 (e : Evidence) (k : Nat) (s : String) (h : check_4b196dc35cd1_24.items[k]? = some s) :
    (review check_4b196dc35cd1_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4b196dc35cd1_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4b196dc35cd1_24 e k s h, applicable check_4b196dc35cd1_24 e k s h⟩
example : probes check_4b196dc35cd1_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
