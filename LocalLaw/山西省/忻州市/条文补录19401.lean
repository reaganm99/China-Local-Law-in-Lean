import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第二十五条（节选）　本条例所称杂粮，包括谷类（谷子、糜黍、莜麦、荞麦、高粱等）、豆类（红芸豆、黑豆、绿豆、蚕豆、豌豆等）、鲜食玉米（甜玉米、糯玉米、甜糯玉米、水果玉米等）、薯类（马铃薯、红薯）等作物。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b000d7eace51_25 : Rule := ⟨"杂粮", "谷类（谷子、糜黍、莜麦、荞麦、高粱等）、豆类（红芸豆、黑豆、绿豆、蚕豆、豌豆等）、鲜食玉米（甜玉米、糯玉米、甜糯玉米、水果玉米等）、薯类（马铃薯、红薯）等作物"⟩
def included_b000d7eace51_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b000d7eace51_25.term = .yes ∧
  r.description check_b000d7eace51_25.meaning = .yes
theorem rule_b000d7eace51_25 (r : Review) (h : included_b000d7eace51_25 r) :
    assess check_b000d7eace51_25 r = .conflict ↔ r.usage check_b000d7eace51_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b000d7eace51_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b000d7eace51_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
