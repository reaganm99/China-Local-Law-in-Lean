import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十三条（节选）　市区禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_1fa8fa7fea79_23 : Rule :=
  ⟨"市区", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_1fa8fa7fea79_23 (e : Evidence) :
    (review check_1fa8fa7fea79_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1fa8fa7fea79_23.exception = .yes) ∧
    (review check_1fa8fa7fea79_23 e = ordinary check_1fa8fa7fea79_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1fa8fa7fea79_23.exception = .no ∧ e.happened check_1fa8fa7fea79_23.action = .yes) :=
  ⟨exception_iff check_1fa8fa7fea79_23 e, main_iff check_1fa8fa7fea79_23 e⟩
example : tests check_1fa8fa7fea79_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十一条（节选）　因工程建设，确需迁建、改建、扩建、拆除原有工程设施的，建设单位应当负担所需费用和损失补偿。但是，原有工程设施属于违法工程的除外。
义务事项明示除外核对
-/
def check_f772148ff8c2_31 : Rule :=
  ⟨"因工程建设，确需迁建、改建、扩建、拆除原有工程设施的，建设单位", .duty, "负担所需费用和损失补偿", "原有工程设施属于违法工程的"⟩
theorem rule_f772148ff8c2_31 (e : Evidence) :
    (review check_f772148ff8c2_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f772148ff8c2_31.exception = .yes) ∧
    (review check_f772148ff8c2_31 e = ordinary check_f772148ff8c2_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f772148ff8c2_31.exception = .no ∧ e.happened check_f772148ff8c2_31.action = .yes) :=
  ⟨exception_iff check_f772148ff8c2_31 e, main_iff check_f772148ff8c2_31 e⟩
example : tests check_f772148ff8c2_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
