import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第二十七条（节选）　禁止利用机动车辆或者其他运输工具流动销售瓶装燃气，但直接为预约用户提供送气服务的除外。
禁止事项明示除外核对
-/
def check_4d130ce14541_27 : Rule :=
  ⟨"", .ban, "利用机动车辆或者其他运输工具流动销售瓶装燃气", "直接为预约用户提供送气服务的"⟩
theorem rule_4d130ce14541_27 (e : Evidence) :
    (review check_4d130ce14541_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4d130ce14541_27.exception = .yes) ∧
    (review check_4d130ce14541_27 e = ordinary check_4d130ce14541_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4d130ce14541_27.exception = .no ∧ e.happened check_4d130ce14541_27.action = .yes) :=
  ⟨exception_iff check_4d130ce14541_27 e, main_iff check_4d130ce14541_27 e⟩
example : tests check_4d130ce14541_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
