import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三条（节选）　本条例所称志愿服务是指志愿者自愿、无偿地服务于他人和社会的公益行为。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_141abe6d9494_3 : Rule := ⟨"志愿服务", "志愿者自愿、无偿地服务于他人和社会的公益行为"⟩
def included_141abe6d9494_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_141abe6d9494_3.term = .yes ∧
  r.description check_141abe6d9494_3.meaning = .yes
theorem rule_141abe6d9494_3 (r : Review) (h : included_141abe6d9494_3 r) :
    assess check_141abe6d9494_3 r = .conflict ↔ r.usage check_141abe6d9494_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_141abe6d9494_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_141abe6d9494_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二条（节选）　本条例所称保护，是指对木卡姆艺术各个方面的确认、立档、研究、保存、保护、宣传、弘扬、传承和振兴。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_76852e1327f0_2 : Rule := ⟨"保护", "对木卡姆艺术各个方面的确认、立档、研究、保存、保护、宣传、弘扬、传承和振兴"⟩
def included_76852e1327f0_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_76852e1327f0_2.term = .yes ∧
  r.description check_76852e1327f0_2.meaning = .yes
theorem rule_76852e1327f0_2 (r : Review) (h : included_76852e1327f0_2 r) :
    assess check_76852e1327f0_2 r = .conflict ↔ r.usage check_76852e1327f0_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_76852e1327f0_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_76852e1327f0_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
