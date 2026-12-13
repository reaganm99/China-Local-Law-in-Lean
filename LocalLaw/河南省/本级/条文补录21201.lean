import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第二条（节选）　专门委员会是省人民代表大会的常设机构，受省人民代表大会领导；
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5030e1fb82bc_2 : Rule := ⟨"省人民代表大会的常设机构", "专门委员会"⟩
def included_5030e1fb82bc_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5030e1fb82bc_2.term = .yes ∧
  r.description check_5030e1fb82bc_2.meaning = .yes
theorem rule_5030e1fb82bc_2 (r : Review) (h : included_5030e1fb82bc_2 r) :
    assess check_5030e1fb82bc_2 r = .conflict ↔ r.usage check_5030e1fb82bc_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5030e1fb82bc_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5030e1fb82bc_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二条（节选）　本办法所称代表建议、批评和意见，是指代表依法向省人民代表大会及其常务委员会书面提出的对本省各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_399f28a2a29b_2 : Rule := ⟨"本办法所称代表建议、批评和意见", "代表依法向省人民代表大会及其常务委员会书面提出的对本省各方面工作的建议、批评和意见"⟩
def included_399f28a2a29b_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_399f28a2a29b_2.term = .yes ∧
  r.description check_399f28a2a29b_2.meaning = .yes
theorem rule_399f28a2a29b_2 (r : Review) (h : included_399f28a2a29b_2 r) :
    assess check_399f28a2a29b_2 r = .conflict ↔ r.usage check_399f28a2a29b_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_399f28a2a29b_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_399f28a2a29b_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第二条（节选）　济源示范区人大工委是省人大常委会派出工作机构，在省人大常委会领导下开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c4b9f16e0b73_2 : Rule := ⟨"省人大常委会派出工作机构", "济源示范区人大工委"⟩
def included_c4b9f16e0b73_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c4b9f16e0b73_2.term = .yes ∧
  r.description check_c4b9f16e0b73_2.meaning = .yes
theorem rule_c4b9f16e0b73_2 (r : Review) (h : included_c4b9f16e0b73_2 r) :
    assess check_c4b9f16e0b73_2 r = .conflict ↔ r.usage check_c4b9f16e0b73_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c4b9f16e0b73_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c4b9f16e0b73_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第二条（节选）　本守则所称常委会组成人员，是指常委会主任、副主任、秘书长和委员。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f5dfc67c0671_2 : Rule := ⟨"本守则所称常委会组成人员", "常委会主任、副主任、秘书长和委员"⟩
def included_f5dfc67c0671_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f5dfc67c0671_2.term = .yes ∧
  r.description check_f5dfc67c0671_2.meaning = .yes
theorem rule_f5dfc67c0671_2 (r : Review) (h : included_f5dfc67c0671_2 r) :
    assess check_f5dfc67c0671_2 r = .conflict ↔ r.usage check_f5dfc67c0671_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f5dfc67c0671_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f5dfc67c0671_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第六条（节选）　县级以上人民政府物价管理部门是价格监督检查的主管部门，其价格监督检查机构依法行使价格监督检查和处理价格违法行为的职权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_36cc2c82e290_6 : Rule := ⟨"价格监督检查的主管部门", "县级以上人民政府物价管理部门"⟩
def included_36cc2c82e290_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_36cc2c82e290_6.term = .yes ∧
  r.description check_36cc2c82e290_6.meaning = .yes
theorem rule_36cc2c82e290_6 (r : Review) (h : included_36cc2c82e290_6 r) :
    assess check_36cc2c82e290_6 r = .conflict ↔ r.usage check_36cc2c82e290_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_36cc2c82e290_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_36cc2c82e290_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第六条（节选）　供销合作社包括基层供销合作社和供销合作社联合社。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c61d383ebe2d_6 : Rule := ⟨"供销合作社", "基层供销合作社和供销合作社联合社"⟩
