import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第六条（节选）　禁止对摩崖石刻本体实施下列损坏行为：（一）涂划、攀爬、打砸、踩踏摩崖石刻；（二）在摩崖石刻或者赋存岩体上新刻造像、符号、文字；（三）擅自复制、拓印摩崖石刻；（四）其他损坏摩崖石刻本体的行为。
逐项禁令核对
-/
def check_3ba2dc92127c_6 : Rule := ⟨.prohibition, "禁止对摩崖石刻本体实施下列损坏行为：", ["涂划、攀爬、打砸、踩踏摩崖石刻", "在摩崖石刻或者赋存岩体上新刻造像、符号、文字", "擅自复制、拓印摩崖石刻", "其他损坏摩崖石刻本体的行为"]⟩
theorem rule_3ba2dc92127c_6 (e : Evidence) (k : Nat) (s : String) (h : check_3ba2dc92127c_6.items[k]? = some s) :
    (review check_3ba2dc92127c_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3ba2dc92127c_6 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3ba2dc92127c_6 e k s h, applicable check_3ba2dc92127c_6 e k s h⟩
example : probes check_3ba2dc92127c_6 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
