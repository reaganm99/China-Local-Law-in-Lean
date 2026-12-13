import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十九条（节选）　除法律、法规、规章规定外，不得增设政务服务事项的办理条件和环节。
禁止事项明示除外核对
-/
def check_e2b28ad575cd_29 : Rule :=
  ⟨"", .ban, "增设政务服务事项的办理条件和环节", "法律、法规、规章规定"⟩
theorem rule_e2b28ad575cd_29 (e : Evidence) :
    (review check_e2b28ad575cd_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_e2b28ad575cd_29.exception = .yes) ∧
    (review check_e2b28ad575cd_29 e = ordinary check_e2b28ad575cd_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_e2b28ad575cd_29.exception = .no ∧ e.happened check_e2b28ad575cd_29.action = .yes) :=
  ⟨exception_iff check_e2b28ad575cd_29 e, main_iff check_e2b28ad575cd_29 e⟩
example : tests check_e2b28ad575cd_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第二十三条（节选）　除货物装卸车和其他执行紧急任务的特殊车辆外，机动车不得驶入农贸市场经营区域。
禁止事项明示除外核对
-/
def check_7783ed141a44_23 : Rule :=
  ⟨"机动车", .ban, "驶入农贸市场经营区域", "货物装卸车和其他执行紧急任务的特殊车辆"⟩
theorem rule_7783ed141a44_23 (e : Evidence) :
    (review check_7783ed141a44_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7783ed141a44_23.exception = .yes) ∧
    (review check_7783ed141a44_23 e = ordinary check_7783ed141a44_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7783ed141a44_23.exception = .no ∧ e.happened check_7783ed141a44_23.action = .yes) :=
  ⟨exception_iff check_7783ed141a44_23 e, main_iff check_7783ed141a44_23 e⟩
example : tests check_7783ed141a44_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
