import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十八条（节选）　除特殊情况外，常务委员会办公室应当在会议举行的七日前将地方性法规草案印发常务委员会组成人员。
义务事项明示除外核对
-/
def check_07667c5b673a_38 : Rule :=
  ⟨"常务委员会办公室", .duty, "在会议举行的七日前将地方性法规草案印发常务委员会组成人员", "特殊情况"⟩
theorem rule_07667c5b673a_38 (e : Evidence) :
    (review check_07667c5b673a_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_07667c5b673a_38.exception = .yes) ∧
    (review check_07667c5b673a_38 e = ordinary check_07667c5b673a_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_07667c5b673a_38.exception = .no ∧ e.happened check_07667c5b673a_38.action = .yes) :=
  ⟨exception_iff check_07667c5b673a_38 e, main_iff check_07667c5b673a_38 e⟩
example : tests check_07667c5b673a_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
