import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第二条（节选）　在本市行政区域内从事河道采砂及其管理活动，应当遵守本条例，但经批准的应急抢险、河道和航道整治等采砂活动除外。
义务事项明示除外核对
-/
def check_4f12ed2a15e7_2 : Rule :=
  ⟨"在本市行政区域内从事河道采砂及其管理活动，", .duty, "遵守本条例", "经批准的应急抢险、河道和航道整治等采砂活动"⟩
theorem rule_4f12ed2a15e7_2 (e : Evidence) :
    (review check_4f12ed2a15e7_2 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4f12ed2a15e7_2.exception = .yes) ∧
    (review check_4f12ed2a15e7_2 e = ordinary check_4f12ed2a15e7_2.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4f12ed2a15e7_2.exception = .no ∧ e.happened check_4f12ed2a15e7_2.action = .yes) :=
  ⟨exception_iff check_4f12ed2a15e7_2 e, main_iff check_4f12ed2a15e7_2 e⟩
example : tests check_4f12ed2a15e7_2 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
