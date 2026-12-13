import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十一条（节选）　资江流域新建有污染物排放的工业项目，应当按照规定进入工业园区、开发区等工业集聚区，但在安全或者产业布局等方面有特殊要求的除外。
义务事项明示除外核对
-/
def check_38abec50d712_11 : Rule :=
  ⟨"资江流域新建有污染物排放的工业项目，", .duty, "按照规定进入工业园区、开发区等工业集聚区", "在安全或者产业布局等方面有特殊要求的"⟩
theorem rule_38abec50d712_11 (e : Evidence) :
    (review check_38abec50d712_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_38abec50d712_11.exception = .yes) ∧
    (review check_38abec50d712_11 e = ordinary check_38abec50d712_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_38abec50d712_11.exception = .no ∧ e.happened check_38abec50d712_11.action = .yes) :=
  ⟨exception_iff check_38abec50d712_11 e, main_iff check_38abec50d712_11 e⟩
example : tests check_38abec50d712_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
