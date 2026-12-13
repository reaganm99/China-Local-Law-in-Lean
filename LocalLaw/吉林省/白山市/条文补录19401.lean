import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十五条（节选）　城市道路设施包括城市机动车道、非机动车道、人行道、公共停车场、广场、管线走廊和安全通道、路肩、护栏、街路标牌、道路建设及道路绿化控制的用地及道路的其它附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d42ab9f75bbe_15 : Rule := ⟨"城市道路设施", "城市机动车道、非机动车道、人行道、公共停车场、广场、管线走廊和安全通道、路肩、护栏、街路标牌、道路建设及道路绿化控制的用地及道路的其它附属设施"⟩
def included_d42ab9f75bbe_15 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d42ab9f75bbe_15.term = .yes ∧
  r.description check_d42ab9f75bbe_15.meaning = .yes
theorem rule_d42ab9f75bbe_15 (r : Review) (h : included_d42ab9f75bbe_15 r) :
    assess check_d42ab9f75bbe_15 r = .conflict ↔ r.usage check_d42ab9f75bbe_15.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d42ab9f75bbe_15 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d42ab9f75bbe_15 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十七条（节选）　城市桥涵设施包括城市桥梁、隧道、涵洞、立交桥、过街人行桥、地下通道及其它附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d42ab9f75bbe_27 : Rule := ⟨"城市桥涵设施", "城市桥梁、隧道、涵洞、立交桥、过街人行桥、地下通道及其它附属设施"⟩
def included_d42ab9f75bbe_27 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d42ab9f75bbe_27.term = .yes ∧
  r.description check_d42ab9f75bbe_27.meaning = .yes
theorem rule_d42ab9f75bbe_27 (r : Review) (h : included_d42ab9f75bbe_27 r) :
    assess check_d42ab9f75bbe_27 r = .conflict ↔ r.usage check_d42ab9f75bbe_27.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d42ab9f75bbe_27 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d42ab9f75bbe_27 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第三十条（节选）　城市排水设施包括城市雨水管道、污水管道、雨水污水合流管道、排水河道及沟渠、泵站、污水处理厂及其它附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d42ab9f75bbe_30 : Rule := ⟨"城市排水设施", "城市雨水管道、污水管道、雨水污水合流管道、排水河道及沟渠、泵站、污水处理厂及其它附属设施"⟩
def included_d42ab9f75bbe_30 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d42ab9f75bbe_30.term = .yes ∧
  r.description check_d42ab9f75bbe_30.meaning = .yes
theorem rule_d42ab9f75bbe_30 (r : Review) (h : included_d42ab9f75bbe_30 r) :
    assess check_d42ab9f75bbe_30 r = .conflict ↔ r.usage check_d42ab9f75bbe_30.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d42ab9f75bbe_30 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d42ab9f75bbe_30 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第三十二条（节选）　城市照明设施包括城市道路、桥梁、地下通道、广场、公共绿地、景点、公园等处的照明器具，以及照明器具附属的配电室、变压器、配套箱、灯杆、地上输电线、地下管线、灯具、工作井等设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d42ab9f75bbe_32 : Rule := ⟨"城市照明设施", "城市道路、桥梁、地下通道、广场、公共绿地、景点、公园等处的照明器具，以及照明器具附属的配电室、变压器、配套箱、灯杆、地上输电线、地下管线、灯具、工作井等设施"⟩
def included_d42ab9f75bbe_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d42ab9f75bbe_32.term = .yes ∧
  r.description check_d42ab9f75bbe_32.meaning = .yes
theorem rule_d42ab9f75bbe_32 (r : Review) (h : included_d42ab9f75bbe_32 r) :
    assess check_d42ab9f75bbe_32 r = .conflict ↔ r.usage check_d42ab9f75bbe_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d42ab9f75bbe_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d42ab9f75bbe_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
