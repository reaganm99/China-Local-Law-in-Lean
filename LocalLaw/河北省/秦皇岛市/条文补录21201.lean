import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第四十三条（节选）　本条例所指各县（区）包括秦皇岛经济技术开发区、北戴河新区。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3a606ca755fe_43 : Rule := ⟨"本条例所指各县（区）", "秦皇岛经济技术开发区、北戴河新区"⟩
def included_3a606ca755fe_43 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3a606ca755fe_43.term = .yes ∧
  r.description check_3a606ca755fe_43.meaning = .yes
theorem rule_3a606ca755fe_43 (r : Review) (h : included_3a606ca755fe_43 r) :
    assess check_3a606ca755fe_43 r = .conflict ↔ r.usage check_3a606ca755fe_43.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3a606ca755fe_43 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3a606ca755fe_43 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第四十五条（节选）　本条例所称养犬人，包括饲养犬只的居民个人、实际携犬人、犬只领养人和从事犬只养殖、销售的单位。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f0827efcffa1_45 : Rule := ⟨"本条例所称养犬人", "饲养犬只的居民个人、实际携犬人、犬只领养人和从事犬只养殖、销售的单位"⟩
def included_f0827efcffa1_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f0827efcffa1_45.term = .yes ∧
  r.description check_f0827efcffa1_45.meaning = .yes
theorem rule_f0827efcffa1_45 (r : Review) (h : included_f0827efcffa1_45 r) :
    assess check_f0827efcffa1_45 r = .conflict ↔ r.usage check_f0827efcffa1_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f0827efcffa1_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f0827efcffa1_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
