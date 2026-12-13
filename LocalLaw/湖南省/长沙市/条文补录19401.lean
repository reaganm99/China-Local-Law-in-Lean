import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十二条（节选）　城市公共客运设施包括客运站场、站务用房、站内设施、公共汽车专用道、出租汽车营业站点、电子服务设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_186f49e2f736_12 : Rule := ⟨"城市公共客运设施", "客运站场、站务用房、站内设施、公共汽车专用道、出租汽车营业站点、电子服务设施等"⟩
def included_186f49e2f736_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_186f49e2f736_12.term = .yes ∧
  r.description check_186f49e2f736_12.meaning = .yes
theorem rule_186f49e2f736_12 (r : Review) (h : included_186f49e2f736_12 r) :
    assess check_186f49e2f736_12 r = .conflict ↔ r.usage check_186f49e2f736_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_186f49e2f736_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_186f49e2f736_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
