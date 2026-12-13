import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十九条（节选）　重大行政决策法定程序包括公众参与、专家论证、风险评估、合法性审查和集体讨论决定等环节。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d6ee9170b8fc_19 : Rule := ⟨"重大行政决策法定程序", "公众参与、专家论证、风险评估、合法性审查和集体讨论决定等环节"⟩
def included_d6ee9170b8fc_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d6ee9170b8fc_19.term = .yes ∧
  r.description check_d6ee9170b8fc_19.meaning = .yes
theorem rule_d6ee9170b8fc_19 (r : Review) (h : included_d6ee9170b8fc_19 r) :
    assess check_d6ee9170b8fc_19 r = .conflict ↔ r.usage check_d6ee9170b8fc_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d6ee9170b8fc_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d6ee9170b8fc_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十八条（节选）　本条例所称生猪产品经营者，包括生猪产品批发者、生猪产品零售者以及销售生猪产品的超市经营者。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_03f283a6cda7_48 : Rule := ⟨"生猪产品经营者", "生猪产品批发者、生猪产品零售者以及销售生猪产品的超市经营者"⟩
def included_03f283a6cda7_48 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_03f283a6cda7_48.term = .yes ∧
  r.description check_03f283a6cda7_48.meaning = .yes
theorem rule_03f283a6cda7_48 (r : Review) (h : included_03f283a6cda7_48 r) :
    assess check_03f283a6cda7_48 r = .conflict ↔ r.usage check_03f283a6cda7_48.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_03f283a6cda7_48 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_03f283a6cda7_48 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第二条（节选）　本条例所称职业教育包括中等职业学校（含技工学校）和高等职业学校（含纳入高等职业学校序列的技师学院）开展的使受教育者具备从事某种职业或者实现职业发展所需职业道德、科学文化与专业知识、技术技能等职业综合素质和行动能力的教育。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3b41dc34f9c9_2 : Rule := ⟨"职业教育", "中等职业学校（含技工学校）和高等职业学校（含纳入高等职业学校序列的技师学院）开展的使受教育者具备从事某种职业或者实现职业发展所需职业道德、科学文化与专业知识、技术技能等职业综合素质和行动能力的教育"⟩
def included_3b41dc34f9c9_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3b41dc34f9c9_2.term = .yes ∧
  r.description check_3b41dc34f9c9_2.meaning = .yes
theorem rule_3b41dc34f9c9_2 (r : Review) (h : included_3b41dc34f9c9_2 r) :
    assess check_3b41dc34f9c9_2 r = .conflict ↔ r.usage check_3b41dc34f9c9_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3b41dc34f9c9_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3b41dc34f9c9_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
