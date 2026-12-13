import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第九条（节选）　城市道路及其设施包括城市机动车道、非机动车道、人行道、巷道、甬道、公共停车场、广场、管线走廊、安全通道、路肩、护栏、街路标牌、非机动车架、井盖、道路建设及道路绿化控制的用地及道路的其它附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6e6f0c4a01d3_9 : Rule := ⟨"城市道路及其设施", "城市机动车道、非机动车道、人行道、巷道、甬道、公共停车场、广场、管线走廊、安全通道、路肩、护栏、街路标牌、非机动车架、井盖、道路建设及道路绿化控制的用地及道路的其它附属设施"⟩
def included_6e6f0c4a01d3_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6e6f0c4a01d3_9.term = .yes ∧
  r.description check_6e6f0c4a01d3_9.meaning = .yes
theorem rule_6e6f0c4a01d3_9 (r : Review) (h : included_6e6f0c4a01d3_9 r) :
    assess check_6e6f0c4a01d3_9 r = .conflict ↔ r.usage check_6e6f0c4a01d3_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6e6f0c4a01d3_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6e6f0c4a01d3_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第十九条（节选）　城市桥涵及其设施包括城市桥梁、涵洞、立交桥、过街人行桥、地下通道及其它附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6e6f0c4a01d3_19 : Rule := ⟨"城市桥涵及其设施", "城市桥梁、涵洞、立交桥、过街人行桥、地下通道及其它附属设施"⟩
def included_6e6f0c4a01d3_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6e6f0c4a01d3_19.term = .yes ∧
  r.description check_6e6f0c4a01d3_19.meaning = .yes
theorem rule_6e6f0c4a01d3_19 (r : Review) (h : included_6e6f0c4a01d3_19 r) :
    assess check_6e6f0c4a01d3_19 r = .conflict ↔ r.usage check_6e6f0c4a01d3_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6e6f0c4a01d3_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6e6f0c4a01d3_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十五条（节选）　城市照明设施包括城市道路、桥梁、地下通道、广场、公共绿地、住宅区、景点等处的功能照明或者景观照明设施及其附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6e6f0c4a01d3_25 : Rule := ⟨"城市照明设施", "城市道路、桥梁、地下通道、广场、公共绿地、住宅区、景点等处的功能照明或者景观照明设施及其附属设施"⟩
def included_6e6f0c4a01d3_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6e6f0c4a01d3_25.term = .yes ∧
  r.description check_6e6f0c4a01d3_25.meaning = .yes
theorem rule_6e6f0c4a01d3_25 (r : Review) (h : included_6e6f0c4a01d3_25 r) :
    assess check_6e6f0c4a01d3_25 r = .conflict ↔ r.usage check_6e6f0c4a01d3_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6e6f0c4a01d3_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6e6f0c4a01d3_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十九条（节选）　城市排水设施包括城市雨水管道、污水管道、雨水污水合流管道、排水河道及沟渠、泵站、蓄水池、污水处理厂及其它附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6e6f0c4a01d3_29 : Rule := ⟨"城市排水设施", "城市雨水管道、污水管道、雨水污水合流管道、排水河道及沟渠、泵站、蓄水池、污水处理厂及其它附属设施"⟩
def included_6e6f0c4a01d3_29 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6e6f0c4a01d3_29.term = .yes ∧
  r.description check_6e6f0c4a01d3_29.meaning = .yes
theorem rule_6e6f0c4a01d3_29 (r : Review) (h : included_6e6f0c4a01d3_29 r) :
    assess check_6e6f0c4a01d3_29 r = .conflict ↔ r.usage check_6e6f0c4a01d3_29.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6e6f0c4a01d3_29 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6e6f0c4a01d3_29 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
