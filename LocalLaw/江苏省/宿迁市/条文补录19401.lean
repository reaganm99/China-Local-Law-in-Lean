import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第三十五条（节选）　本条例所称养犬人，包括饲养、实际控制和管束犬只的个人和单位。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c80d78761488_35 : Rule := ⟨"养犬人", "饲养、实际控制和管束犬只的个人和单位"⟩
def included_c80d78761488_35 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c80d78761488_35.term = .yes ∧
  r.description check_c80d78761488_35.meaning = .yes
theorem rule_c80d78761488_35 (r : Review) (h : included_c80d78761488_35 r) :
    assess check_c80d78761488_35 r = .conflict ↔ r.usage check_c80d78761488_35.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c80d78761488_35 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c80d78761488_35 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第三十五条（节选）　本条例所称海绵城市设施，包括渗透设施、转输设施、调蓄设施、集蓄利用设施、截污净化设施、附属设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2e2b94654fd9_35 : Rule := ⟨"海绵城市设施", "渗透设施、转输设施、调蓄设施、集蓄利用设施、截污净化设施、附属设施等"⟩
def included_2e2b94654fd9_35 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2e2b94654fd9_35.term = .yes ∧
  r.description check_2e2b94654fd9_35.meaning = .yes
theorem rule_2e2b94654fd9_35 (r : Review) (h : included_2e2b94654fd9_35 r) :
    assess check_2e2b94654fd9_35 r = .conflict ↔ r.usage check_2e2b94654fd9_35.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2e2b94654fd9_35 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2e2b94654fd9_35 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
