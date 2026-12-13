import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第九条（节选）　三江并流遗产地规划分为总体规划、片区规划和详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_66a9e790836c_9 : Rule := ⟨"三江并流遗产地规", "总体规划、片区规划和详细规划"⟩
def included_66a9e790836c_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_66a9e790836c_9.term = .yes ∧
  r.description check_66a9e790836c_9.meaning = .yes
theorem rule_66a9e790836c_9 (r : Review) (h : included_66a9e790836c_9 r) :
    assess check_66a9e790836c_9 r = .conflict ↔ r.usage check_66a9e790836c_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_66a9e790836c_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_66a9e790836c_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第五条（节选）　县级以上人民政府人事行政部门是继续教育的主管部门，负责本行政区域继续教育事业的规划和管理。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8d91c83b2b61_5 : Rule := ⟨"继续教育的主管部门", "县级以上人民政府人事行政部门"⟩
def included_8d91c83b2b61_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8d91c83b2b61_5.term = .yes ∧
  r.description check_8d91c83b2b61_5.meaning = .yes
theorem rule_8d91c83b2b61_5 (r : Review) (h : included_8d91c83b2b61_5 r) :
    assess check_8d91c83b2b61_5 r = .conflict ↔ r.usage check_8d91c83b2b61_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8d91c83b2b61_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8d91c83b2b61_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第二条（节选）　本办法所称省人大常委会联系省人大代表，是指省人大常委会直接联系省人大代表；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_801d57c97d13_2 : Rule := ⟨"本办法所称省人大常委会联系省人大代表", "省人大常委会直接联系省人大代表"⟩
def included_801d57c97d13_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_801d57c97d13_2.term = .yes ∧
  r.description check_801d57c97d13_2.meaning = .yes
theorem rule_801d57c97d13_2 (r : Review) (h : included_801d57c97d13_2 r) :
    assess check_801d57c97d13_2 r = .conflict ↔ r.usage check_801d57c97d13_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_801d57c97d13_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_801d57c97d13_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二条（节选）　本条例所称历史文化名城、名镇、名村、名街，是指经国务院或者省人民政府批准公布的具有重大历史、科学、文化价值或者纪念意义的城市、镇、村、街区。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_de6d0d43c97f_2 : Rule := ⟨"本条例所称历史文化名城、名镇、名村、名街", "经国务院或者省人民政府批准公布的具有重大历史、科学、文化价值或者纪念意义的城市、镇、村、街区"⟩
def included_de6d0d43c97f_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_de6d0d43c97f_2.term = .yes ∧
  r.description check_de6d0d43c97f_2.meaning = .yes
theorem rule_de6d0d43c97f_2 (r : Review) (h : included_de6d0d43c97f_2 r) :
    assess check_de6d0d43c97f_2 r = .conflict ↔ r.usage check_de6d0d43c97f_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_de6d0d43c97f_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_de6d0d43c97f_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二条（节选）　居民委员会是城市居民自我管理、自我教育、自我服务的基层群众性自治组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ec663dc1983d_2 : Rule := ⟨"城市居民自我管理、自我教育、自我服务的基层群众性自治组织", "居民委员会"⟩
def included_ec663dc1983d_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ec663dc1983d_2.term = .yes ∧
  r.description check_ec663dc1983d_2.meaning = .yes
theorem rule_ec663dc1983d_2 (r : Review) (h : included_ec663dc1983d_2 r) :
    assess check_ec663dc1983d_2 r = .conflict ↔ r.usage check_ec663dc1983d_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ec663dc1983d_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ec663dc1983d_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四条（节选）　滇池分为外海和草海。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d6c95ee6fdca_4 : Rule := ⟨"滇池", "外海和草海"⟩
def included_d6c95ee6fdca_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d6c95ee6fdca_4.term = .yes ∧
  r.description check_d6c95ee6fdca_4.meaning = .yes
theorem rule_d6c95ee6fdca_4 (r : Review) (h : included_d6c95ee6fdca_4 r) :
    assess check_d6c95ee6fdca_4 r = .conflict ↔ r.usage check_d6c95ee6fdca_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d6c95ee6fdca_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d6c95ee6fdca_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第六条（节选）　牛栏江流域下游保护区划分为污染控制区和水源涵养区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2acda9c27ecf_6 : Rule := ⟨"牛栏江流域下游保护区", "污染控制区和水源涵养区"⟩
def included_2acda9c27ecf_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2acda9c27ecf_6.term = .yes ∧
  r.description check_2acda9c27ecf_6.meaning = .yes
theorem rule_2acda9c27ecf_6 (r : Review) (h : included_2acda9c27ecf_6 r) :
    assess check_2acda9c27ecf_6 r = .conflict ↔ r.usage check_2acda9c27ecf_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2acda9c27ecf_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2acda9c27ecf_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三条（节选）　县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，是党和政府在人道领域的助手和联系群众的桥梁纽带，在中国共产党的领导下，依照法律、法规和中国红十字会章程履行职责，根据实际工作需要配备专职工作人员。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_73c3d006b287_3 : Rule := ⟨"中国红十字会的地方组织", "县级以上红十字会"⟩
def included_73c3d006b287_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_73c3d006b287_3.term = .yes ∧
  r.description check_73c3d006b287_3.meaning = .yes
theorem rule_73c3d006b287_3 (r : Review) (h : included_73c3d006b287_3 r) :
    assess check_73c3d006b287_3 r = .conflict ↔ r.usage check_73c3d006b287_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_73c3d006b287_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_73c3d006b287_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第三条（节选）　职工代表大会是职工参与和行使民主管理权利的机构，按民主集中制原则行使职权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_70e25de10976_3 : Rule := ⟨"职工参与和行使民主管理权利的机构", "职工代表大会"⟩
def included_70e25de10976_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_70e25de10976_3.term = .yes ∧
  r.description check_70e25de10976_3.meaning = .yes
theorem rule_70e25de10976_3 (r : Review) (h : included_70e25de10976_3 r) :
    assess check_70e25de10976_3 r = .conflict ↔ r.usage check_70e25de10976_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_70e25de10976_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_70e25de10976_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第四条（节选）　企业、事业单位的工会是职工代表大会的工作机构，负责职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_70e25de10976_4 : Rule := ⟨"职工代表大会的工作机构", "企业、事业单位的工会"⟩
def included_70e25de10976_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_70e25de10976_4.term = .yes ∧
  r.description check_70e25de10976_4.meaning = .yes
theorem rule_70e25de10976_4 (r : Review) (h : included_70e25de10976_4 r) :
    assess check_70e25de10976_4 r = .conflict ↔ r.usage check_70e25de10976_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_70e25de10976_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_70e25de10976_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
