import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二条（节选）　乡、民族乡、镇人民代表大会是本级地方国家权力机关，由选民直接选举的人民代表大会代表组成，对人民负责，受人民监督。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6407868738d0_2 : Rule := ⟨"本级地方国家权力机关", "乡、民族乡、镇人民代表大会"⟩
def included_6407868738d0_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6407868738d0_2.term = .yes ∧
  r.description check_6407868738d0_2.meaning = .yes
theorem rule_6407868738d0_2 (r : Review) (h : included_6407868738d0_2 r) :
    assess check_6407868738d0_2 r = .conflict ↔ r.usage check_6407868738d0_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6407868738d0_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6407868738d0_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第七条（节选）　发展规划分为国民经济和社会发展总体规划、主体功能区规划、专项规划、区域规划、国民经济和社会发展年度计划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5d7268523e8a_7 : Rule := ⟨"发展规", "国民经济和社会发展总体规划、主体功能区规划、专项规划、区域规划、国民经济和社会发展年度计划"⟩
def included_5d7268523e8a_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5d7268523e8a_7.term = .yes ∧
  r.description check_5d7268523e8a_7.meaning = .yes
theorem rule_5d7268523e8a_7 (r : Review) (h : included_5d7268523e8a_7 r) :
    assess check_5d7268523e8a_7 r = .conflict ↔ r.usage check_5d7268523e8a_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5d7268523e8a_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5d7268523e8a_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六条（节选）　房屋权属登记，包括初始登记、转移登记、变更登记、他项权登记、注销登记、预告登记、异议登记、限制处分登记以及法律、法规规定的其他登记。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9305dbd0e8f0_6 : Rule := ⟨"房屋权属登记", "初始登记、转移登记、变更登记、他项权登记、注销登记、预告登记、异议登记、限制处分登记以及法律、法规规定的其他登记"⟩
def included_9305dbd0e8f0_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9305dbd0e8f0_6.term = .yes ∧
  r.description check_9305dbd0e8f0_6.meaning = .yes
theorem rule_9305dbd0e8f0_6 (r : Review) (h : included_9305dbd0e8f0_6 r) :
    assess check_9305dbd0e8f0_6 r = .conflict ↔ r.usage check_9305dbd0e8f0_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9305dbd0e8f0_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9305dbd0e8f0_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第六条（节选）　县级以上人民政府发展和改革部门是本行政区域的社会信用工作主管部门，负责本行政区域社会信用体系建设、综合协调和监督管理。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e1a22fb29741_6 : Rule := ⟨"本行政区域的社会信用工作主管部门", "县级以上人民政府发展和改革部门"⟩
def included_e1a22fb29741_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e1a22fb29741_6.term = .yes ∧
  r.description check_e1a22fb29741_6.meaning = .yes
theorem rule_e1a22fb29741_6 (r : Review) (h : included_e1a22fb29741_6 r) :
    assess check_e1a22fb29741_6 r = .conflict ↔ r.usage check_e1a22fb29741_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e1a22fb29741_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e1a22fb29741_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第三条（节选）　科协是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是国家创新体系的重要组成部分，是推动科学技术事业发展的重要力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ea2f880d44ee_3 : Rule := ⟨"科学技术工作者的群众组织", "科协"⟩
def included_ea2f880d44ee_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ea2f880d44ee_3.term = .yes ∧
  r.description check_ea2f880d44ee_3.meaning = .yes
theorem rule_ea2f880d44ee_3 (r : Review) (h : included_ea2f880d44ee_3 r) :
    assess check_ea2f880d44ee_3 r = .conflict ↔ r.usage check_ea2f880d44ee_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ea2f880d44ee_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ea2f880d44ee_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第六条（节选）　企业事业单位、社会组织工会委员会是职工代表大会的工作机构，负责职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f5bd4de48afe_6 : Rule := ⟨"职工代表大会的工作机构", "企业事业单位、社会组织工会委员会"⟩
def included_f5bd4de48afe_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f5bd4de48afe_6.term = .yes ∧
  r.description check_f5bd4de48afe_6.meaning = .yes
theorem rule_f5bd4de48afe_6 (r : Review) (h : included_f5bd4de48afe_6 r) :
    assess check_f5bd4de48afe_6 r = .conflict ↔ r.usage check_f5bd4de48afe_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f5bd4de48afe_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f5bd4de48afe_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第三条（节选）　企业工会是劳动者自愿结合的群众性组织，是会员和全体劳动者利益的代表，是中国工会的基层组织，接受上级工会的领导。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f13fb516ab1d_3 : Rule := ⟨"劳动者自愿结合的群众性组织", "企业工会"⟩
def included_f13fb516ab1d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f13fb516ab1d_3.term = .yes ∧
  r.description check_f13fb516ab1d_3.meaning = .yes
theorem rule_f13fb516ab1d_3 (r : Review) (h : included_f13fb516ab1d_3 r) :
    assess check_f13fb516ab1d_3 r = .conflict ↔ r.usage check_f13fb516ab1d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f13fb516ab1d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f13fb516ab1d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
