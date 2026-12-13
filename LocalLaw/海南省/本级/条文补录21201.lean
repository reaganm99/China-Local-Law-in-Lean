import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第二条（节选）　乡镇人民代表大会是乡镇国家权力机关，由选民直接选举的乡镇人民代表大会代表组成。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3763467d367c_2 : Rule := ⟨"乡镇国家权力机关", "乡镇人民代表大会"⟩
def included_3763467d367c_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3763467d367c_2.term = .yes ∧
  r.description check_3763467d367c_2.meaning = .yes
theorem rule_3763467d367c_2 (r : Review) (h : included_3763467d367c_2 r) :
    assess check_3763467d367c_2 r = .conflict ↔ r.usage check_3763467d367c_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3763467d367c_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3763467d367c_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二条（节选）　本办法所称消费者，是指为物质、文化生活需要而购买、使用商品或者接受服务的单位和个人；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f748abf5ed92_2 : Rule := ⟨"本办法所称消费者", "为物质、文化生活需要而购买、使用商品或者接受服务的单位和个人"⟩
def included_f748abf5ed92_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f748abf5ed92_2.term = .yes ∧
  r.description check_f748abf5ed92_2.meaning = .yes
theorem rule_f748abf5ed92_2 (r : Review) (h : included_f748abf5ed92_2 r) :
    assess check_f748abf5ed92_2 r = .conflict ↔ r.usage check_f748abf5ed92_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f748abf5ed92_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f748abf5ed92_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十条（节选）　生态保护红线划分为自然保护地核心保护区和其他区域。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5b94af03ea2b_10 : Rule := ⟨"生态保护红线", "自然保护地核心保护区和其他区域"⟩
def included_5b94af03ea2b_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5b94af03ea2b_10.term = .yes ∧
  r.description check_5b94af03ea2b_10.meaning = .yes
theorem rule_5b94af03ea2b_10 (r : Review) (h : included_5b94af03ea2b_10 r) :
    assess check_5b94af03ea2b_10 r = .conflict ↔ r.usage check_5b94af03ea2b_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5b94af03ea2b_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5b94af03ea2b_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二条（节选）　科协是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6ad3129aa173_2 : Rule := ⟨"科学技术工作者的群众组织", "科协"⟩
def included_6ad3129aa173_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6ad3129aa173_2.term = .yes ∧
  r.description check_6ad3129aa173_2.meaning = .yes
theorem rule_6ad3129aa173_2 (r : Review) (h : included_6ad3129aa173_2 r) :
    assess check_6ad3129aa173_2 r = .conflict ↔ r.usage check_6ad3129aa173_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6ad3129aa173_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6ad3129aa173_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
