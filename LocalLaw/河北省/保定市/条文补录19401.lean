import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第九条（节选）　历史文化名城的保护对象包括历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区、历史建筑以及其他保护对象。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_58cdca8ade8f_9 : Rule := ⟨"历史文化名城的保护对象", "历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区、历史建筑以及其他保护对象"⟩
def included_58cdca8ade8f_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_58cdca8ade8f_9.term = .yes ∧
  r.description check_58cdca8ade8f_9.meaning = .yes
theorem rule_58cdca8ade8f_9 (r : Review) (h : included_58cdca8ade8f_9 r) :
    assess check_58cdca8ade8f_9 r = .conflict ↔ r.usage check_58cdca8ade8f_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_58cdca8ade8f_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_58cdca8ade8f_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三十三条（节选）　保定古城是指《保定历史文化名城保护规划》确定的历史城区范围，东至东护城河东岸岸线，南至府河南岸岸线，西至西护城河西岸岸线，北至北护城河北岸岸线。
条内完整释义与用语一致性
-/
def check_58cdca8ade8f_33 : Rule :=
  ⟨"保定古城", "《保定历史文化名城保护规划》确定的历史城区范围，东至东护城河东岸岸线，南至府河南岸岸线，西至西护城河西岸岸线，北至北护城河北岸岸线"⟩
theorem rule_58cdca8ade8f_33 (e : Review) :
    assess check_58cdca8ade8f_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_58cdca8ade8f_33.term = .yes ∧
      ((e.description check_58cdca8ade8f_33.meaning = .yes ∧ e.usage check_58cdca8ade8f_33.term = .no) ∨
       (e.description check_58cdca8ade8f_33.meaning = .no ∧ e.usage check_58cdca8ade8f_33.term = .yes)) :=
  conflict_iff check_58cdca8ade8f_33 e
example : tests check_58cdca8ade8f_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
