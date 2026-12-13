import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第二条（节选）　本条例所称代表建议、批评和意见，是指代表按照规定格式向省人民代表大会及其常务委员会书面提出的对本省各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9ec88050963a_2 : Rule := ⟨"本条例所称代表建议、批评和意见", "代表按照规定格式向省人民代表大会及其常务委员会书面提出的对本省各方面工作的建议、批评和意见"⟩
def included_9ec88050963a_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9ec88050963a_2.term = .yes ∧
  r.description check_9ec88050963a_2.meaning = .yes
theorem rule_9ec88050963a_2 (r : Review) (h : included_9ec88050963a_2 r) :
    assess check_9ec88050963a_2 r = .conflict ↔ r.usage check_9ec88050963a_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9ec88050963a_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9ec88050963a_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第十一条（节选）　企业、事业单位的法定代表人是公开管理工作的主要责任人。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ee18577bbcff_11 : Rule := ⟨"公开管理工作的主要责任人", "企业、事业单位的法定代表人"⟩
def included_ee18577bbcff_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ee18577bbcff_11.term = .yes ∧
  r.description check_ee18577bbcff_11.meaning = .yes
theorem rule_ee18577bbcff_11 (r : Review) (h : included_ee18577bbcff_11 r) :
    assess check_ee18577bbcff_11 r = .conflict ↔ r.usage check_ee18577bbcff_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ee18577bbcff_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ee18577bbcff_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第五条（节选）　县级以上人民政府营商环境建设监督部门（以下简称营商环境主管部门）是本行政区域优化营商环境工作的主管部门，负责组织实施本条例。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d525f3e32ae3_5 : Rule := ⟨"本行政区域优化营商环境工作的主管部门", "县级以上人民政府营商环境建设监督部门（以下简称营商环境主管部门）"⟩
def included_d525f3e32ae3_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d525f3e32ae3_5.term = .yes ∧
  r.description check_d525f3e32ae3_5.meaning = .yes
theorem rule_d525f3e32ae3_5 (r : Review) (h : included_d525f3e32ae3_5 r) :
    assess check_d525f3e32ae3_5 r = .conflict ↔ r.usage check_d525f3e32ae3_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d525f3e32ae3_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d525f3e32ae3_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第五条（节选）　内部审计协会是内部审计行业的非营利、自律性民间组织，依照章程为内部审计工作提供协调和服务，依法履行行业管理职能。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b8a8b0246b34_5 : Rule := ⟨"内部审计行业的非营利、自律性民间组织", "内部审计协会"⟩
def included_b8a8b0246b34_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b8a8b0246b34_5.term = .yes ∧
  r.description check_b8a8b0246b34_5.meaning = .yes
theorem rule_b8a8b0246b34_5 (r : Review) (h : included_b8a8b0246b34_5 r) :
    assess check_b8a8b0246b34_5 r = .conflict ↔ r.usage check_b8a8b0246b34_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b8a8b0246b34_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b8a8b0246b34_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十四条（节选）　农村集体经济组织成员大会是农村集体经济组织权力机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_dfdb2f762c2a_14 : Rule := ⟨"农村集体经济组织权力机构", "农村集体经济组织成员大会"⟩
def included_dfdb2f762c2a_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_dfdb2f762c2a_14.term = .yes ∧
  r.description check_dfdb2f762c2a_14.meaning = .yes
theorem rule_dfdb2f762c2a_14 (r : Review) (h : included_dfdb2f762c2a_14 r) :
    assess check_dfdb2f762c2a_14 r = .conflict ↔ r.usage check_dfdb2f762c2a_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_dfdb2f762c2a_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_dfdb2f762c2a_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十七条（节选）　县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_84ad85b43a94_47 : Rule := ⟨"代表执行代表职务的集体服务机构", "县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构"⟩
def included_84ad85b43a94_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_84ad85b43a94_47.term = .yes ∧
  r.description check_84ad85b43a94_47.meaning = .yes
