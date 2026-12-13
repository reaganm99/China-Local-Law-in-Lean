import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二十六条（节选）　除不可抗力或者其他紧急情况外，经营者不得擅自调整线路、站点。
禁止事项明示除外核对
-/
def check_84ff438e164a_26 : Rule :=
  ⟨"经营者", .ban, "擅自调整线路、站点", "不可抗力或者其他紧急情况"⟩
theorem rule_84ff438e164a_26 (e : Evidence) :
    (review check_84ff438e164a_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_84ff438e164a_26.exception = .yes) ∧
    (review check_84ff438e164a_26 e = ordinary check_84ff438e164a_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_84ff438e164a_26.exception = .no ∧ e.happened check_84ff438e164a_26.action = .yes) :=
  ⟨exception_iff check_84ff438e164a_26 e, main_iff check_84ff438e164a_26 e⟩
example : tests check_84ff438e164a_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十一条（节选）　城市建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_a8d377d02356_21 : Rule :=
  ⟨"城市建成区内", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_a8d377d02356_21 (e : Evidence) :
    (review check_a8d377d02356_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a8d377d02356_21.exception = .yes) ∧
    (review check_a8d377d02356_21 e = ordinary check_a8d377d02356_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a8d377d02356_21.exception = .no ∧ e.happened check_a8d377d02356_21.action = .yes) :=
  ⟨exception_iff check_a8d377d02356_21 e, main_iff check_a8d377d02356_21 e⟩
example : tests check_a8d377d02356_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
