import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十八条（节选）　当事人没有申请的，也可以主动调解，但是当事人表示异议的除外。
可选事项明示除外核对
-/
def check_619a5241e8c3_18 : Rule :=
  ⟨"当事人没有申请的，也", .option, "主动调解", "当事人表示异议的"⟩
theorem rule_619a5241e8c3_18 (e : Evidence) :
    (review check_619a5241e8c3_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_619a5241e8c3_18.exception = .yes) ∧
    (review check_619a5241e8c3_18 e = ordinary check_619a5241e8c3_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_619a5241e8c3_18.exception = .no ∧ e.happened check_619a5241e8c3_18.action = .yes) :=
  ⟨exception_iff check_619a5241e8c3_18 e, main_iff check_619a5241e8c3_18 e⟩
example : tests check_619a5241e8c3_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十二条（节选）　人民调解委员会调解民间纠纷，根据需要可以公开进行，但是涉及当事人的隐私、商业秘密或者当事人不同意公开调解的除外。
可选事项明示除外核对
-/
def check_619a5241e8c3_22 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，根据需要", .option, "公开进行", "涉及当事人的隐私、商业秘密或者当事人不同意公开调解的"⟩
theorem rule_619a5241e8c3_22 (e : Evidence) :
    (review check_619a5241e8c3_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_619a5241e8c3_22.exception = .yes) ∧
    (review check_619a5241e8c3_22 e = ordinary check_619a5241e8c3_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_619a5241e8c3_22.exception = .no ∧ e.happened check_619a5241e8c3_22.action = .yes) :=
  ⟨exception_iff check_619a5241e8c3_22 e, main_iff check_619a5241e8c3_22 e⟩
example : tests check_619a5241e8c3_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
