import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十九条（节选）　市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊原因需要饲养的除外。
禁止事项明示除外核对
-/
def check_839286ba6fc9_29 : Rule :=
  ⟨"市区内", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊原因需要饲养的"⟩
theorem rule_839286ba6fc9_29 (e : Evidence) :
    (review check_839286ba6fc9_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_839286ba6fc9_29.exception = .yes) ∧
    (review check_839286ba6fc9_29 e = ordinary check_839286ba6fc9_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_839286ba6fc9_29.exception = .no ∧ e.happened check_839286ba6fc9_29.action = .yes) :=
  ⟨exception_iff check_839286ba6fc9_29 e, main_iff check_839286ba6fc9_29 e⟩
example : tests check_839286ba6fc9_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十九条（节选）　除国务院、财政部规定外，任何地方、部门和单位不得擅自改变专项资金征收对象、范围、标准或者减免专项资金。
禁止事项明示除外核对
-/
def check_1f655f44a267_19 : Rule :=
  ⟨"任何地方、部门和单位", .ban, "擅自改变专项资金征收对象、范围、标准或者减免专项资金", "国务院、财政部规定"⟩
theorem rule_1f655f44a267_19 (e : Evidence) :
    (review check_1f655f44a267_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1f655f44a267_19.exception = .yes) ∧
    (review check_1f655f44a267_19 e = ordinary check_1f655f44a267_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1f655f44a267_19.exception = .no ∧ e.happened check_1f655f44a267_19.action = .yes) :=
  ⟨exception_iff check_1f655f44a267_19 e, main_iff check_1f655f44a267_19 e⟩
example : tests check_1f655f44a267_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
