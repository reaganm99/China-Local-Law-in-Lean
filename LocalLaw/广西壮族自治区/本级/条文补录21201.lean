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
第十条（节选）　乡村规划分为县域乡村建设规划、乡规划和村庄规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0506156c8070_10 : Rule := ⟨"乡村规", "县域乡村建设规划、乡规划和村庄规划"⟩
def included_0506156c8070_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0506156c8070_10.term = .yes ∧
  r.description check_0506156c8070_10.meaning = .yes
theorem rule_0506156c8070_10 (r : Review) (h : included_0506156c8070_10 r) :
    assess check_0506156c8070_10 r = .conflict ↔ r.usage check_0506156c8070_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0506156c8070_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0506156c8070_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第四条（节选）　外商投资企业工会是外商投资企业职工自愿结合的工人阶级的群众组织，是中国工会的基层组织，是本企业职工合法权益的代表。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_56290dbb403d_4 : Rule := ⟨"外商投资企业职工自愿结合的工人阶级的群众组织", "外商投资企业工会"⟩
def included_56290dbb403d_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_56290dbb403d_4.term = .yes ∧
  r.description check_56290dbb403d_4.meaning = .yes
theorem rule_56290dbb403d_4 (r : Review) (h : included_56290dbb403d_4 r) :
    assess check_56290dbb403d_4 r = .conflict ↔ r.usage check_56290dbb403d_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_56290dbb403d_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_56290dbb403d_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十八条（节选）　扶贫开发项目的范围主要包括基础设施、产业发展、公共服务、能力建设、生态环境改善、村屯建设、教育发展等。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cc06983fe49c_48 : Rule := ⟨"扶贫开发项目的范围", "基础设施、产业发展、公共服务、能力建设、生态环境改善、村屯建设、教育发展等"⟩
def included_cc06983fe49c_48 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cc06983fe49c_48.term = .yes ∧
  r.description check_cc06983fe49c_48.meaning = .yes
theorem rule_cc06983fe49c_48 (r : Review) (h : included_cc06983fe49c_48 r) :
    assess check_cc06983fe49c_48 r = .conflict ↔ r.usage check_cc06983fe49c_48.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cc06983fe49c_48 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cc06983fe49c_48 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十四条（节选）　技术合同登记机构是自治区技术市场主管机关及受其委托开展技术合同认定登记工作的地、市、县技术市场主管机关和有关管理机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c787f8783220_24 : Rule := ⟨"自治区技术市场主管机关及受其委托开展技术合同认定登记工作的地、市、县技术市场主管机关和有关管理机构", "技术合同登记机构"⟩
def included_c787f8783220_24 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c787f8783220_24.term = .yes ∧
  r.description check_c787f8783220_24.meaning = .yes
theorem rule_c787f8783220_24 (r : Review) (h : included_c787f8783220_24 r) :
    assess check_c787f8783220_24 r = .conflict ↔ r.usage check_c787f8783220_24.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c787f8783220_24 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c787f8783220_24 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第九条（节选）　县级以上人民政府爱国卫生运动委员会（以下简称爱卫会）是同级人民政府的议事协调机构，负责领导、协调本行政区域内的爱国卫生工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ffdad61ffdf1_9 : Rule := ⟨"同级人民政府的议事协调机构", "县级以上人民政府爱国卫生运动委员会（以下简称爱卫会）"⟩
def included_ffdad61ffdf1_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ffdad61ffdf1_9.term = .yes ∧
  r.description check_ffdad61ffdf1_9.meaning = .yes
theorem rule_ffdad61ffdf1_9 (r : Review) (h : included_ffdad61ffdf1_9 r) :
    assess check_ffdad61ffdf1_9 r = .conflict ↔ r.usage check_ffdad61ffdf1_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ffdad61ffdf1_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ffdad61ffdf1_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第二条（节选）　科协是由科学技术工作者组成的社会团体，是党和政府联系科学技术工作者的桥梁和纽带，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bcadcf823a91_2 : Rule := ⟨"由科学技术工作者组成的社会团体", "科协"⟩
def included_bcadcf823a91_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bcadcf823a91_2.term = .yes ∧
  r.description check_bcadcf823a91_2.meaning = .yes
theorem rule_bcadcf823a91_2 (r : Review) (h : included_bcadcf823a91_2 r) :
    assess check_bcadcf823a91_2 r = .conflict ↔ r.usage check_bcadcf823a91_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bcadcf823a91_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bcadcf823a91_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
