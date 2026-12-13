import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十一条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_0246cfbb068a_31 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_0246cfbb068a_31 (e : Evidence) :
    (review check_0246cfbb068a_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0246cfbb068a_31.exception = .yes) ∧
    (review check_0246cfbb068a_31 e = ordinary check_0246cfbb068a_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0246cfbb068a_31.exception = .no ∧ e.happened check_0246cfbb068a_31.action = .yes) :=
  ⟨exception_iff check_0246cfbb068a_31 e, main_iff check_0246cfbb068a_31 e⟩
example : tests check_0246cfbb068a_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十八条（节选）　除紧急情况外，不得占用海上遇险应急通信频道。
禁止事项明示除外核对
-/
def check_7d936bc43c44_18 : Rule :=
  ⟨"", .ban, "占用海上遇险应急通信频道", "紧急情况"⟩
theorem rule_7d936bc43c44_18 (e : Evidence) :
    (review check_7d936bc43c44_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7d936bc43c44_18.exception = .yes) ∧
    (review check_7d936bc43c44_18 e = ordinary check_7d936bc43c44_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7d936bc43c44_18.exception = .no ∧ e.happened check_7d936bc43c44_18.action = .yes) :=
  ⟨exception_iff check_7d936bc43c44_18 e, main_iff check_7d936bc43c44_18 e⟩
example : tests check_7d936bc43c44_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十三条（节选）　除经依法批准的航道疏浚等活动外，禁止任何单位和个人开采海岸带范围内的海砂资源。
禁止事项明示除外核对
-/
def check_12cac828da32_23 : Rule :=
  ⟨"", .ban, "任何单位和个人开采海岸带范围内的海砂资源", "经依法批准的航道疏浚等活动"⟩
theorem rule_12cac828da32_23 (e : Evidence) :
    (review check_12cac828da32_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_12cac828da32_23.exception = .yes) ∧
    (review check_12cac828da32_23 e = ordinary check_12cac828da32_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_12cac828da32_23.exception = .no ∧ e.happened check_12cac828da32_23.action = .yes) :=
  ⟨exception_iff check_12cac828da32_23 e, main_iff check_12cac828da32_23 e⟩
example : tests check_12cac828da32_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十九条（节选）　除法律、法规规定的特定情形之外，禁止新增取用地下水。
禁止事项明示除外核对
-/
def check_1fb9812f3fb9_19 : Rule :=
  ⟨"", .ban, "新增取用地下水", "法律、法规规定的特定情形"⟩
theorem rule_1fb9812f3fb9_19 (e : Evidence) :
    (review check_1fb9812f3fb9_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1fb9812f3fb9_19.exception = .yes) ∧
    (review check_1fb9812f3fb9_19 e = ordinary check_1fb9812f3fb9_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1fb9812f3fb9_19.exception = .no ∧ e.happened check_1fb9812f3fb9_19.action = .yes) :=
  ⟨exception_iff check_1fb9812f3fb9_19 e, main_iff check_1fb9812f3fb9_19 e⟩
example : tests check_1fb9812f3fb9_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
