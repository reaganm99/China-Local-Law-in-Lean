import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二十五条（节选）　除国家批准的重大建设工程以及法律、行政法规规定的情形外，任何单位和个人不得改变永久性绿地的性质、范围、用途。
禁止事项明示除外核对
-/
def check_599dd72c644a_25 : Rule :=
  ⟨"任何单位和个人", .ban, "改变永久性绿地的性质、范围、用途", "国家批准的重大建设工程以及法律、行政法规规定的情形"⟩
theorem rule_599dd72c644a_25 (e : Evidence) :
    (review check_599dd72c644a_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_599dd72c644a_25.exception = .yes) ∧
    (review check_599dd72c644a_25 e = ordinary check_599dd72c644a_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_599dd72c644a_25.exception = .no ∧ e.happened check_599dd72c644a_25.action = .yes) :=
  ⟨exception_iff check_599dd72c644a_25 e, main_iff check_599dd72c644a_25 e⟩
example : tests check_599dd72c644a_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
