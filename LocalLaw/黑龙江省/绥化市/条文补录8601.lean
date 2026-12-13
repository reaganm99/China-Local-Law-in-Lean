import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第十九条（节选）　禁止任何单位、个人在中小学校校园边界任意一点向外沿直线延伸二百米范围内使用高音广播喇叭，但紧急情况以及地方人民政府规定的特殊情形除外。
禁止事项明示除外核对
-/
def check_3b7ebb80b7b3_19 : Rule :=
  ⟨"", .ban, "任何单位、个人在中小学校校园边界任意一点向外沿直线延伸二百米范围内使用高音广播喇叭", "紧急情况以及地方人民政府规定的特殊情形"⟩
theorem rule_3b7ebb80b7b3_19 (e : Evidence) :
    (review check_3b7ebb80b7b3_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3b7ebb80b7b3_19.exception = .yes) ∧
    (review check_3b7ebb80b7b3_19 e = ordinary check_3b7ebb80b7b3_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3b7ebb80b7b3_19.exception = .no ∧ e.happened check_3b7ebb80b7b3_19.action = .yes) :=
  ⟨exception_iff check_3b7ebb80b7b3_19 e, main_iff check_3b7ebb80b7b3_19 e⟩
example : tests check_3b7ebb80b7b3_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
