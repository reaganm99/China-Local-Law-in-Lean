import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十九条（节选）　除紧急情况外，水电站或者其他蓄水单位需要大流量泄水的，应当在四个工作日前将泄水方案报告有管辖权的水行政主管部门。
义务事项明示除外核对
-/
def check_8eb83104e554_19 : Rule :=
  ⟨"水电站或者其他蓄水单位需要大流量泄水的，", .duty, "在四个工作日前将泄水方案报告有管辖权的水行政主管部门", "紧急情况"⟩
theorem rule_8eb83104e554_19 (e : Evidence) :
    (review check_8eb83104e554_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8eb83104e554_19.exception = .yes) ∧
    (review check_8eb83104e554_19 e = ordinary check_8eb83104e554_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8eb83104e554_19.exception = .no ∧ e.happened check_8eb83104e554_19.action = .yes) :=
  ⟨exception_iff check_8eb83104e554_19 e, main_iff check_8eb83104e554_19 e⟩
example : tests check_8eb83104e554_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
