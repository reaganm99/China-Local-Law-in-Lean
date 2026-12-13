import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十一条（节选）　县域乡村建设规划包括县域乡村发展战略、目标、布局、规模，重要公共设施布局，乡村规划编制要求，乡村风貌和人居环境整治指引等内容。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0506156c8070_11 : Rule := ⟨"县域乡村建设规划", "县域乡村发展战略、目标、布局、规模，重要公共设施布局，乡村规划编制要求，乡村风貌和人居环境整治指引等内容"⟩
def included_0506156c8070_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0506156c8070_11.term = .yes ∧
  r.description check_0506156c8070_11.meaning = .yes
theorem rule_0506156c8070_11 (r : Review) (h : included_0506156c8070_11 r) :
    assess check_0506156c8070_11 r = .conflict ↔ r.usage check_0506156c8070_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0506156c8070_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0506156c8070_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十二条（节选）　乡总体规划包括乡村发展目标、村庄布局、规模等级、公共设施规划布局、历史文化保护发展要求，以及乡政府驻地的性质、功能分区、人口和建设用地规模与布局、公共设施专项规划与配套标准，近期建设项目安排、投资估算和规划实施建议等内容。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0506156c8070_12 : Rule := ⟨"乡总体规划", "乡村发展目标、村庄布局、规模等级、公共设施规划布局、历史文化保护发展要求，以及乡政府驻地的性质、功能分区、人口和建设用地规模与布局、公共设施专项规划与配套标准，近期建设项目安排、投资估算和规划实施建议等内容"⟩
def included_0506156c8070_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0506156c8070_12.term = .yes ∧
  r.description check_0506156c8070_12.meaning = .yes
theorem rule_0506156c8070_12 (r : Review) (h : included_0506156c8070_12 r) :
    assess check_0506156c8070_12 r = .conflict ↔ r.usage check_0506156c8070_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0506156c8070_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0506156c8070_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四条（节选）　本条例所称代表建议、批评和意见，包括代表和代表团在自治区人民代表大会会议期间书面向自治区人民代表大会提出的建议、批评和意见；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0dc394c97bb9_4 : Rule := ⟨"代表建议、批评和意见", "代表和代表团在自治区人民代表大会会议期间书面向自治区人民代表大会提出的建议、批评和意见"⟩
def included_0dc394c97bb9_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0dc394c97bb9_4.term = .yes ∧
  r.description check_0dc394c97bb9_4.meaning = .yes
theorem rule_0dc394c97bb9_4 (r : Review) (h : included_0dc394c97bb9_4 r) :
    assess check_0dc394c97bb9_4 r = .conflict ↔ r.usage check_0dc394c97bb9_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0dc394c97bb9_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0dc394c97bb9_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三条（节选）　银滩保护范围包括核心保护区和建设控制地带。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a758dd9a3a8e_3 : Rule := ⟨"银滩保护范围", "核心保护区和建设控制地带"⟩
def included_a758dd9a3a8e_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a758dd9a3a8e_3.term = .yes ∧
  r.description check_a758dd9a3a8e_3.meaning = .yes
theorem rule_a758dd9a3a8e_3 (r : Review) (h : included_a758dd9a3a8e_3 r) :
    assess check_a758dd9a3a8e_3 r = .conflict ↔ r.usage check_a758dd9a3a8e_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a758dd9a3a8e_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a758dd9a3a8e_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第八十六条（节选）　食品经营包括食品销售和餐饮服务。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_17b6ffb4d880_86 : Rule := ⟨"食品经营", "食品销售和餐饮服务"⟩
def included_17b6ffb4d880_86 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_17b6ffb4d880_86.term = .yes ∧
  r.description check_17b6ffb4d880_86.meaning = .yes
theorem rule_17b6ffb4d880_86 (r : Review) (h : included_17b6ffb4d880_86 r) :
    assess check_17b6ffb4d880_86 r = .conflict ↔ r.usage check_17b6ffb4d880_86.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_17b6ffb4d880_86 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_17b6ffb4d880_86 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
