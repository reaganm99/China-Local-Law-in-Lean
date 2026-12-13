import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第八条（节选）　人民调解委员会是调解民间纠纷的群众性组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_619a5241e8c3_8 : Rule := ⟨"调解民间纠纷的群众性组织", "人民调解委员会"⟩
def included_619a5241e8c3_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_619a5241e8c3_8.term = .yes ∧
  r.description check_619a5241e8c3_8.meaning = .yes
theorem rule_619a5241e8c3_8 (r : Review) (h : included_619a5241e8c3_8 r) :
    assess check_619a5241e8c3_8 r = .conflict ↔ r.usage check_619a5241e8c3_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_619a5241e8c3_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_619a5241e8c3_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十九条（节选）　市住房城乡建设主管部门是城市轨道交通建设安全生产监督管理责任主体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_eb030e4753ed_19 : Rule := ⟨"城市轨道交通建设安全生产监督管理责任主体", "市住房城乡建设主管部门"⟩
def included_eb030e4753ed_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_eb030e4753ed_19.term = .yes ∧
  r.description check_eb030e4753ed_19.meaning = .yes
theorem rule_eb030e4753ed_19 (r : Review) (h : included_eb030e4753ed_19 r) :
    assess check_eb030e4753ed_19 r = .conflict ↔ r.usage check_eb030e4753ed_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_eb030e4753ed_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_eb030e4753ed_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
