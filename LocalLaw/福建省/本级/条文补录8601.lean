import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十二条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_451fcd34a361_62 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_451fcd34a361_62 (e : Evidence) :
    (review check_451fcd34a361_62 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_451fcd34a361_62.exception = .yes) ∧
    (review check_451fcd34a361_62 e = ordinary check_451fcd34a361_62.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_451fcd34a361_62.exception = .no ∧ e.happened check_451fcd34a361_62.action = .yes) :=
  ⟨exception_iff check_451fcd34a361_62 e, main_iff check_451fcd34a361_62 e⟩
example : tests check_451fcd34a361_62 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十九条（节选）　因延长投标有效期造成投标人损失的，招标人应当给予补偿，但因不可抗力延长投标有效期的除外。
义务事项明示除外核对
-/
def check_e6718b0a6d5c_29 : Rule :=
  ⟨"因延长投标有效期造成投标人损失的，招标人", .duty, "给予补偿", "因不可抗力延长投标有效期的"⟩
theorem rule_e6718b0a6d5c_29 (e : Evidence) :
    (review check_e6718b0a6d5c_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_e6718b0a6d5c_29.exception = .yes) ∧
    (review check_e6718b0a6d5c_29 e = ordinary check_e6718b0a6d5c_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_e6718b0a6d5c_29.exception = .no ∧ e.happened check_e6718b0a6d5c_29.action = .yes) :=
  ⟨exception_iff check_e6718b0a6d5c_29 e, main_iff check_e6718b0a6d5c_29 e⟩
example : tests check_e6718b0a6d5c_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十八条（节选）　禁止超限超载货物运输车辆在公路上行驶，但获得许可载运不可解体物品的超限货物运输车辆除外。
禁止事项明示除外核对
-/
def check_a068e8f87dec_18 : Rule :=
  ⟨"", .ban, "超限超载货物运输车辆在公路上行驶", "获得许可载运不可解体物品的超限货物运输车辆"⟩
theorem rule_a068e8f87dec_18 (e : Evidence) :
    (review check_a068e8f87dec_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a068e8f87dec_18.exception = .yes) ∧
    (review check_a068e8f87dec_18 e = ordinary check_a068e8f87dec_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a068e8f87dec_18.exception = .no ∧ e.happened check_a068e8f87dec_18.action = .yes) :=
  ⟨exception_iff check_a068e8f87dec_18 e, main_iff check_a068e8f87dec_18 e⟩
example : tests check_a068e8f87dec_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
