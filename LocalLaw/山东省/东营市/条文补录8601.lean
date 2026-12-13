import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十二条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_68710c08cc61_32 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_68710c08cc61_32 (e : Evidence) :
    (review check_68710c08cc61_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_68710c08cc61_32.exception = .yes) ∧
    (review check_68710c08cc61_32 e = ordinary check_68710c08cc61_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_68710c08cc61_32.exception = .no ∧ e.happened check_68710c08cc61_32.action = .yes) :=
  ⟨exception_iff check_68710c08cc61_32 e, main_iff check_68710c08cc61_32 e⟩
example : tests check_68710c08cc61_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第十九条（节选）　除紧急情况外，不得占用海上遇险应急通信频道。
禁止事项明示除外核对
-/
def check_2e3bed6c48d0_19 : Rule :=
  ⟨"", .ban, "占用海上遇险应急通信频道", "紧急情况"⟩
theorem rule_2e3bed6c48d0_19 (e : Evidence) :
    (review check_2e3bed6c48d0_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2e3bed6c48d0_19.exception = .yes) ∧
    (review check_2e3bed6c48d0_19 e = ordinary check_2e3bed6c48d0_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2e3bed6c48d0_19.exception = .no ∧ e.happened check_2e3bed6c48d0_19.action = .yes) :=
  ⟨exception_iff check_2e3bed6c48d0_19 e, main_iff check_2e3bed6c48d0_19 e⟩
example : tests check_2e3bed6c48d0_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
