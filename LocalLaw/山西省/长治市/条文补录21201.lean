import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十二条（节选）　产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_49cfae28f287_32 : Rule := ⟨"生活垃圾分类投放的责任主体", "产生生活垃圾的单位和个人"⟩
def included_49cfae28f287_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_49cfae28f287_32.term = .yes ∧
  r.description check_49cfae28f287_32.meaning = .yes
theorem rule_49cfae28f287_32 (r : Review) (h : included_49cfae28f287_32 r) :
    assess check_49cfae28f287_32 r = .conflict ↔ r.usage check_49cfae28f287_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_49cfae28f287_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_49cfae28f287_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
