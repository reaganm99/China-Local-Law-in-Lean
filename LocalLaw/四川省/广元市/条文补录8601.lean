import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十四条（节选）　除特殊情况外，本地区各类政务服务事项应当按照应进必进要求进驻政务服务大厅。
义务事项明示除外核对
-/
def check_d8e580e6f49d_24 : Rule :=
  ⟨"本地区各类政务服务事项", .duty, "按照应进必进要求进驻政务服务大厅", "特殊情况"⟩
theorem rule_d8e580e6f49d_24 (e : Evidence) :
    (review check_d8e580e6f49d_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d8e580e6f49d_24.exception = .yes) ∧
    (review check_d8e580e6f49d_24 e = ordinary check_d8e580e6f49d_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d8e580e6f49d_24.exception = .no ∧ e.happened check_d8e580e6f49d_24.action = .yes) :=
  ⟨exception_iff check_d8e580e6f49d_24 e, main_iff check_d8e580e6f49d_24 e⟩
example : tests check_d8e580e6f49d_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十三条（节选）　禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_76ff025e8a28_33 : Rule :=
  ⟨"", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_76ff025e8a28_33 (e : Evidence) :
    (review check_76ff025e8a28_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_76ff025e8a28_33.exception = .yes) ∧
    (review check_76ff025e8a28_33 e = ordinary check_76ff025e8a28_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_76ff025e8a28_33.exception = .no ∧ e.happened check_76ff025e8a28_33.action = .yes) :=
  ⟨exception_iff check_76ff025e8a28_33 e, main_iff check_76ff025e8a28_33 e⟩
example : tests check_76ff025e8a28_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
