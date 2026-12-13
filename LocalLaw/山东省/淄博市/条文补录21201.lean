import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第九条（节选）　企业工会是职工代表大会或者职工大会的工作机构，负责职工代表大会或者职工大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_450c1c9ee4cc_9 : Rule := ⟨"职工代表大会或者职工大会的工作机构", "企业工会"⟩
def included_450c1c9ee4cc_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_450c1c9ee4cc_9.term = .yes ∧
  r.description check_450c1c9ee4cc_9.meaning = .yes
theorem rule_450c1c9ee4cc_9 (r : Review) (h : included_450c1c9ee4cc_9 r) :
    assess check_450c1c9ee4cc_9 r = .conflict ↔ r.usage check_450c1c9ee4cc_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_450c1c9ee4cc_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_450c1c9ee4cc_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十一条（节选）　城乡建设档案分为勘测规划档案、建设工程档案、文物古迹保护工程档案和建设基础资料档案。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_acc2d22a4989_11 : Rule := ⟨"城乡建设档案", "勘测规划档案、建设工程档案、文物古迹保护工程档案和建设基础资料档案"⟩
def included_acc2d22a4989_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_acc2d22a4989_11.term = .yes ∧
  r.description check_acc2d22a4989_11.meaning = .yes
theorem rule_acc2d22a4989_11 (r : Review) (h : included_acc2d22a4989_11 r) :
    assess check_acc2d22a4989_11 r = .conflict ↔ r.usage check_acc2d22a4989_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_acc2d22a4989_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_acc2d22a4989_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
