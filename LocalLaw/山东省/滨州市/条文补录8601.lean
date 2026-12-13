import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十六条（节选）　城市建成区内不得饲养鸡、鸭、鹅、兔、牛、马、羊、猪等家禽家畜和食用鸽等。依法从事教学、科研或者其他特殊活动的除外。
禁止事项明示除外核对
-/
def check_2db1b8a357d7_26 : Rule :=
  ⟨"城市建成区内", .ban, "饲养鸡、鸭、鹅、兔、牛、马、羊、猪等家禽家畜和食用鸽等", "依法从事教学、科研或者其他特殊活动的"⟩
theorem rule_2db1b8a357d7_26 (e : Evidence) :
    (review check_2db1b8a357d7_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2db1b8a357d7_26.exception = .yes) ∧
    (review check_2db1b8a357d7_26 e = ordinary check_2db1b8a357d7_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2db1b8a357d7_26.exception = .no ∧ e.happened check_2db1b8a357d7_26.action = .yes) :=
  ⟨exception_iff check_2db1b8a357d7_26 e, main_iff check_2db1b8a357d7_26 e⟩
example : tests check_2db1b8a357d7_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
