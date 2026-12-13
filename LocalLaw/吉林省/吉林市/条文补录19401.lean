import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二条（节选）　本条例所称市政设施包括城市道路、桥涵、排水、功能照明等设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0ecadfda04d0_2 : Rule := ⟨"市政设施", "城市道路、桥涵、排水、功能照明等设施"⟩
def included_0ecadfda04d0_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0ecadfda04d0_2.term = .yes ∧
  r.description check_0ecadfda04d0_2.meaning = .yes
theorem rule_0ecadfda04d0_2 (r : Review) (h : included_0ecadfda04d0_2 r) :
    assess check_0ecadfda04d0_2 r = .conflict ↔ r.usage check_0ecadfda04d0_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0ecadfda04d0_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0ecadfda04d0_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十一条（节选）　本条例所称城市道路设施包括机动车道、非机动车道、人行道、具有交通功能的广场、街头空地、利用市政设施用地设置的公共停车场及边石、界石、路肩、边沟、挡墙、护坡、护栏、街路标牌等附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0ecadfda04d0_21 : Rule := ⟨"城市道路设施", "机动车道、非机动车道、人行道、具有交通功能的广场、街头空地、利用市政设施用地设置的公共停车场及边石、界石、路肩、边沟、挡墙、护坡、护栏、街路标牌等附属设施"⟩
def included_0ecadfda04d0_21 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0ecadfda04d0_21.term = .yes ∧
  r.description check_0ecadfda04d0_21.meaning = .yes
theorem rule_0ecadfda04d0_21 (r : Review) (h : included_0ecadfda04d0_21 r) :
    assess check_0ecadfda04d0_21 r = .conflict ↔ r.usage check_0ecadfda04d0_21.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0ecadfda04d0_21 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0ecadfda04d0_21 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十一条（节选）　本条例所称城市桥涵设施包括桥梁（含高架道路、立体交叉桥、人行天桥、管线桥）、地下通道、涵洞、隧道及其附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0ecadfda04d0_31 : Rule := ⟨"城市桥涵设施", "桥梁（含高架道路、立体交叉桥、人行天桥、管线桥）、地下通道、涵洞、隧道及其附属设施"⟩
def included_0ecadfda04d0_31 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0ecadfda04d0_31.term = .yes ∧
  r.description check_0ecadfda04d0_31.meaning = .yes
theorem rule_0ecadfda04d0_31 (r : Review) (h : included_0ecadfda04d0_31 r) :
    assess check_0ecadfda04d0_31 r = .conflict ↔ r.usage check_0ecadfda04d0_31.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0ecadfda04d0_31 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0ecadfda04d0_31 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三条（节选）　河道管理范围包括河道内的水域、整治工程、沙洲、滩地(含耕地、林地)、行洪区、两岸堤防及护堤地。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1730cf77969b_3 : Rule := ⟨"河道管理范围", "河道内的水域、整治工程、沙洲、滩地(含耕地、林地)、行洪区、两岸堤防及护堤地"⟩
def included_1730cf77969b_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1730cf77969b_3.term = .yes ∧
  r.description check_1730cf77969b_3.meaning = .yes
theorem rule_1730cf77969b_3 (r : Review) (h : included_1730cf77969b_3 r) :
    assess check_1730cf77969b_3 r = .conflict ↔ r.usage check_1730cf77969b_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1730cf77969b_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1730cf77969b_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
