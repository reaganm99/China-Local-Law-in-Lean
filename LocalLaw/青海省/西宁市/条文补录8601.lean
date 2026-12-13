import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第二十五条（节选）　除特殊情况外，办公室应当在会议举行的七日前将地方性法规草案发给常务委员会组成人员。
义务事项明示除外核对
-/
def check_7e740532c39c_25 : Rule :=
  ⟨"办公室", .duty, "在会议举行的七日前将地方性法规草案发给常务委员会组成人员", "特殊情况"⟩
theorem rule_7e740532c39c_25 (e : Evidence) :
    (review check_7e740532c39c_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7e740532c39c_25.exception = .yes) ∧
    (review check_7e740532c39c_25 e = ordinary check_7e740532c39c_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7e740532c39c_25.exception = .no ∧ e.happened check_7e740532c39c_25.action = .yes) :=
  ⟨exception_iff check_7e740532c39c_25 e, main_iff check_7e740532c39c_25 e⟩
example : tests check_7e740532c39c_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第四十一条（节选）　一个物业管理区域应当由一个物业服务人提供物业服务，但业主自行管理的除外。
义务事项明示除外核对
-/
def check_0e50ab69a8e7_41 : Rule :=
  ⟨"一个物业管理区域", .duty, "由一个物业服务人提供物业服务", "业主自行管理的"⟩
theorem rule_0e50ab69a8e7_41 (e : Evidence) :
    (review check_0e50ab69a8e7_41 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0e50ab69a8e7_41.exception = .yes) ∧
    (review check_0e50ab69a8e7_41 e = ordinary check_0e50ab69a8e7_41.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0e50ab69a8e7_41.exception = .no ∧ e.happened check_0e50ab69a8e7_41.action = .yes) :=
  ⟨exception_iff check_0e50ab69a8e7_41 e, main_iff check_0e50ab69a8e7_41 e⟩
example : tests check_0e50ab69a8e7_41 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
