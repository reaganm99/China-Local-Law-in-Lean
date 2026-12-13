import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第十九条（节选）　禁止店外经营，但在当地人民政府划定的区域和规定的时间除外。
禁止事项明示除外核对
-/
def check_82213b7c4ea9_19 : Rule :=
  ⟨"", .ban, "店外经营", "在当地人民政府划定的区域和规定的时间"⟩
theorem rule_82213b7c4ea9_19 (e : Evidence) :
    (review check_82213b7c4ea9_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_82213b7c4ea9_19.exception = .yes) ∧
    (review check_82213b7c4ea9_19 e = ordinary check_82213b7c4ea9_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_82213b7c4ea9_19.exception = .no ∧ e.happened check_82213b7c4ea9_19.action = .yes) :=
  ⟨exception_iff check_82213b7c4ea9_19 e, main_iff check_82213b7c4ea9_19 e⟩
example : tests check_82213b7c4ea9_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
