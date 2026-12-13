import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十四条（节选）　除法律、法规或者国务院决定有特别规定外，政务服务机构不得增设区域性、行业性和部门间中介服务机构执业限制。
禁止事项明示除外核对
-/
def check_f181d0377f91_34 : Rule :=
  ⟨"政务服务机构", .ban, "增设区域性、行业性和部门间中介服务机构执业限制", "法律、法规或者国务院决定有特别规定"⟩
theorem rule_f181d0377f91_34 (e : Evidence) :
    (review check_f181d0377f91_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f181d0377f91_34.exception = .yes) ∧
    (review check_f181d0377f91_34 e = ordinary check_f181d0377f91_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f181d0377f91_34.exception = .no ∧ e.happened check_f181d0377f91_34.action = .yes) :=
  ⟨exception_iff check_f181d0377f91_34 e, main_iff check_f181d0377f91_34 e⟩
example : tests check_f181d0377f91_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
