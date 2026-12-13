import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十条（节选）　商品房预售人不依法办理商品房预售合同登记备案手续，造成预售合同无效，给预购人和其他权利人造成损失的，应当承担民事责任；但商品房预售人能证明自己无过错的除外。
义务事项明示除外核对
-/
def check_449cd5692bdf_40 : Rule :=
  ⟨"商品房预售人不依法办理商品房预售合同登记备案手续，造成预售合同无效，给预购人和其他权利人造成损失的，", .duty, "承担民事责任", "商品房预售人能证明自己无过错的"⟩
theorem rule_449cd5692bdf_40 (e : Evidence) :
    (review check_449cd5692bdf_40 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_449cd5692bdf_40.exception = .yes) ∧
    (review check_449cd5692bdf_40 e = ordinary check_449cd5692bdf_40.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_449cd5692bdf_40.exception = .no ∧ e.happened check_449cd5692bdf_40.action = .yes) :=
  ⟨exception_iff check_449cd5692bdf_40 e, main_iff check_449cd5692bdf_40 e⟩
example : tests check_449cd5692bdf_40 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
