import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第九条（节选）　除跨区域输气需要以外，不同管道燃气经营者间的燃气管道不得交叉铺设。
禁止事项明示除外核对
-/
def check_a9765f70e928_9 : Rule :=
  ⟨"不同管道燃气经营者间的燃气管道", .ban, "交叉铺设", "跨区域输气需要"⟩
theorem rule_a9765f70e928_9 (e : Evidence) :
    (review check_a9765f70e928_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a9765f70e928_9.exception = .yes) ∧
    (review check_a9765f70e928_9 e = ordinary check_a9765f70e928_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a9765f70e928_9.exception = .no ∧ e.happened check_a9765f70e928_9.action = .yes) :=
  ⟨exception_iff check_a9765f70e928_9 e, main_iff check_a9765f70e928_9 e⟩
example : tests check_a9765f70e928_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十二条（节选）　除法律、行政法规规定的情形外，禁止在董志塬打井取水。
禁止事项明示除外核对
-/
def check_56798317ad8d_22 : Rule :=
  ⟨"", .ban, "在董志塬打井取水", "法律、行政法规规定的情形"⟩
theorem rule_56798317ad8d_22 (e : Evidence) :
    (review check_56798317ad8d_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_56798317ad8d_22.exception = .yes) ∧
    (review check_56798317ad8d_22 e = ordinary check_56798317ad8d_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_56798317ad8d_22.exception = .no ∧ e.happened check_56798317ad8d_22.action = .yes) :=
  ⟨exception_iff check_56798317ad8d_22 e, main_iff check_56798317ad8d_22 e⟩
example : tests check_56798317ad8d_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
