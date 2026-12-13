import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十一条（节选）　重点督办建议分为省人大常委会主任会议督办建议和省人大代表跟踪督办建议。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_50fde4d989b9_41 : Rule := ⟨"重点督办建议", "省人大常委会主任会议督办建议和省人大代表跟踪督办建议"⟩
def included_50fde4d989b9_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_50fde4d989b9_41.term = .yes ∧
  r.description check_50fde4d989b9_41.meaning = .yes
theorem rule_50fde4d989b9_41 (r : Review) (h : included_50fde4d989b9_41 r) :
    assess check_50fde4d989b9_41 r = .conflict ↔ r.usage check_50fde4d989b9_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_50fde4d989b9_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_50fde4d989b9_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十二条（节选）　企业工会委员会是职工（代表）大会的工作机构，负责职工（代表）大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4217b32fbe9f_12 : Rule := ⟨"职工（代表）大会的工作机构", "企业工会委员会"⟩
def included_4217b32fbe9f_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4217b32fbe9f_12.term = .yes ∧
  r.description check_4217b32fbe9f_12.meaning = .yes
theorem rule_4217b32fbe9f_12 (r : Review) (h : included_4217b32fbe9f_12 r) :
    assess check_4217b32fbe9f_12 r = .conflict ↔ r.usage check_4217b32fbe9f_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4217b32fbe9f_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4217b32fbe9f_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第三条（节选）　供销合作社是以社员或者成员社为主体的集体所有制的合作经济组织，具有独立法人地位，以为农业、农村、农民提供综合服务为宗旨，依法享有独立进行经济、社会活动的自主权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8cb4a4378733_3 : Rule := ⟨"以社员或者成员社为主体的集体所有制的合作经济组织", "供销合作社"⟩
def included_8cb4a4378733_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8cb4a4378733_3.term = .yes ∧
  r.description check_8cb4a4378733_3.meaning = .yes
theorem rule_8cb4a4378733_3 (r : Review) (h : included_8cb4a4378733_3 r) :
    assess check_8cb4a4378733_3 r = .conflict ↔ r.usage check_8cb4a4378733_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8cb4a4378733_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8cb4a4378733_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第七条（节选）　供销合作社分为基层供销合作社和县以上供销合作社联合社。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8cb4a4378733_7 : Rule := ⟨"供销合作社", "基层供销合作社和县以上供销合作社联合社"⟩
def included_8cb4a4378733_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8cb4a4378733_7.term = .yes ∧
  r.description check_8cb4a4378733_7.meaning = .yes
theorem rule_8cb4a4378733_7 (r : Review) (h : included_8cb4a4378733_7 r) :
    assess check_8cb4a4378733_7 r = .conflict ↔ r.usage check_8cb4a4378733_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8cb4a4378733_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8cb4a4378733_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二条（节选）　公证机构是国家的司法证明机构，依法行使国家公证权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a9b8c7ab3dbf_2 : Rule := ⟨"国家的司法证明机构", "公证机构"⟩
def included_a9b8c7ab3dbf_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a9b8c7ab3dbf_2.term = .yes ∧
  r.description check_a9b8c7ab3dbf_2.meaning = .yes
theorem rule_a9b8c7ab3dbf_2 (r : Review) (h : included_a9b8c7ab3dbf_2 r) :
    assess check_a9b8c7ab3dbf_2 r = .conflict ↔ r.usage check_a9b8c7ab3dbf_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a9b8c7ab3dbf_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a9b8c7ab3dbf_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第五条（节选）　县级以上人民政府司法行政部门是本辖区公证工作的主管机关。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a9b8c7ab3dbf_5 : Rule := ⟨"本辖区公证工作的主管机关", "县级以上人民政府司法行政部门"⟩
def included_a9b8c7ab3dbf_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a9b8c7ab3dbf_5.term = .yes ∧
  r.description check_a9b8c7ab3dbf_5.meaning = .yes
