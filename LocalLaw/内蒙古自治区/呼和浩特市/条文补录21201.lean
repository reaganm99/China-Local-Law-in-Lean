import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二条（节选）　常务委员会是市人民代表大会的常设机关，对市人民代表大会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1e6d29cf4ee6_2 : Rule := ⟨"市人民代表大会的常设机关", "常务委员会"⟩
def included_1e6d29cf4ee6_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1e6d29cf4ee6_2.term = .yes ∧
  r.description check_1e6d29cf4ee6_2.meaning = .yes
theorem rule_1e6d29cf4ee6_2 (r : Review) (h : included_1e6d29cf4ee6_2 r) :
    assess check_1e6d29cf4ee6_2 r = .conflict ↔ r.usage check_1e6d29cf4ee6_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1e6d29cf4ee6_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1e6d29cf4ee6_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十二条（节选）　办公室是常务委员会的办事机构，办公室主任主持工作，副主任协助主任工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1e6d29cf4ee6_42 : Rule := ⟨"常务委员会的办事机构", "办公室"⟩
def included_1e6d29cf4ee6_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1e6d29cf4ee6_42.term = .yes ∧
  r.description check_1e6d29cf4ee6_42.meaning = .yes
theorem rule_1e6d29cf4ee6_42 (r : Review) (h : included_1e6d29cf4ee6_42 r) :
    assess check_1e6d29cf4ee6_42 r = .conflict ↔ r.usage check_1e6d29cf4ee6_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1e6d29cf4ee6_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1e6d29cf4ee6_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
