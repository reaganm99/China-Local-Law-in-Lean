import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三十五条（节选）　本条例所称的三都澳海域和毗邻三都澳海域的陆域是指：福建省人民政府批准的《宁德市环三都澳区域发展规划》所确定的海域和陆域范围。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a22f20a4fa58_35 : Rule := ⟨"三都澳海域和毗邻三都澳海域的陆域", "：福建省人民政府批准的《宁德市环三都澳区域发展规划》所确定的海域和陆域范围"⟩
def included_a22f20a4fa58_35 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a22f20a4fa58_35.term = .yes ∧
  r.description check_a22f20a4fa58_35.meaning = .yes
theorem rule_a22f20a4fa58_35 (r : Review) (h : included_a22f20a4fa58_35 r) :
    assess check_a22f20a4fa58_35 r = .conflict ↔ r.usage check_a22f20a4fa58_35.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a22f20a4fa58_35 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a22f20a4fa58_35 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第三十七条（节选）　本条例所称相关县（区）包括：屏南县、周宁县、蕉城区。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7d4f54d272e5_37 : Rule := ⟨"相关县（区）", "：屏南县、周宁县、蕉城区"⟩
def included_7d4f54d272e5_37 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7d4f54d272e5_37.term = .yes ∧
  r.description check_7d4f54d272e5_37.meaning = .yes
theorem rule_7d4f54d272e5_37 (r : Review) (h : included_7d4f54d272e5_37 r) :
    assess check_7d4f54d272e5_37 r = .conflict ↔ r.usage check_7d4f54d272e5_37.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7d4f54d272e5_37 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7d4f54d272e5_37 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
