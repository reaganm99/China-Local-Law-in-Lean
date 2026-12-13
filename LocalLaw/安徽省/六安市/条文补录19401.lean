import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第五十三条（节选）　本条例所称电动车，包括电动自行车、电动摩托车和电动三轮车等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f884e4c798b8_53 : Rule := ⟨"电动车", "电动自行车、电动摩托车和电动三轮车等"⟩
def included_f884e4c798b8_53 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f884e4c798b8_53.term = .yes ∧
  r.description check_f884e4c798b8_53.meaning = .yes
theorem rule_f884e4c798b8_53 (r : Review) (h : included_f884e4c798b8_53 r) :
    assess check_f884e4c798b8_53 r = .conflict ↔ r.usage check_f884e4c798b8_53.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f884e4c798b8_53 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f884e4c798b8_53 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
