import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第三十一条（节选）　采伐林地上的林木应当申请采伐许可证。农村居民采伐自留地和农村居民房前屋后个人所有的零星树木除外。
义务事项明示除外核对
-/
def check_6de4a3562e15_31 : Rule :=
  ⟨"采伐林地上的林木", .duty, "申请采伐许可证", "农村居民采伐自留地和农村居民房前屋后个人所有的零星树木"⟩
theorem rule_6de4a3562e15_31 (e : Evidence) :
    (review check_6de4a3562e15_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6de4a3562e15_31.exception = .yes) ∧
    (review check_6de4a3562e15_31 e = ordinary check_6de4a3562e15_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6de4a3562e15_31.exception = .no ∧ e.happened check_6de4a3562e15_31.action = .yes) :=
  ⟨exception_iff check_6de4a3562e15_31 e, main_iff check_6de4a3562e15_31 e⟩
example : tests check_6de4a3562e15_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