theorem rule_84ad85b43a94_47 (r : Review) (h : included_84ad85b43a94_47 r) :
    assess check_84ad85b43a94_47 r = .conflict ↔ r.usage check_84ad85b43a94_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_84ad85b43a94_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_84ad85b43a94_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四条（节选）　省畜牧行政管理部门是全省奶业主管部门，负责组织实施本条例。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0256bb63654b_4 : Rule := ⟨"全省奶业主管部门", "省畜牧行政管理部门"⟩
def included_0256bb63654b_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0256bb63654b_4.term = .yes ∧
  r.description check_0256bb63654b_4.meaning = .yes
theorem rule_0256bb63654b_4 (r : Review) (h : included_0256bb63654b_4 r) :
    assess check_0256bb63654b_4 r = .conflict ↔ r.usage check_0256bb63654b_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0256bb63654b_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0256bb63654b_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第六条（节选）　各级人民政府财政部门是政府非税收入的主管部门，负责本级政府非税收入管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c6a58f4084db_6 : Rule := ⟨"政府非税收入的主管部门", "各级人民政府财政部门"⟩
def included_c6a58f4084db_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c6a58f4084db_6.term = .yes ∧
  r.description check_c6a58f4084db_6.meaning = .yes
theorem rule_c6a58f4084db_6 (r : Review) (h : included_c6a58f4084db_6 r) :
    assess check_c6a58f4084db_6 r = .conflict ↔ r.usage check_c6a58f4084db_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c6a58f4084db_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c6a58f4084db_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第四条（节选）　各级文物管理机构或文化管理部门是文物保护管理工作的主管部门，负责组织实施和监督执行本条例。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_68dcd8146f67_4 : Rule := ⟨"文物保护管理工作的主管部门", "各级文物管理机构或文化管理部门"⟩
def included_68dcd8146f67_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_68dcd8146f67_4.term = .yes ∧
  r.description check_68dcd8146f67_4.meaning = .yes
theorem rule_68dcd8146f67_4 (r : Review) (h : included_68dcd8146f67_4 r) :
    assess check_68dcd8146f67_4 r = .conflict ↔ r.usage check_68dcd8146f67_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_68dcd8146f67_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_68dcd8146f67_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第二条（节选）　所称的生产经营，是指专门从事屠宰、加工、制作、储运、销售清真食品的行为。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_08b29f66ad82_2 : Rule := ⟨"所称的生产经营", "专门从事屠宰、加工、制作、储运、销售清真食品的行为"⟩
def included_08b29f66ad82_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_08b29f66ad82_2.term = .yes ∧
  r.description check_08b29f66ad82_2.meaning = .yes
theorem rule_08b29f66ad82_2 (r : Review) (h : included_08b29f66ad82_2 r) :
    assess check_08b29f66ad82_2 r = .conflict ↔ r.usage check_08b29f66ad82_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_08b29f66ad82_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_08b29f66ad82_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第二条（节选）　科协是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c65493e8105c_2 : Rule := ⟨"科学技术工作者的群众组织", "科协"⟩
def included_c65493e8105c_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c65493e8105c_2.term = .yes ∧
  r.description check_c65493e8105c_2.meaning = .yes
theorem rule_c65493e8105c_2 (r : Review) (h : included_c65493e8105c_2 r) :
    assess check_c65493e8105c_2 r = .conflict ↔ r.usage check_c65493e8105c_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c65493e8105c_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c65493e8105c_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三条（节选）　本条例所称的野生药材是指在原生地天然生长和经人工培育后自然生长的药用植物；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_37a3203e9b91_3 : Rule := ⟨"本条例所称的野生药材", "在原生地天然生长和经人工培育后自然生长的药用植物"⟩
def included_37a3203e9b91_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_37a3203e9b91_3.term = .yes ∧
  r.description check_37a3203e9b91_3.meaning = .yes
theorem rule_37a3203e9b91_3 (r : Review) (h : included_37a3203e9b91_3 r) :
    assess check_37a3203e9b91_3 r = .conflict ↔ r.usage check_37a3203e9b91_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_37a3203e9b91_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_37a3203e9b91_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