def included_c61d383ebe2d_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c61d383ebe2d_6.term = .yes ∧
  r.description check_c61d383ebe2d_6.meaning = .yes
theorem rule_c61d383ebe2d_6 (r : Review) (h : included_c61d383ebe2d_6 r) :
    assess check_c61d383ebe2d_6 r = .conflict ↔ r.usage check_c61d383ebe2d_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c61d383ebe2d_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c61d383ebe2d_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十四条（节选）　供销合作社理事会是社员（代表）大会闭会期间的执行机构，对本社社员（代表）大会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c61d383ebe2d_14 : Rule := ⟨"社员（代表）大会闭会期间的执行机构", "供销合作社理事会"⟩
def included_c61d383ebe2d_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c61d383ebe2d_14.term = .yes ∧
  r.description check_c61d383ebe2d_14.meaning = .yes
theorem rule_c61d383ebe2d_14 (r : Review) (h : included_c61d383ebe2d_14 r) :
    assess check_c61d383ebe2d_14 r = .conflict ↔ r.usage check_c61d383ebe2d_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c61d383ebe2d_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c61d383ebe2d_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三十二条（节选）　土壤污染风险管控和修复，包括土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e299141fd178_32 : Rule := ⟨"土壤污染风险管控和修复", "土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动"⟩
def included_e299141fd178_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e299141fd178_32.term = .yes ∧
  r.description check_e299141fd178_32.meaning = .yes
theorem rule_e299141fd178_32 (r : Review) (h : included_e299141fd178_32 r) :
    assess check_e299141fd178_32 r = .conflict ↔ r.usage check_e299141fd178_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e299141fd178_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e299141fd178_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十一条（节选）　县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f1c7849e8b92_41 : Rule := ⟨"代表执行代表职务的集体服务机构", "县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构"⟩
def included_f1c7849e8b92_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f1c7849e8b92_41.term = .yes ∧
  r.description check_f1c7849e8b92_41.meaning = .yes
theorem rule_f1c7849e8b92_41 (r : Review) (h : included_f1c7849e8b92_41 r) :
    assess check_f1c7849e8b92_41 r = .conflict ↔ r.usage check_f1c7849e8b92_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f1c7849e8b92_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f1c7849e8b92_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第五条（节选）　县级以上人民政府农业、畜牧行政主管部门是农产品质量安全监督管理部门，按照职责分工负责本行政区域内农产品质量安全的监督管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b94ffa642ef2_5 : Rule := ⟨"农产品质量安全监督管理部门", "县级以上人民政府农业、畜牧行政主管部门"⟩
def included_b94ffa642ef2_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b94ffa642ef2_5.term = .yes ∧
  r.description check_b94ffa642ef2_5.meaning = .yes
theorem rule_b94ffa642ef2_5 (r : Review) (h : included_b94ffa642ef2_5 r) :
    assess check_b94ffa642ef2_5 r = .conflict ↔ r.usage check_b94ffa642ef2_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b94ffa642ef2_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b94ffa642ef2_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第七条（节选）　开发区管理机构是地方人民政府的派出机关，依据法律、法规、规章的授权和省、设区的市人民政府赋权清单，行使权力、承担责任。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1674a4dea68b_7 : Rule := ⟨"地方人民政府的派出机关", "开发区管理机构"⟩
def included_1674a4dea68b_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1674a4dea68b_7.term = .yes ∧
  r.description check_1674a4dea68b_7.meaning = .yes
theorem rule_1674a4dea68b_7 (r : Review) (h : included_1674a4dea68b_7 r) :
    assess check_1674a4dea68b_7 r = .conflict ↔ r.usage check_1674a4dea68b_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1674a4dea68b_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1674a4dea68b_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十条（节选）　扶贫项目主要包括基础设施建设、产业发展、金融支持、就业扶持、易地扶贫搬迁、教育发展、医疗保障、文化建设、科技支撑、生态环境改善等。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_67d22869f36d_40 : Rule := ⟨"扶贫项目", "基础设施建设、产业发展、金融支持、就业扶持、易地扶贫搬迁、教育发展、医疗保障、文化建设、科技支撑、生态环境改善等"⟩
