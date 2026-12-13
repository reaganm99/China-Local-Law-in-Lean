import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二条（节选）　乡镇人民代表大会是基层地方国家权力机关，由选民直接选举的代表组成，为人民服务，对人民负责，受人民监督。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f76d631a3164_2 : Rule := ⟨"基层地方国家权力机关", "乡镇人民代表大会"⟩
def included_f76d631a3164_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f76d631a3164_2.term = .yes ∧
  r.description check_f76d631a3164_2.meaning = .yes
theorem rule_f76d631a3164_2 (r : Review) (h : included_f76d631a3164_2 r) :
    assess check_f76d631a3164_2 r = .conflict ↔ r.usage check_f76d631a3164_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f76d631a3164_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f76d631a3164_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第五条（节选）　企业工会组织是职工代表大会的工作机构，负责职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fcd91a0acfee_5 : Rule := ⟨"职工代表大会的工作机构", "企业工会组织"⟩
def included_fcd91a0acfee_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fcd91a0acfee_5.term = .yes ∧
  r.description check_fcd91a0acfee_5.meaning = .yes
theorem rule_fcd91a0acfee_5 (r : Review) (h : included_fcd91a0acfee_5 r) :
    assess check_fcd91a0acfee_5 r = .conflict ↔ r.usage check_fcd91a0acfee_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fcd91a0acfee_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fcd91a0acfee_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第十条（节选）　历史文化名城分为国家历史文化名城和省历史文化名城。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0e7762a63ea7_10 : Rule := ⟨"历史文化名城", "国家历史文化名城和省历史文化名城"⟩
def included_0e7762a63ea7_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0e7762a63ea7_10.term = .yes ∧
  r.description check_0e7762a63ea7_10.meaning = .yes
theorem rule_0e7762a63ea7_10 (r : Review) (h : included_0e7762a63ea7_10 r) :
    assess check_0e7762a63ea7_10 r = .conflict ↔ r.usage check_0e7762a63ea7_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0e7762a63ea7_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0e7762a63ea7_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十二条（节选）　台儿庄古城划分为古城核心区、功能配套区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8da92f8a6530_12 : Rule := ⟨"台儿庄古城", "古城核心区、功能配套区"⟩
def included_8da92f8a6530_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8da92f8a6530_12.term = .yes ∧
  r.description check_8da92f8a6530_12.meaning = .yes
theorem rule_8da92f8a6530_12 (r : Review) (h : included_8da92f8a6530_12 r) :
    assess check_8da92f8a6530_12 r = .conflict ↔ r.usage check_8da92f8a6530_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8da92f8a6530_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8da92f8a6530_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十九条（节选）　县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_23bea56af515_49 : Rule := ⟨"代表执行代表职务的集体服务机构", "县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构"⟩
def included_23bea56af515_49 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_23bea56af515_49.term = .yes ∧
  r.description check_23bea56af515_49.meaning = .yes
theorem rule_23bea56af515_49 (r : Review) (h : included_23bea56af515_49 r) :
    assess check_23bea56af515_49 r = .conflict ↔ r.usage check_23bea56af515_49.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_23bea56af515_49 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_23bea56af515_49 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十条（节选）　文物保护单位分为全国重点文物保护单位、省级文物保护单位、设区的市级文物保护单位和县级文物保护单位。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bf4fbe9dcf81_10 : Rule := ⟨"文物保护单位", "全国重点文物保护单位、省级文物保护单位、设区的市级文物保护单位和县级文物保护单位"⟩
def included_bf4fbe9dcf81_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bf4fbe9dcf81_10.term = .yes ∧
  r.description check_bf4fbe9dcf81_10.meaning = .yes
theorem rule_bf4fbe9dcf81_10 (r : Review) (h : included_bf4fbe9dcf81_10 r) :
    assess check_bf4fbe9dcf81_10 r = .conflict ↔ r.usage check_bf4fbe9dcf81_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bf4fbe9dcf81_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bf4fbe9dcf81_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第六条（节选）　卫生行政部门是爱国卫生工作的主管部门。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ed99be269c28_6 : Rule := ⟨"爱国卫生工作的主管部门", "卫生行政部门"⟩
def included_ed99be269c28_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ed99be269c28_6.term = .yes ∧
  r.description check_ed99be269c28_6.meaning = .yes
theorem rule_ed99be269c28_6 (r : Review) (h : included_ed99be269c28_6 r) :
    assess check_ed99be269c28_6 r = .conflict ↔ r.usage check_ed99be269c28_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ed99be269c28_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ed99be269c28_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第三条（节选）　科学技术协会是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是推动科学技术事业发展的重要力量，是国家创新体系的重要组成部分。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cdb8732df41e_3 : Rule := ⟨"科学技术工作者的群众组织", "科学技术协会"⟩
def included_cdb8732df41e_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cdb8732df41e_3.term = .yes ∧
  r.description check_cdb8732df41e_3.meaning = .yes
theorem rule_cdb8732df41e_3 (r : Review) (h : included_cdb8732df41e_3 r) :
    assess check_cdb8732df41e_3 r = .conflict ↔ r.usage check_cdb8732df41e_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cdb8732df41e_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cdb8732df41e_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三条（节选）　红十字会是中国共产党领导下的群团组织，是党和政府在人道领域的助手和联系群众的桥梁纽带，依照法律法规和中国红十字会章程独立自主开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4a2b9f1a077d_3 : Rule := ⟨"中国共产党领导下的群团组织", "红十字会"⟩
def included_4a2b9f1a077d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4a2b9f1a077d_3.term = .yes ∧
  r.description check_4a2b9f1a077d_3.meaning = .yes
theorem rule_4a2b9f1a077d_3 (r : Review) (h : included_4a2b9f1a077d_3 r) :
    assess check_4a2b9f1a077d_3 r = .conflict ↔ r.usage check_4a2b9f1a077d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4a2b9f1a077d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4a2b9f1a077d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十二条（节选）　职业教育包括职业学校教育和职业培训。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e10d17b81038_12 : Rule := ⟨"职业教育", "职业学校教育和职业培训"⟩
def included_e10d17b81038_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e10d17b81038_12.term = .yes ∧
  r.description check_e10d17b81038_12.meaning = .yes
theorem rule_e10d17b81038_12 (r : Review) (h : included_e10d17b81038_12 r) :
    assess check_e10d17b81038_12 r = .conflict ↔ r.usage check_e10d17b81038_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e10d17b81038_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e10d17b81038_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
