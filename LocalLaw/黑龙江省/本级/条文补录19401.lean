import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十九条（节选）　社会捐赠资金，包括境内外企业、团体和个人捐赠用于社会公益事业的货币、有价证券和实物。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b8b5bce993c6_19 : Rule := ⟨"社会捐赠资金", "境内外企业、团体和个人捐赠用于社会公益事业的货币、有价证券和实物"⟩
def included_b8b5bce993c6_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b8b5bce993c6_19.term = .yes ∧
  r.description check_b8b5bce993c6_19.meaning = .yes
theorem rule_b8b5bce993c6_19 (r : Review) (h : included_b8b5bce993c6_19 r) :
    assess check_b8b5bce993c6_19 r = .conflict ↔ r.usage check_b8b5bce993c6_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b8b5bce993c6_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b8b5bce993c6_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二条（节选）　电力设施建设包括电力设施的新建、改建和扩建；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6609f2a8cf6b_2 : Rule := ⟨"电力设施建设", "电力设施的新建、改建和扩建"⟩
def included_6609f2a8cf6b_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6609f2a8cf6b_2.term = .yes ∧
  r.description check_6609f2a8cf6b_2.meaning = .yes
theorem rule_6609f2a8cf6b_2 (r : Review) (h : included_6609f2a8cf6b_2 r) :
    assess check_6609f2a8cf6b_2 r = .conflict ↔ r.usage check_6609f2a8cf6b_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6609f2a8cf6b_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6609f2a8cf6b_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第三条（节选）　本条例所称电动车，包括电动自行车、电动摩托车、低速电动车。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_687c4032369b_3 : Rule := ⟨"电动车", "电动自行车、电动摩托车、低速电动车"⟩
def included_687c4032369b_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_687c4032369b_3.term = .yes ∧
  r.description check_687c4032369b_3.meaning = .yes
theorem rule_687c4032369b_3 (r : Review) (h : included_687c4032369b_3 r) :
    assess check_687c4032369b_3 r = .conflict ↔ r.usage check_687c4032369b_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_687c4032369b_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_687c4032369b_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第三十条（节选）　“与通航有关的设施”是指兴建与通航条件有关的闸坝、桥梁、码头、架空电线、水下电线、管道等拦河、跨河、临河建筑物和其他工程设施。
条内完整释义与用语一致性
-/
def check_05babb19b552_30 : Rule :=
  ⟨"“与通航有关的设施”", "兴建与通航条件有关的闸坝、桥梁、码头、架空电线、水下电线、管道等拦河、跨河、临河建筑物和其他工程设施"⟩
theorem rule_05babb19b552_30 (e : Review) :
    assess check_05babb19b552_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_05babb19b552_30.term = .yes ∧
      ((e.description check_05babb19b552_30.meaning = .yes ∧ e.usage check_05babb19b552_30.term = .no) ∨
       (e.description check_05babb19b552_30.meaning = .no ∧ e.usage check_05babb19b552_30.term = .yes)) :=
  conflict_iff check_05babb19b552_30 e
example : tests check_05babb19b552_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三条（节选）　本条例所称沙化土地，包括已经沙化的土地和具有明显沙化趋势的土地。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f772b2d3d01d_3 : Rule := ⟨"沙化土地", "已经沙化的土地和具有明显沙化趋势的土地"⟩
def included_f772b2d3d01d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f772b2d3d01d_3.term = .yes ∧
  r.description check_f772b2d3d01d_3.meaning = .yes
theorem rule_f772b2d3d01d_3 (r : Review) (h : included_f772b2d3d01d_3 r) :
    assess check_f772b2d3d01d_3 r = .conflict ↔ r.usage check_f772b2d3d01d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f772b2d3d01d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f772b2d3d01d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