def included_67d22869f36d_40 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_67d22869f36d_40.term = .yes ∧
  r.description check_67d22869f36d_40.meaning = .yes
theorem rule_67d22869f36d_40 (r : Review) (h : included_67d22869f36d_40 r) :
    assess check_67d22869f36d_40 r = .conflict ↔ r.usage check_67d22869f36d_40.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_67d22869f36d_40 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_67d22869f36d_40 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第五条（节选）　县级以上人民政府的科学技术行政主管部门是技术市场的归口管理部门，负责本行政区域内的技术市场管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d08c58887238_5 : Rule := ⟨"技术市场的归口管理部门", "县级以上人民政府的科学技术行政主管部门"⟩
def included_d08c58887238_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d08c58887238_5.term = .yes ∧
  r.description check_d08c58887238_5.meaning = .yes
theorem rule_d08c58887238_5 (r : Review) (h : included_d08c58887238_5 r) :
    assess check_d08c58887238_5 r = .conflict ↔ r.usage check_d08c58887238_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d08c58887238_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d08c58887238_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第二十四条（节选）　煤矿企业是煤矿安全生产的责任主体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8ea8d7d183af_24 : Rule := ⟨"煤矿安全生产的责任主体", "煤矿企业"⟩
def included_8ea8d7d183af_24 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8ea8d7d183af_24.term = .yes ∧
  r.description check_8ea8d7d183af_24.meaning = .yes
theorem rule_8ea8d7d183af_24 (r : Review) (h : included_8ea8d7d183af_24 r) :
    assess check_8ea8d7d183af_24 r = .conflict ↔ r.usage check_8ea8d7d183af_24.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8ea8d7d183af_24 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8ea8d7d183af_24 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四条（节选）　各级科学技术行政部门是同级人民政府科学技术工作的综合管理部门，负责本行政区域内科学技术工作的宏观管理和统筹协调。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5f8c0b41b568_4 : Rule := ⟨"同级人民政府科学技术工作的综合管理部门", "各级科学技术行政部门"⟩
def included_5f8c0b41b568_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5f8c0b41b568_4.term = .yes ∧
  r.description check_5f8c0b41b568_4.meaning = .yes
theorem rule_5f8c0b41b568_4 (r : Review) (h : included_5f8c0b41b568_4 r) :
    assess check_5f8c0b41b568_4 r = .conflict ↔ r.usage check_5f8c0b41b568_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5f8c0b41b568_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5f8c0b41b568_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十一条（节选）　理事会是河南省科学院的最高决策机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_beedab703199_11 : Rule := ⟨"河南省科学院的最高决策机构", "理事会"⟩
def included_beedab703199_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_beedab703199_11.term = .yes ∧
  r.description check_beedab703199_11.meaning = .yes
theorem rule_beedab703199_11 (r : Review) (h : included_beedab703199_11 r) :
    assess check_beedab703199_11 r = .conflict ↔ r.usage check_beedab703199_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_beedab703199_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_beedab703199_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第六条（节选）　省、省辖市、县（市、区）黄河河务部门是本行政区域内黄河工程的主管机构，行使黄河水行政主管部门的职责，根据分级管理的原则，依法统一管理黄河河道和黄河工程。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c05832e41427_6 : Rule := ⟨"本行政区域内黄河工程的主管机构", "省、省辖市、县（市、区）黄河河务部门"⟩
def included_c05832e41427_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c05832e41427_6.term = .yes ∧
  r.description check_c05832e41427_6.meaning = .yes
theorem rule_c05832e41427_6 (r : Review) (h : included_c05832e41427_6 r) :
    assess check_c05832e41427_6 r = .conflict ↔ r.usage check_c05832e41427_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c05832e41427_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c05832e41427_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
