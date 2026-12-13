import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第六条（节选）　除矿产资源、能源开发等对选址有特殊要求的项目外，新建工业项目应当进入工业园区。
义务事项明示除外核对
-/
def check_cb3c27fdc79d_6 : Rule :=
  ⟨"新建工业项目", .duty, "进入工业园区", "矿产资源、能源开发等对选址有特殊要求的项目"⟩
theorem rule_cb3c27fdc79d_6 (e : Evidence) :
    (review check_cb3c27fdc79d_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_cb3c27fdc79d_6.exception = .yes) ∧
    (review check_cb3c27fdc79d_6 e = ordinary check_cb3c27fdc79d_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_cb3c27fdc79d_6.exception = .no ∧ e.happened check_cb3c27fdc79d_6.action = .yes) :=
  ⟨exception_iff check_cb3c27fdc79d_6 e, main_iff check_cb3c27fdc79d_6 e⟩
example : tests check_cb3c27fdc79d_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
