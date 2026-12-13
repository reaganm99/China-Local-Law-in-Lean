import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二条（节选）　市人民代表大会是本市的地方国家权力机关，代表人民的利益和意志，依照宪法和法律赋予的各项职权，行使地方国家权力。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f5f90def05f0_2 : Rule := ⟨"本市的地方国家权力机关", "市人民代表大会"⟩
def included_f5f90def05f0_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f5f90def05f0_2.term = .yes ∧
  r.description check_f5f90def05f0_2.meaning = .yes
theorem rule_f5f90def05f0_2 (r : Review) (h : included_f5f90def05f0_2 r) :
    assess check_f5f90def05f0_2 r = .conflict ↔ r.usage check_f5f90def05f0_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f5f90def05f0_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f5f90def05f0_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十条（节选）　爱国卫生运动委员会办公室（以下简称爱卫办）是爱卫会的办事机构，承担本级爱卫会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_331f7a43daa4_10 : Rule := ⟨"爱卫会的办事机构", "爱国卫生运动委员会办公室（以下简称爱卫办）"⟩
def included_331f7a43daa4_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_331f7a43daa4_10.term = .yes ∧
  r.description check_331f7a43daa4_10.meaning = .yes
theorem rule_331f7a43daa4_10 (r : Review) (h : included_331f7a43daa4_10 r) :
    assess check_331f7a43daa4_10 r = .conflict ↔ r.usage check_331f7a43daa4_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_331f7a43daa4_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_331f7a43daa4_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
