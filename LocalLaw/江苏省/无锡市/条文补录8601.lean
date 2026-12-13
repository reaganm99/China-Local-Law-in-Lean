import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十二条（节选）　除法律、法规或者国务院决定规定的中介服务事项外，不得以任何形式要求申请人委托中介服务机构开展服务或者提供相关中介服务资料。
禁止事项明示除外核对
-/
def check_fdb5285a6d90_52 : Rule :=
  ⟨"", .ban, "以任何形式要求申请人委托中介服务机构开展服务或者提供相关中介服务资料", "法律、法规或者国务院决定规定的中介服务事项"⟩
theorem rule_fdb5285a6d90_52 (e : Evidence) :
    (review check_fdb5285a6d90_52 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_fdb5285a6d90_52.exception = .yes) ∧
    (review check_fdb5285a6d90_52 e = ordinary check_fdb5285a6d90_52.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_fdb5285a6d90_52.exception = .no ∧ e.happened check_fdb5285a6d90_52.action = .yes) :=
  ⟨exception_iff check_fdb5285a6d90_52 e, main_iff check_fdb5285a6d90_52 e⟩
example : tests check_fdb5285a6d90_52 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
