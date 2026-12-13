import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十三条（节选）　按国家行政建制设立的市的市区内，禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_788d88d6087e_33 : Rule :=
  ⟨"按国家行政建制设立的市的市区内，", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_788d88d6087e_33 (e : Evidence) :
    (review check_788d88d6087e_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_788d88d6087e_33.exception = .yes) ∧
    (review check_788d88d6087e_33 e = ordinary check_788d88d6087e_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_788d88d6087e_33.exception = .no ∧ e.happened check_788d88d6087e_33.action = .yes) :=
  ⟨exception_iff check_788d88d6087e_33 e, main_iff check_788d88d6087e_33 e⟩
example : tests check_788d88d6087e_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
