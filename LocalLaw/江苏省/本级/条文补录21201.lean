import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第八条（节选）　风景区规划分为风景区总体规划和详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e5b45b057b67_8 : Rule := ⟨"风景区规", "风景区总体规划和详细规划"⟩
def included_e5b45b057b67_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e5b45b057b67_8.term = .yes ∧
  r.description check_e5b45b057b67_8.meaning = .yes
theorem rule_e5b45b057b67_8 (r : Review) (h : included_e5b45b057b67_8 r) :
    assess check_e5b45b057b67_8 r = .conflict ↔ r.usage check_e5b45b057b67_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e5b45b057b67_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e5b45b057b67_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三条（节选）　专门委员会是省人民代表大会的常设工作机构，依据有关法律、法规赋予的职责开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e2fabd448f96_3 : Rule := ⟨"省人民代表大会的常设工作机构", "专门委员会"⟩
def included_e2fabd448f96_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e2fabd448f96_3.term = .yes ∧
  r.description check_e2fabd448f96_3.meaning = .yes
theorem rule_e2fabd448f96_3 (r : Review) (h : included_e2fabd448f96_3 r) :
    assess check_e2fabd448f96_3 r = .conflict ↔ r.usage check_e2fabd448f96_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e2fabd448f96_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e2fabd448f96_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第五条（节选）　公证协会是公证业的自律性组织，依据章程开展活动，对协会会员的执业活动进行监督。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0b7b3c3720a4_5 : Rule := ⟨"公证业的自律性组织", "公证协会"⟩
def included_0b7b3c3720a4_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0b7b3c3720a4_5.term = .yes ∧
  r.description check_0b7b3c3720a4_5.meaning = .yes
theorem rule_0b7b3c3720a4_5 (r : Review) (h : included_0b7b3c3720a4_5 r) :
    assess check_0b7b3c3720a4_5 r = .conflict ↔ r.usage check_0b7b3c3720a4_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0b7b3c3720a4_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0b7b3c3720a4_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十条（节选）　大病医疗保险包括职工大病保险和城乡居民大病保险。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_270edf5e71bd_20 : Rule := ⟨"大病医疗保险", "职工大病保险和城乡居民大病保险"⟩
def included_270edf5e71bd_20 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_270edf5e71bd_20.term = .yes ∧
  r.description check_270edf5e71bd_20.meaning = .yes
theorem rule_270edf5e71bd_20 (r : Review) (h : included_270edf5e71bd_20 r) :
    assess check_270edf5e71bd_20 r = .conflict ↔ r.usage check_270edf5e71bd_20.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_270edf5e71bd_20 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_270edf5e71bd_20 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十七条（节选）　实际交付面积是指由有资质的房产测绘机构测绘，经房产管理部门审核的房屋建筑面积。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6f9de4c4238f_17 : Rule := ⟨"实际交付面积", "由有资质的房产测绘机构测绘，经房产管理部门审核的房屋建筑面积"⟩
def included_6f9de4c4238f_17 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6f9de4c4238f_17.term = .yes ∧
  r.description check_6f9de4c4238f_17.meaning = .yes
theorem rule_6f9de4c4238f_17 (r : Review) (h : included_6f9de4c4238f_17 r) :
    assess check_6f9de4c4238f_17 r = .conflict ↔ r.usage check_6f9de4c4238f_17.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6f9de4c4238f_17 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6f9de4c4238f_17 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第七条（节选）　太湖风景名胜区规划分为总体规划和详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7cb34833cf75_7 : Rule := ⟨"太湖风景名胜区规", "总体规划和详细规划"⟩
def included_7cb34833cf75_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7cb34833cf75_7.term = .yes ∧
  r.description check_7cb34833cf75_7.meaning = .yes
theorem rule_7cb34833cf75_7 (r : Review) (h : included_7cb34833cf75_7 r) :
    assess check_7cb34833cf75_7 r = .conflict ↔ r.usage check_7cb34833cf75_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7cb34833cf75_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7cb34833cf75_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第六条（节选）　特种设备生产、经营、使用单位是特种设备的安全责任主体，对其生产、经营、使用的特种设备安全负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0f7841316b79_6 : Rule := ⟨"特种设备的安全责任主体", "特种设备生产、经营、使用单位"⟩
def included_0f7841316b79_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0f7841316b79_6.term = .yes ∧
  r.description check_0f7841316b79_6.meaning = .yes
theorem rule_0f7841316b79_6 (r : Review) (h : included_0f7841316b79_6 r) :
    assess check_0f7841316b79_6 r = .conflict ↔ r.usage check_0f7841316b79_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0f7841316b79_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0f7841316b79_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二条（节选）　生态公益林分为国家级、省级、市级和县级生态公益林。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d0f5e6a79d4f_2 : Rule := ⟨"生态公益林", "国家级、省级、市级和县级生态公益林"⟩
def included_d0f5e6a79d4f_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d0f5e6a79d4f_2.term = .yes ∧
  r.description check_d0f5e6a79d4f_2.meaning = .yes
theorem rule_d0f5e6a79d4f_2 (r : Review) (h : included_d0f5e6a79d4f_2 r) :
    assess check_d0f5e6a79d4f_2 r = .conflict ↔ r.usage check_d0f5e6a79d4f_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d0f5e6a79d4f_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d0f5e6a79d4f_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第七条（节选）　风景名胜区规划分为总体规划和详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2f536304f663_7 : Rule := ⟨"风景名胜区规", "总体规划和详细规划"⟩
def included_2f536304f663_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2f536304f663_7.term = .yes ∧
  r.description check_2f536304f663_7.meaning = .yes
theorem rule_2f536304f663_7 (r : Review) (h : included_2f536304f663_7 r) :
    assess check_2f536304f663_7 r = .conflict ↔ r.usage check_2f536304f663_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2f536304f663_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2f536304f663_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第六十六条（节选）　本条例所指高速公路的公路用地，包括高速公路两侧边沟（截水沟、坡脚护坡道或者桥梁滴水线）至隔离栅或者公路用地界桩的区域；
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c88e4faede7c_66 : Rule := ⟨"本条例所指高速公路的公路用地", "高速公路两侧边沟（截水沟、坡脚护坡道或者桥梁滴水线）至隔离栅或者公路用地界桩的区域"⟩
def included_c88e4faede7c_66 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c88e4faede7c_66.term = .yes ∧
  r.description check_c88e4faede7c_66.meaning = .yes
theorem rule_c88e4faede7c_66 (r : Review) (h : included_c88e4faede7c_66 r) :
    assess check_c88e4faede7c_66 r = .conflict ↔ r.usage check_c88e4faede7c_66.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c88e4faede7c_66 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c88e4faede7c_66 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
