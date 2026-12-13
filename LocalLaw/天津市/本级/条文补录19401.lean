import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第七十二条（节选）　本条例所称政务服务事项，包括行政权力事项和公共服务事项。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f1fa9058ea0b_72 : Rule := ⟨"政务服务事项", "行政权力事项和公共服务事项"⟩
def included_f1fa9058ea0b_72 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f1fa9058ea0b_72.term = .yes ∧
  r.description check_f1fa9058ea0b_72.meaning = .yes
theorem rule_f1fa9058ea0b_72 (r : Review) (h : included_f1fa9058ea0b_72 r) :
    assess check_f1fa9058ea0b_72 r = .conflict ↔ r.usage check_f1fa9058ea0b_72.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f1fa9058ea0b_72 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f1fa9058ea0b_72 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第四十四条（节选）　本条例所称供热设施，包括共用供热设施和户内供热设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0ce0f903c0b2_44 : Rule := ⟨"供热设施", "共用供热设施和户内供热设施"⟩
def included_0ce0f903c0b2_44 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0ce0f903c0b2_44.term = .yes ∧
  r.description check_0ce0f903c0b2_44.meaning = .yes
theorem rule_0ce0f903c0b2_44 (r : Review) (h : included_0ce0f903c0b2_44 r) :
    assess check_0ce0f903c0b2_44 r = .conflict ↔ r.usage check_0ce0f903c0b2_44.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0ce0f903c0b2_44 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0ce0f903c0b2_44 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第三十一条（节选）　本条例所称用人单位，包括国家机关、企业、事业组织、社会团体、个体经济组织、民办非企业单位。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fdd56c4e47df_31 : Rule := ⟨"用人单位", "国家机关、企业、事业组织、社会团体、个体经济组织、民办非企业单位"⟩
def included_fdd56c4e47df_31 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fdd56c4e47df_31.term = .yes ∧
  r.description check_fdd56c4e47df_31.meaning = .yes
theorem rule_fdd56c4e47df_31 (r : Review) (h : included_fdd56c4e47df_31 r) :
    assess check_fdd56c4e47df_31 r = .conflict ↔ r.usage check_fdd56c4e47df_31.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fdd56c4e47df_31 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fdd56c4e47df_31 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二条（节选）　本条例所称学校安全，包括学校和学校组织校外活动中的学生和教职工生命健康安全、财产安全以及学校的正常教育教学秩序。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3812ede41d41_2 : Rule := ⟨"学校安全", "学校和学校组织校外活动中的学生和教职工生命健康安全、财产安全以及学校的正常教育教学秩序"⟩
def included_3812ede41d41_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3812ede41d41_2.term = .yes ∧
  r.description check_3812ede41d41_2.meaning = .yes
theorem rule_3812ede41d41_2 (r : Review) (h : included_3812ede41d41_2 r) :
    assess check_3812ede41d41_2 r = .conflict ↔ r.usage check_3812ede41d41_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3812ede41d41_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3812ede41d41_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三十七条（节选）　本条例所称“客运出租汽车”，包括巡游出租汽车、网络预约出租汽车以及其他服务方式的出租汽车。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1dfc1a041c05_37 : Rule := ⟨"“客运出租汽车”", "巡游出租汽车、网络预约出租汽车以及其他服务方式的出租汽车"⟩
def included_1dfc1a041c05_37 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1dfc1a041c05_37.term = .yes ∧
  r.description check_1dfc1a041c05_37.meaning = .yes
theorem rule_1dfc1a041c05_37 (r : Review) (h : included_1dfc1a041c05_37 r) :
    assess check_1dfc1a041c05_37 r = .conflict ↔ r.usage check_1dfc1a041c05_37.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1dfc1a041c05_37 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1dfc1a041c05_37 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五十八条（节选）　本条例所称施工单位包括施工总承包单位、专业承包单位和劳务分包单位。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a0e88c5e36be_58 : Rule := ⟨"施工单位", "施工总承包单位、专业承包单位和劳务分包单位"⟩
def included_a0e88c5e36be_58 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a0e88c5e36be_58.term = .yes ∧
  r.description check_a0e88c5e36be_58.meaning = .yes
theorem rule_a0e88c5e36be_58 (r : Review) (h : included_a0e88c5e36be_58 r) :
    assess check_a0e88c5e36be_58 r = .conflict ↔ r.usage check_a0e88c5e36be_58.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a0e88c5e36be_58 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a0e88c5e36be_58 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第三条（节选）　本条例所称管道包括管道及管道附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_90dd59f693af_3 : Rule := ⟨"管道", "管道及管道附属设施"⟩
def included_90dd59f693af_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_90dd59f693af_3.term = .yes ∧
  r.description check_90dd59f693af_3.meaning = .yes
theorem rule_90dd59f693af_3 (r : Review) (h : included_90dd59f693af_3 r) :
    assess check_90dd59f693af_3 r = .conflict ↔ r.usage check_90dd59f693af_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_90dd59f693af_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_90dd59f693af_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第四十条（节选）　本条例规定的野生动物栖息地，是指野生动物野外种群生息繁衍的重要区域。
条内完整释义与用语一致性
-/
def check_898ca07b41fa_40 : Rule :=
  ⟨"本条例规定的野生动物栖息地", "野生动物野外种群生息繁衍的重要区域"⟩
theorem rule_898ca07b41fa_40 (e : Review) :
    assess check_898ca07b41fa_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_898ca07b41fa_40.term = .yes ∧
      ((e.description check_898ca07b41fa_40.meaning = .yes ∧ e.usage check_898ca07b41fa_40.term = .no) ∨
       (e.description check_898ca07b41fa_40.meaning = .no ∧ e.usage check_898ca07b41fa_40.term = .yes)) :=
  conflict_iff check_898ca07b41fa_40 e
example : tests check_898ca07b41fa_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
