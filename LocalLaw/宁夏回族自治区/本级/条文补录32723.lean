import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第六条（节选）　乡、镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_2cc02d9c2927_6 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_2cc02d9c2927_6 (c : Bool) (n : Nat) :
    check_2cc02d9c2927_6 c n = true ↔ c = true ∧ n = 5 := by simp [check_2cc02d9c2927_6]
example : check_2cc02d9c2927_6 true 5 = true := rfl
example : check_2cc02d9c2927_6 true 4 = false := rfl
example : check_2cc02d9c2927_6 false 5 = false := rfl

end LocalLaw.Supplement
