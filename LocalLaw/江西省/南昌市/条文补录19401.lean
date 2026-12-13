import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第三十二条（节选）　本条例所称公园经营管理单位，包括公园业主或者受公园业主委托经营、管理公园的法人、组织。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_448c2ac7e967_32 : Rule := ⟨"公园经营管理单位", "公园业主或者受公园业主委托经营、管理公园的法人、组织"⟩
def included_448c2ac7e967_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_448c2ac7e967_32.term = .yes ∧
  r.description check_448c2ac7e967_32.meaning = .yes
theorem rule_448c2ac7e967_32 (r : Review) (h : included_448c2ac7e967_32 r) :
    assess check_448c2ac7e967_32 r = .conflict ↔ r.usage check_448c2ac7e967_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_448c2ac7e967_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_448c2ac7e967_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
