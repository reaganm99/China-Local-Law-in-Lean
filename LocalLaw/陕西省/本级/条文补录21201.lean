import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二条（节选）　乡镇人民代表大会是本级地方国家权力机关。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3a51a5bc3d4f_2 : Rule := ⟨"本级地方国家权力机关", "乡镇人民代表大会"⟩
def included_3a51a5bc3d4f_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3a51a5bc3d4f_2.term = .yes ∧
  r.description check_3a51a5bc3d4f_2.meaning = .yes
theorem rule_3a51a5bc3d4f_2 (r : Review) (h : included_3a51a5bc3d4f_2 r) :
    assess check_3a51a5bc3d4f_2 r = .conflict ↔ r.usage check_3a51a5bc3d4f_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3a51a5bc3d4f_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3a51a5bc3d4f_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十二条（节选）　招标组织形式分为自行招标和委托招标。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cea0dbc5abea_22 : Rule := ⟨"招标组织形式", "自行招标和委托招标"⟩
def included_cea0dbc5abea_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cea0dbc5abea_22.term = .yes ∧
  r.description check_cea0dbc5abea_22.meaning = .yes
theorem rule_cea0dbc5abea_22 (r : Review) (h : included_cea0dbc5abea_22 r) :
    assess check_cea0dbc5abea_22 r = .conflict ↔ r.usage check_cea0dbc5abea_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cea0dbc5abea_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cea0dbc5abea_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第十二条（节选）　森林公园划分为国家级和省级两个等级。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_47c4715ba7f8_12 : Rule := ⟨"森林公园", "国家级和省级两个等级"⟩
def included_47c4715ba7f8_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_47c4715ba7f8_12.term = .yes ∧
  r.description check_47c4715ba7f8_12.meaning = .yes
theorem rule_47c4715ba7f8_12 (r : Review) (h : included_47c4715ba7f8_12 r) :
    assess check_47c4715ba7f8_12 r = .conflict ↔ r.usage check_47c4715ba7f8_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_47c4715ba7f8_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_47c4715ba7f8_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五十四条（节选）　消费者权益保护委员会是依法成立的对商品和服务进行社会监督的保护消费者合法权益的公益性社会组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_79513a30ca8f_54 : Rule := ⟨"依法成立的对商品和服务进行社会监督的保护消费者合法权益的公益性社会组织", "消费者权益保护委员会"⟩
def included_79513a30ca8f_54 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_79513a30ca8f_54.term = .yes ∧
  r.description check_79513a30ca8f_54.meaning = .yes
theorem rule_79513a30ca8f_54 (r : Review) (h : included_79513a30ca8f_54 r) :
    assess check_79513a30ca8f_54 r = .conflict ↔ r.usage check_79513a30ca8f_54.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_79513a30ca8f_54 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_79513a30ca8f_54 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第八条（节选）　爱卫会办公室是本级爱卫会的办事机构，设在同级人民政府卫生和计划生育行政部门，负责处理爱国卫生日常管理事务。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ac633ebc2004_8 : Rule := ⟨"本级爱卫会的办事机构", "爱卫会办公室"⟩
def included_ac633ebc2004_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ac633ebc2004_8.term = .yes ∧
  r.description check_ac633ebc2004_8.meaning = .yes
theorem rule_ac633ebc2004_8 (r : Review) (h : included_ac633ebc2004_8 r) :
    assess check_ac633ebc2004_8 r = .conflict ↔ r.usage check_ac633ebc2004_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ac633ebc2004_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ac633ebc2004_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三条（节选）　前款所称经营主体是指种养业大户、家庭农场和依法登记注册的农民专业合作社、企业（以下简称园区经营者）。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_959e08de7261_3 : Rule := ⟨"前款所称经营主体", "种养业大户、家庭农场和依法登记注册的农民专业合作社、企业（以下简称园区经营者）"⟩
def included_959e08de7261_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_959e08de7261_3.term = .yes ∧
  r.description check_959e08de7261_3.meaning = .yes
theorem rule_959e08de7261_3 (r : Review) (h : included_959e08de7261_3 r) :
    assess check_959e08de7261_3 r = .conflict ↔ r.usage check_959e08de7261_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_959e08de7261_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_959e08de7261_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
