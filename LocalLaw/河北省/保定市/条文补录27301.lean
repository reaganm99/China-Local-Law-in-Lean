import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第四十五条（节选）　本条例所称的物质工业遗产，包括与工业发展相关的工矿、厂房、仓库、码头、桥梁、办公建筑及其他构筑物等不可移动的工业遗存，还包括机器设备、生产工具、工业产品、办公用品、生活用具、历史档案、书稿、影音资料和其他出版物等可移动的工业遗存。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0f896e9abd33_45 : Rule := ⟨"物质工业遗产", "与工业发展相关的工矿、厂房、仓库、码头、桥梁、办公建筑及其他构筑物等不可移动的工业遗存，还包括机器设备、生产工具、工业产品、办公用品、生活用具、历史档案、书稿、影音资料和其他出版物等可移动的工业遗存"⟩
def included_0f896e9abd33_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0f896e9abd33_45.term = .yes ∧
  r.description check_0f896e9abd33_45.meaning = .yes
theorem rule_0f896e9abd33_45 (r : Review) (h : included_0f896e9abd33_45 r) :
    assess check_0f896e9abd33_45 r = .conflict ↔ r.usage check_0f896e9abd33_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0f896e9abd33_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0f896e9abd33_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
