import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二条（节选）　本条例所称水资源包括地表水和地下水（含地热水、矿泉水）。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f0d16e0372f3_2 : Rule := ⟨"水资源", "地表水和地下水（含地热水、矿泉水）"⟩
def included_f0d16e0372f3_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f0d16e0372f3_2.term = .yes ∧
  r.description check_f0d16e0372f3_2.meaning = .yes
theorem rule_f0d16e0372f3_2 (r : Review) (h : included_f0d16e0372f3_2 r) :
    assess check_f0d16e0372f3_2 r = .conflict ↔ r.usage check_f0d16e0372f3_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f0d16e0372f3_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f0d16e0372f3_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第三条（节选）　本条例所称跃峰渠，包括跃峰渠引渠、总干渠、主干渠、分干渠及其附属建筑物、构筑物。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_caa4d2abf55d_3 : Rule := ⟨"跃峰渠", "跃峰渠引渠、总干渠、主干渠、分干渠及其附属建筑物、构筑物"⟩
def included_caa4d2abf55d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_caa4d2abf55d_3.term = .yes ∧
  r.description check_caa4d2abf55d_3.meaning = .yes
theorem rule_caa4d2abf55d_3 (r : Review) (h : included_caa4d2abf55d_3 r) :
    assess check_caa4d2abf55d_3 r = .conflict ↔ r.usage check_caa4d2abf55d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_caa4d2abf55d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_caa4d2abf55d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
