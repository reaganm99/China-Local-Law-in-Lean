import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二十四条（节选）　除特殊情况外，常务委员会会议举行的七日前，应当将列入会议议程的法规草案及其说明、参阅资料发给常务委员会组成人员。
义务事项明示除外核对
-/
def check_098a6b3f1848_24 : Rule :=
  ⟨"常务委员会会议举行的七日前，", .duty, "将列入会议议程的法规草案及其说明、参阅资料发给常务委员会组成人员", "特殊情况"⟩
theorem rule_098a6b3f1848_24 (e : Evidence) :
    (review check_098a6b3f1848_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_098a6b3f1848_24.exception = .yes) ∧
    (review check_098a6b3f1848_24 e = ordinary check_098a6b3f1848_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_098a6b3f1848_24.exception = .no ∧ e.happened check_098a6b3f1848_24.action = .yes) :=
  ⟨exception_iff check_098a6b3f1848_24 e, main_iff check_098a6b3f1848_24 e⟩
example : tests check_098a6b3f1848_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
