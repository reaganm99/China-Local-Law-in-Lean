import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十一条（节选）　因降雨雪等造成堤顶泥泞期间，禁止车辆通行，但防汛抢险车辆除外。
禁止事项明示除外核对
-/
def check_64c74ade5b74_21 : Rule :=
  ⟨"因降雨雪等造成堤顶泥泞期间，", .ban, "车辆通行", "防汛抢险车辆"⟩
theorem rule_64c74ade5b74_21 (e : Evidence) :
    (review check_64c74ade5b74_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_64c74ade5b74_21.exception = .yes) ∧
    (review check_64c74ade5b74_21 e = ordinary check_64c74ade5b74_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_64c74ade5b74_21.exception = .no ∧ e.happened check_64c74ade5b74_21.action = .yes) :=
  ⟨exception_iff check_64c74ade5b74_21 e, main_iff check_64c74ade5b74_21 e⟩
example : tests check_64c74ade5b74_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
