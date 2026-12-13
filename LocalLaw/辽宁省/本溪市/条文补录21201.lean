import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第三条（节选）　市交通运输行政主管部门是城市公共交通的行政主管部门，其所属的道路运输管理机构具体实施管理和监督检查工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_85417078c8b3_3 : Rule := ⟨"城市公共交通的行政主管部门", "市交通运输行政主管部门"⟩
def included_85417078c8b3_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_85417078c8b3_3.term = .yes ∧
  r.description check_85417078c8b3_3.meaning = .yes
theorem rule_85417078c8b3_3 (r : Review) (h : included_85417078c8b3_3 r) :
    assess check_85417078c8b3_3 r = .conflict ↔ r.usage check_85417078c8b3_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_85417078c8b3_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_85417078c8b3_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第五条（节选）　森林采伐，包括主伐、抚育采伐、更新采伐和低产林改造。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fcf47e6b22a1_5 : Rule := ⟨"森林采伐", "主伐、抚育采伐、更新采伐和低产林改造"⟩
def included_fcf47e6b22a1_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fcf47e6b22a1_5.term = .yes ∧
  r.description check_fcf47e6b22a1_5.meaning = .yes
theorem rule_fcf47e6b22a1_5 (r : Review) (h : included_fcf47e6b22a1_5 r) :
    assess check_fcf47e6b22a1_5 r = .conflict ↔ r.usage check_fcf47e6b22a1_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fcf47e6b22a1_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fcf47e6b22a1_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
