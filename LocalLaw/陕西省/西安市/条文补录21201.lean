import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十条（节选）　文物保护单位分为全国重点文物保护单位、省级文物保护单位和市、县级文物保护单位。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_01dfc3440344_10 : Rule := ⟨"文物保护单位", "全国重点文物保护单位、省级文物保护单位和市、县级文物保护单位"⟩
def included_01dfc3440344_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_01dfc3440344_10.term = .yes ∧
  r.description check_01dfc3440344_10.meaning = .yes
theorem rule_01dfc3440344_10 (r : Review) (h : included_01dfc3440344_10 r) :
    assess check_01dfc3440344_10 r = .conflict ↔ r.usage check_01dfc3440344_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_01dfc3440344_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_01dfc3440344_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第九条（节选）　职工代表大会是职工行使民主管理权利的机构，按照民主集中制原则履行职权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fbb1087d55a0_9 : Rule := ⟨"职工行使民主管理权利的机构", "职工代表大会"⟩
def included_fbb1087d55a0_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fbb1087d55a0_9.term = .yes ∧
  r.description check_fbb1087d55a0_9.meaning = .yes
theorem rule_fbb1087d55a0_9 (r : Review) (h : included_fbb1087d55a0_9 r) :
    assess check_fbb1087d55a0_9 r = .conflict ↔ r.usage check_fbb1087d55a0_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fbb1087d55a0_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fbb1087d55a0_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四条（节选）　西安住房公积金管理委员会是本市行政区域内住房公积金管理的决策机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_aa3fb0c3dd9d_4 : Rule := ⟨"本市行政区域内住房公积金管理的决策机构", "西安住房公积金管理委员会"⟩
def included_aa3fb0c3dd9d_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_aa3fb0c3dd9d_4.term = .yes ∧
  r.description check_aa3fb0c3dd9d_4.meaning = .yes
theorem rule_aa3fb0c3dd9d_4 (r : Review) (h : included_aa3fb0c3dd9d_4 r) :
    assess check_aa3fb0c3dd9d_4 r = .conflict ↔ r.usage check_aa3fb0c3dd9d_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_aa3fb0c3dd9d_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_aa3fb0c3dd9d_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第九条（节选）　城乡建设档案分为勘测规划档案、建设工程档案、文物古迹保护档案和建设基础资料档案。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9c186aef0df5_9 : Rule := ⟨"城乡建设档案", "勘测规划档案、建设工程档案、文物古迹保护档案和建设基础资料档案"⟩
def included_9c186aef0df5_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9c186aef0df5_9.term = .yes ∧
  r.description check_9c186aef0df5_9.meaning = .yes
theorem rule_9c186aef0df5_9 (r : Review) (h : included_9c186aef0df5_9 r) :
    assess check_9c186aef0df5_9 r = .conflict ↔ r.usage check_9c186aef0df5_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9c186aef0df5_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9c186aef0df5_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第五条（节选）　市档案主管部门是本市档案工作的主管部门。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_99e3e5a0c876_5 : Rule := ⟨"本市档案工作的主管部门", "市档案主管部门"⟩
def included_99e3e5a0c876_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_99e3e5a0c876_5.term = .yes ∧
  r.description check_99e3e5a0c876_5.meaning = .yes
theorem rule_99e3e5a0c876_5 (r : Review) (h : included_99e3e5a0c876_5 r) :
    assess check_99e3e5a0c876_5 r = .conflict ↔ r.usage check_99e3e5a0c876_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_99e3e5a0c876_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_99e3e5a0c876_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十六条（节选）　股份合作制企业股份按股东享受的权利分为普通股和优先股。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_76c98eb6d021_16 : Rule := ⟨"股份合作制企业股份按股东享受的权利", "普通股和优先股"⟩
def included_76c98eb6d021_16 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_76c98eb6d021_16.term = .yes ∧
  r.description check_76c98eb6d021_16.meaning = .yes
theorem rule_76c98eb6d021_16 (r : Review) (h : included_76c98eb6d021_16 r) :
    assess check_76c98eb6d021_16 r = .conflict ↔ r.usage check_76c98eb6d021_16.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_76c98eb6d021_16 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_76c98eb6d021_16 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
