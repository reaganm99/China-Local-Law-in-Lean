import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第四条（节选）　常务委员会是省人民代表大会的常设机关，对省人民代表大会负责并报告工作，依法行使立法权、监督权、决定权、任免权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f3694bfb8133_4 : Rule := ⟨"省人民代表大会的常设机关", "常务委员会"⟩
def included_f3694bfb8133_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f3694bfb8133_4.term = .yes ∧
  r.description check_f3694bfb8133_4.meaning = .yes
theorem rule_f3694bfb8133_4 (r : Review) (h : included_f3694bfb8133_4 r) :
    assess check_f3694bfb8133_4 r = .conflict ↔ r.usage check_f3694bfb8133_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f3694bfb8133_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f3694bfb8133_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十六条（节选）　城镇集体、集体控股企业的职工代表大会是企业的权力机构，行使制定、修改企业章程，选举、罢免、聘用、解聘企业高级管理人员，决定企业经营管理的重大问题以及法律法规规定的其他职权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0137303619b7_16 : Rule := ⟨"企业的权力机构", "城镇集体、集体控股企业的职工代表大会"⟩
def included_0137303619b7_16 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0137303619b7_16.term = .yes ∧
  r.description check_0137303619b7_16.meaning = .yes
theorem rule_0137303619b7_16 (r : Review) (h : included_0137303619b7_16 r) :
    assess check_0137303619b7_16 r = .conflict ↔ r.usage check_0137303619b7_16.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0137303619b7_16 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0137303619b7_16 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第五条（节选）　企业职工职业技能竞赛分为企业内部竞赛和县级以上竞赛。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a2bb8f6914d8_5 : Rule := ⟨"企业职工职业技能竞赛", "企业内部竞赛和县级以上竞赛"⟩
def included_a2bb8f6914d8_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a2bb8f6914d8_5.term = .yes ∧
  r.description check_a2bb8f6914d8_5.meaning = .yes
theorem rule_a2bb8f6914d8_5 (r : Review) (h : included_a2bb8f6914d8_5 r) :
    assess check_a2bb8f6914d8_5 r = .conflict ↔ r.usage check_a2bb8f6914d8_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a2bb8f6914d8_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a2bb8f6914d8_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第三条（节选）　县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a338067dce67_3 : Rule := ⟨"中国红十字会的地方组织", "县级以上红十字会"⟩
def included_a338067dce67_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a338067dce67_3.term = .yes ∧
  r.description check_a338067dce67_3.meaning = .yes
theorem rule_a338067dce67_3 (r : Review) (h : included_a338067dce67_3 r) :
    assess check_a338067dce67_3 r = .conflict ↔ r.usage check_a338067dce67_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a338067dce67_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a338067dce67_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第九条（节选）　县级以上爱卫会办公室是同级爱卫会的办事机构，负责爱卫会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b40629d06a8d_9 : Rule := ⟨"同级爱卫会的办事机构", "县级以上爱卫会办公室"⟩
def included_b40629d06a8d_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b40629d06a8d_9.term = .yes ∧
  r.description check_b40629d06a8d_9.meaning = .yes
theorem rule_b40629d06a8d_9 (r : Review) (h : included_b40629d06a8d_9 r) :
    assess check_b40629d06a8d_9 r = .conflict ↔ r.usage check_b40629d06a8d_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b40629d06a8d_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b40629d06a8d_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四条（节选）　县级以上人民政府是本行政区域突发事件应对工作的行政领导机关，对本行政区域的突发事件应对工作负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1479882e7e1d_4 : Rule := ⟨"本行政区域突发事件应对工作的行政领导机关", "县级以上人民政府"⟩
def included_1479882e7e1d_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1479882e7e1d_4.term = .yes ∧
  r.description check_1479882e7e1d_4.meaning = .yes
theorem rule_1479882e7e1d_4 (r : Review) (h : included_1479882e7e1d_4 r) :
    assess check_1479882e7e1d_4 r = .conflict ↔ r.usage check_1479882e7e1d_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1479882e7e1d_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1479882e7e1d_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
