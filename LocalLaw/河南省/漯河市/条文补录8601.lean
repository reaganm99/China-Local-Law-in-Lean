import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第二十七条（节选）　除防汛、抢险、应急、施工、管理、公共服务等车辆外，禁止机动车、电动自行车在风景区河堤及河堤内通行。
禁止事项明示除外核对
-/
def check_0db1a9cfba58_27 : Rule :=
  ⟨"", .ban, "机动车、电动自行车在风景区河堤及河堤内通行", "防汛、抢险、应急、施工、管理、公共服务等车辆"⟩
theorem rule_0db1a9cfba58_27 (e : Evidence) :
    (review check_0db1a9cfba58_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0db1a9cfba58_27.exception = .yes) ∧
    (review check_0db1a9cfba58_27 e = ordinary check_0db1a9cfba58_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0db1a9cfba58_27.exception = .no ∧ e.happened check_0db1a9cfba58_27.action = .yes) :=
  ⟨exception_iff check_0db1a9cfba58_27 e, main_iff check_0db1a9cfba58_27 e⟩
example : tests check_0db1a9cfba58_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
