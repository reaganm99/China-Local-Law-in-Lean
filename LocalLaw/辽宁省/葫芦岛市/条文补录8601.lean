import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十一条（节选）　在已建成和规划建设的热电联产集中供热管网范围内，不得批准新建、扩建永久性锅炉，但符合环保要求的供热调峰锅炉、利用清洁能源供热的热源除外。
禁止事项明示除外核对
-/
def check_f36863c622a0_11 : Rule :=
  ⟨"在已建成和规划建设的热电联产集中供热管网范围内，", .ban, "批准新建、扩建永久性锅炉", "符合环保要求的供热调峰锅炉、利用清洁能源供热的热源"⟩
theorem rule_f36863c622a0_11 (e : Evidence) :
    (review check_f36863c622a0_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f36863c622a0_11.exception = .yes) ∧
    (review check_f36863c622a0_11 e = ordinary check_f36863c622a0_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f36863c622a0_11.exception = .no ∧ e.happened check_f36863c622a0_11.action = .yes) :=
  ⟨exception_iff check_f36863c622a0_11 e, main_iff check_f36863c622a0_11 e⟩
example : tests check_f36863c622a0_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第十五条（节选）　除紧急避险情形外，海洋渔业船舶应当在固定停靠港口停泊、装卸渔获物和补充渔需物资。
义务事项明示除外核对
-/
def check_2a5e490a7b2b_15 : Rule :=
  ⟨"海洋渔业船舶", .duty, "在固定停靠港口停泊、装卸渔获物和补充渔需物资", "紧急避险情形"⟩
theorem rule_2a5e490a7b2b_15 (e : Evidence) :
    (review check_2a5e490a7b2b_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2a5e490a7b2b_15.exception = .yes) ∧
    (review check_2a5e490a7b2b_15 e = ordinary check_2a5e490a7b2b_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2a5e490a7b2b_15.exception = .no ∧ e.happened check_2a5e490a7b2b_15.action = .yes) :=
  ⟨exception_iff check_2a5e490a7b2b_15 e, main_iff check_2a5e490a7b2b_15 e⟩
example : tests check_2a5e490a7b2b_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