theorem rule_a9b8c7ab3dbf_5 (r : Review) (h : included_a9b8c7ab3dbf_5 r) :
    assess check_a9b8c7ab3dbf_5 r = .conflict ↔ r.usage check_a9b8c7ab3dbf_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a9b8c7ab3dbf_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a9b8c7ab3dbf_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三条（节选）　工会是中国共产党领导的职工自愿结合的工人阶级群众组织，是中国共产党联系职工群众的桥梁和纽带，是社会主义国家政权的重要社会支柱，是职工利益的代表者和维护者。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_43176c0f8570_3 : Rule := ⟨"中国共产党领导的职工自愿结合的工人阶级群众组织", "工会"⟩
def included_43176c0f8570_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_43176c0f8570_3.term = .yes ∧
  r.description check_43176c0f8570_3.meaning = .yes
theorem rule_43176c0f8570_3 (r : Review) (h : included_43176c0f8570_3 r) :
    assess check_43176c0f8570_3 r = .conflict ↔ r.usage check_43176c0f8570_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_43176c0f8570_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_43176c0f8570_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第九条（节选）　林权类不动产登记类型包括首次登记、变更登记、转移登记、注销登记、更正登记、异议登记、预告登记、查封登记。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8c6fef6b2cdb_9 : Rule := ⟨"林权类不动产登记类型", "首次登记、变更登记、转移登记、注销登记、更正登记、异议登记、预告登记、查封登记"⟩
def included_8c6fef6b2cdb_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8c6fef6b2cdb_9.term = .yes ∧
  r.description check_8c6fef6b2cdb_9.meaning = .yes
theorem rule_8c6fef6b2cdb_9 (r : Review) (h : included_8c6fef6b2cdb_9 r) :
    assess check_8c6fef6b2cdb_9 r = .conflict ↔ r.usage check_8c6fef6b2cdb_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8c6fef6b2cdb_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8c6fef6b2cdb_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二条（节选）　科学技术协会（以下简称科协）是科技工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科技工作者的桥梁和纽带，是推动科学技术事业发展的重要力量，是国家创新体系的重要组成部分。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bd5939e331e1_2 : Rule := ⟨"科技工作者的群众组织", "科学技术协会（以下简称科协）"⟩
def included_bd5939e331e1_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bd5939e331e1_2.term = .yes ∧
  r.description check_bd5939e331e1_2.meaning = .yes
theorem rule_bd5939e331e1_2 (r : Review) (h : included_bd5939e331e1_2 r) :
    assess check_bd5939e331e1_2 r = .conflict ↔ r.usage check_bd5939e331e1_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bd5939e331e1_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bd5939e331e1_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十条（节选）　职业教育包括职业学校教育和职业培训。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9955a6bf07c3_10 : Rule := ⟨"职业教育", "职业学校教育和职业培训"⟩
def included_9955a6bf07c3_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9955a6bf07c3_10.term = .yes ∧
  r.description check_9955a6bf07c3_10.meaning = .yes
theorem rule_9955a6bf07c3_10 (r : Review) (h : included_9955a6bf07c3_10 r) :
    assess check_9955a6bf07c3_10 r = .conflict ↔ r.usage check_9955a6bf07c3_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9955a6bf07c3_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9955a6bf07c3_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五十五条（节选）　举办者、承办者是农村集体聚餐食品安全第一责任人，对其举办或者承办的农村集体聚餐食品安全负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fe71c29d6ed8_55 : Rule := ⟨"农村集体聚餐食品安全第一责任人", "举办者、承办者"⟩
def included_fe71c29d6ed8_55 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fe71c29d6ed8_55.term = .yes ∧
  r.description check_fe71c29d6ed8_55.meaning = .yes
theorem rule_fe71c29d6ed8_55 (r : Review) (h : included_fe71c29d6ed8_55 r) :
    assess check_fe71c29d6ed8_55 r = .conflict ↔ r.usage check_fe71c29d6ed8_55.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fe71c29d6ed8_55 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fe71c29d6ed8_55 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
