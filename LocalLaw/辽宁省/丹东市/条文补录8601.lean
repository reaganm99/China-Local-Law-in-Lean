import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十一条（节选）　在已建成和规划建设的热电联产集中供热管网范围内，不得批准新建、扩建永久性锅炉，但符合环保要求的供热调峰锅炉、利用清洁能源供热的热源除外。
禁止事项明示除外核对
-/
def check_428261599381_11 : Rule :=
  ⟨"在已建成和规划建设的热电联产集中供热管网范围内，", .ban, "批准新建、扩建永久性锅炉", "符合环保要求的供热调峰锅炉、利用清洁能源供热的热源"⟩
theorem rule_428261599381_11 (e : Evidence) :
    (review check_428261599381_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_428261599381_11.exception = .yes) ∧
    (review check_428261599381_11 e = ordinary check_428261599381_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_428261599381_11.exception = .no ∧ e.happened check_428261599381_11.action = .yes) :=
  ⟨exception_iff check_428261599381_11 e, main_iff check_428261599381_11 e⟩
example : tests check_428261599381_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
