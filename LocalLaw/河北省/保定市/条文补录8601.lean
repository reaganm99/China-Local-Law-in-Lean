import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十八条（节选）　禁止在市区内饲养鸡、鸭、鹅、兔、羊、猪等家禽、家畜。因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_85481e54e05b_38 : Rule :=
  ⟨"", .ban, "在市区内饲养鸡、鸭、鹅、兔、羊、猪等家禽、家畜", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_85481e54e05b_38 (e : Evidence) :
    (review check_85481e54e05b_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_85481e54e05b_38.exception = .yes) ∧
    (review check_85481e54e05b_38 e = ordinary check_85481e54e05b_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_85481e54e05b_38.exception = .no ∧ e.happened check_85481e54e05b_38.action = .yes) :=
  ⟨exception_iff check_85481e54e05b_38 e, main_iff check_85481e54e05b_38 e⟩
example : tests check_85481e54e05b_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
