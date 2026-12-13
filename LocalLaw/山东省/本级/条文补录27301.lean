import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二条（节选）　本条例所称泰山风景名胜区包括登天、天烛峰、桃花峪、樱桃园、玉泉寺、灵岩寺六个景区及外围保护地带，其面积和界线按国务院批准的总体规划确定。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d05e811d8f05_2 : Rule := ⟨"泰山风景名胜区", "登天、天烛峰、桃花峪、樱桃园、玉泉寺、灵岩寺六个景区及外围保护地带，其面积和界线按国务院批准的总体规划确定"⟩
def included_d05e811d8f05_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d05e811d8f05_2.term = .yes ∧
  r.description check_d05e811d8f05_2.meaning = .yes
theorem rule_d05e811d8f05_2 (r : Review) (h : included_d05e811d8f05_2 r) :
    assess check_d05e811d8f05_2 r = .conflict ↔ r.usage check_d05e811d8f05_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d05e811d8f05_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d05e811d8f05_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
