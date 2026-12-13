import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第四十条（节选）　本条例所称园林设施，包括亭、廊、花架、喷泉、假山、石桌、石凳、围栏、围墙、园林道路、雕塑、雕刻及其他景观建筑和园林服务设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_aa8f62a46f6d_40 : Rule := ⟨"园林设施", "亭、廊、花架、喷泉、假山、石桌、石凳、围栏、围墙、园林道路、雕塑、雕刻及其他景观建筑和园林服务设施"⟩
def included_aa8f62a46f6d_40 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_aa8f62a46f6d_40.term = .yes ∧
  r.description check_aa8f62a46f6d_40.meaning = .yes
theorem rule_aa8f62a46f6d_40 (r : Review) (h : included_aa8f62a46f6d_40 r) :
    assess check_aa8f62a46f6d_40 r = .conflict ↔ r.usage check_aa8f62a46f6d_40.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_aa8f62a46f6d_40 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_aa8f62a46f6d_40 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
