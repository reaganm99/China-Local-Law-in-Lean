import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第四条（节选）　本市城乡规划包括市、县总体规划、详细规划和相关专项规划以及乡镇规划、村庄规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_63e4f5ba690c_4 : Rule := ⟨"本市城乡规划", "市、县总体规划、详细规划和相关专项规划以及乡镇规划、村庄规划"⟩
def included_63e4f5ba690c_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_63e4f5ba690c_4.term = .yes ∧
  r.description check_63e4f5ba690c_4.meaning = .yes
theorem rule_63e4f5ba690c_4 (r : Review) (h : included_63e4f5ba690c_4 r) :
    assess check_63e4f5ba690c_4 r = .conflict ↔ r.usage check_63e4f5ba690c_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_63e4f5ba690c_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_63e4f5ba690c_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第四十三条（节选）　实行城市化管理的区域是指独立的工业园区、经济开发区、科技园区和风景名胜区等。
条内完整释义与用语一致性
-/
def check_1fa8fa7fea79_43 : Rule :=
  ⟨"实行城市化管理的区域", "独立的工业园区、经济开发区、科技园区和风景名胜区等"⟩
theorem rule_1fa8fa7fea79_43 (e : Review) :
    assess check_1fa8fa7fea79_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1fa8fa7fea79_43.term = .yes ∧
      ((e.description check_1fa8fa7fea79_43.meaning = .yes ∧ e.usage check_1fa8fa7fea79_43.term = .no) ∨
       (e.description check_1fa8fa7fea79_43.meaning = .no ∧ e.usage check_1fa8fa7fea79_43.term = .yes)) :=
  conflict_iff check_1fa8fa7fea79_43 e
example : tests check_1fa8fa7fea79_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三条（节选）　城市排水设施包括城市公共排水管道、雨水管道、污水管道、暗渠、明沟、泵站、污水处理设施等及其附属设施；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2d08586e9de8_3 : Rule := ⟨"城市排水设施", "城市公共排水管道、雨水管道、污水管道、暗渠、明沟、泵站、污水处理设施等及其附属设施"⟩
def included_2d08586e9de8_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2d08586e9de8_3.term = .yes ∧
  r.description check_2d08586e9de8_3.meaning = .yes
theorem rule_2d08586e9de8_3 (r : Review) (h : included_2d08586e9de8_3 r) :
    assess check_2d08586e9de8_3 r = .conflict ↔ r.usage check_2d08586e9de8_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2d08586e9de8_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2d08586e9de8_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第三十条（节选）　“与通航有关的设施”是指对航道的通航条件有影响的闸坝、桥梁、码头、渡槽、架空电线、水下电缆、管道、隧道、驳岸、栈桥、护岸矶头、滑道、房屋、涵洞、抽（排）水站等拦河、跨河、临河建筑物和其他工程设施。
条内完整释义与用语一致性
-/
def check_4f5ac9f18c67_30 : Rule :=
  ⟨"“与通航有关的设施”", "对航道的通航条件有影响的闸坝、桥梁、码头、渡槽、架空电线、水下电缆、管道、隧道、驳岸、栈桥、护岸矶头、滑道、房屋、涵洞、抽（排）水站等拦河、跨河、临河建筑物和其他工程设施"⟩
theorem rule_4f5ac9f18c67_30 (e : Review) :
    assess check_4f5ac9f18c67_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4f5ac9f18c67_30.term = .yes ∧
      ((e.description check_4f5ac9f18c67_30.meaning = .yes ∧ e.usage check_4f5ac9f18c67_30.term = .no) ∨
       (e.description check_4f5ac9f18c67_30.meaning = .no ∧ e.usage check_4f5ac9f18c67_30.term = .yes)) :=
  conflict_iff check_4f5ac9f18c67_30 e
example : tests check_4f5ac9f18c67_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第九条（节选）　大景区规划包括景区范围、性质、保护目标、生态资源保护措施、重大建设项目布局、开发利用强度以及景区的功能结构、空间布局、游客容量等内容。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_02bf2fd9aeaf_9 : Rule := ⟨"大景区规划", "景区范围、性质、保护目标、生态资源保护措施、重大建设项目布局、开发利用强度以及景区的功能结构、空间布局、游客容量等内容"⟩
def included_02bf2fd9aeaf_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_02bf2fd9aeaf_9.term = .yes ∧
  r.description check_02bf2fd9aeaf_9.meaning = .yes
theorem rule_02bf2fd9aeaf_9 (r : Review) (h : included_02bf2fd9aeaf_9 r) :
    assess check_02bf2fd9aeaf_9 r = .conflict ↔ r.usage check_02bf2fd9aeaf_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_02bf2fd9aeaf_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_02bf2fd9aeaf_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
