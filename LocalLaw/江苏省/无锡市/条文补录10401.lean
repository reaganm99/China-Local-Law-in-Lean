import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十六条（节选）　鼓励国家机关、企业事业单位、人民团体和其他社会组织以及见义勇为人员所在单位对见义勇为人员予以奖励。
工作措施与目标分列核对
-/
def check_58f8394d5e5b_26 : Rule :=
  ⟨"", ["鼓励"], "国家机关、企业事业单位、人民团体和其他社会组织以及见义勇为人员所在单位对见义勇为人员予以奖励"⟩
theorem rule_58f8394d5e5b_26 (e : Evidence) (f : String → Fact) :
    ((review check_58f8394d5e5b_26 e).1 = .recorded ↔
      check_58f8394d5e5b_26.verbs ≠ [] ∧ e.scope check_58f8394d5e5b_26.context = .yes ∧
      e.sameSubject check_58f8394d5e5b_26.subject = .yes ∧
      ∀ v ∈ check_58f8394d5e5b_26.verbs, e.measure v check_58f8394d5e5b_26.subject = .yes) ∧
    review check_58f8394d5e5b_26 {e with outcome := f} = ((review check_58f8394d5e5b_26 e).1, f check_58f8394d5e5b_26.subject) :=
  ⟨recorded_iff check_58f8394d5e5b_26 e, outcome_independent check_58f8394d5e5b_26 e f⟩
example : tests check_58f8394d5e5b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十五条（节选）　鼓励和推进建筑信息模型、大数据、物联网等信息化技术在勘察、设计、施工和运营维护全过程的应用集成，实现工程建设项目数据共享和信息化管理。
两项措施逐项核对
-/
def check_baea46f1855e_25 : Rule :=
  ⟨"", ["鼓励", "推进"], "建筑信息模型、大数据、物联网等信息化技术在勘察、设计、施工和运营维护全过程的应用集成，实现工程建设项目数据共享和信息化管理"⟩
theorem rule_baea46f1855e_25 (e : Evidence) (f : String → Fact) :
    ((review check_baea46f1855e_25 e).1 = .recorded ↔
      check_baea46f1855e_25.verbs ≠ [] ∧ e.scope check_baea46f1855e_25.context = .yes ∧
      e.sameSubject check_baea46f1855e_25.subject = .yes ∧
      ∀ v ∈ check_baea46f1855e_25.verbs, e.measure v check_baea46f1855e_25.subject = .yes) ∧
    review check_baea46f1855e_25 {e with outcome := f} = ((review check_baea46f1855e_25 e).1, f check_baea46f1855e_25.subject) :=
  ⟨recorded_iff check_baea46f1855e_25 e, outcome_independent check_baea46f1855e_25 e f⟩
example : tests check_baea46f1855e_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十二条（节选）　市人民政府引导、推动设立旅游产业基金，支持符合无锡旅游业发展的旅游项目、产品开发和旅游基础设施建设。
两项措施逐项核对
-/
def check_f83dc4fde213_22 : Rule :=
  ⟨"市人民政府", ["引导", "推动"], "设立旅游产业基金，支持符合无锡旅游业发展的旅游项目、产品开发和旅游基础设施建设"⟩
theorem rule_f83dc4fde213_22 (e : Evidence) (f : String → Fact) :
    ((review check_f83dc4fde213_22 e).1 = .recorded ↔
      check_f83dc4fde213_22.verbs ≠ [] ∧ e.scope check_f83dc4fde213_22.context = .yes ∧
      e.sameSubject check_f83dc4fde213_22.subject = .yes ∧
      ∀ v ∈ check_f83dc4fde213_22.verbs, e.measure v check_f83dc4fde213_22.subject = .yes) ∧
    review check_f83dc4fde213_22 {e with outcome := f} = ((review check_f83dc4fde213_22 e).1, f check_f83dc4fde213_22.subject) :=
  ⟨recorded_iff check_f83dc4fde213_22 e, outcome_independent check_f83dc4fde213_22 e f⟩
example : tests check_f83dc4fde213_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十九条（节选）　鼓励和扶持高等院校、科研机构、职业培训机构设置旅游特色学科、专业和课程，开展国际间交流合作，与旅游企业建立旅游职业教育与服务技能培训基地。
两项措施逐项核对
-/
def check_f83dc4fde213_29 : Rule :=
  ⟨"", ["鼓励", "扶持"], "高等院校、科研机构、职业培训机构设置旅游特色学科、专业和课程，开展国际间交流合作，与旅游企业建立旅游职业教育与服务技能培训基地"⟩
theorem rule_f83dc4fde213_29 (e : Evidence) (f : String → Fact) :
    ((review check_f83dc4fde213_29 e).1 = .recorded ↔
      check_f83dc4fde213_29.verbs ≠ [] ∧ e.scope check_f83dc4fde213_29.context = .yes ∧
      e.sameSubject check_f83dc4fde213_29.subject = .yes ∧
      ∀ v ∈ check_f83dc4fde213_29.verbs, e.measure v check_f83dc4fde213_29.subject = .yes) ∧
    review check_f83dc4fde213_29 {e with outcome := f} = ((review check_f83dc4fde213_29 e).1, f check_f83dc4fde213_29.subject) :=
  ⟨recorded_iff check_f83dc4fde213_29 e, outcome_independent check_f83dc4fde213_29 e f⟩
example : tests check_f83dc4fde213_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十九条（节选）　鼓励社会公益组织、志愿服务组织和志愿者参与生活垃圾分类投放的宣传、引导、示范等，对收集、运输、处理环节进行监督。
工作措施与目标分列核对
-/
def check_9e42d22ba14c_49 : Rule :=
  ⟨"", ["鼓励"], "社会公益组织、志愿服务组织和志愿者参与生活垃圾分类投放的宣传、引导、示范等，对收集、运输、处理环节进行监督"⟩
theorem rule_9e42d22ba14c_49 (e : Evidence) (f : String → Fact) :
    ((review check_9e42d22ba14c_49 e).1 = .recorded ↔
      check_9e42d22ba14c_49.verbs ≠ [] ∧ e.scope check_9e42d22ba14c_49.context = .yes ∧
      e.sameSubject check_9e42d22ba14c_49.subject = .yes ∧
      ∀ v ∈ check_9e42d22ba14c_49.verbs, e.measure v check_9e42d22ba14c_49.subject = .yes) ∧
    review check_9e42d22ba14c_49 {e with outcome := f} = ((review check_9e42d22ba14c_49 e).1, f check_9e42d22ba14c_49.subject) :=
  ⟨recorded_iff check_9e42d22ba14c_49 e, outcome_independent check_9e42d22ba14c_49 e f⟩
example : tests check_9e42d22ba14c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二十六条（节选）　市、县级市、区人民政府鼓励建设国内外技术转移机构，鼓励技术转移机构创新服务模式，加强技术经纪（理）人队伍建设，为技术转移供需各方提供服务，促进科技成果转移转化。
工作措施与目标分列核对
-/
def check_89eadd110cc4_26 : Rule :=
  ⟨"市、县级市、区人民政府", ["鼓励"], "建设国内外技术转移机构，鼓励技术转移机构创新服务模式，加强技术经纪（理）人队伍建设，为技术转移供需各方提供服务，促进科技成果转移转化"⟩
theorem rule_89eadd110cc4_26 (e : Evidence) (f : String → Fact) :
    ((review check_89eadd110cc4_26 e).1 = .recorded ↔
      check_89eadd110cc4_26.verbs ≠ [] ∧ e.scope check_89eadd110cc4_26.context = .yes ∧
      e.sameSubject check_89eadd110cc4_26.subject = .yes ∧
      ∀ v ∈ check_89eadd110cc4_26.verbs, e.measure v check_89eadd110cc4_26.subject = .yes) ∧
    review check_89eadd110cc4_26 {e with outcome := f} = ((review check_89eadd110cc4_26 e).1, f check_89eadd110cc4_26.subject) :=
  ⟨recorded_iff check_89eadd110cc4_26 e, outcome_independent check_89eadd110cc4_26 e f⟩
example : tests check_89eadd110cc4_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十九条（节选）　支持商业银行、保险公司等设立科技金融专营机构，鼓励依法开展投贷联动、银保联动等业务。
工作措施与目标分列核对
-/
def check_89eadd110cc4_59 : Rule :=
  ⟨"", ["支持"], "商业银行、保险公司等设立科技金融专营机构，鼓励依法开展投贷联动、银保联动等业务"⟩
theorem rule_89eadd110cc4_59 (e : Evidence) (f : String → Fact) :
    ((review check_89eadd110cc4_59 e).1 = .recorded ↔
      check_89eadd110cc4_59.verbs ≠ [] ∧ e.scope check_89eadd110cc4_59.context = .yes ∧
      e.sameSubject check_89eadd110cc4_59.subject = .yes ∧
      ∀ v ∈ check_89eadd110cc4_59.verbs, e.measure v check_89eadd110cc4_59.subject = .yes) ∧
    review check_89eadd110cc4_59 {e with outcome := f} = ((review check_89eadd110cc4_59 e).1, f check_89eadd110cc4_59.subject) :=
  ⟨recorded_iff check_89eadd110cc4_59 e, outcome_independent check_89eadd110cc4_59 e f⟩
example : tests check_89eadd110cc4_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三条（节选）　本市统筹职业教育、高等教育、继续教育协同创新，建立完善不同层次职业教育纵向贯通、职业教育与普通教育横向融通、产教深度融合、校企深入联通、服务全民终身学习的职业教育发展格局。
工作措施与目标分列核对
-/
def check_1b9d89d6a25f_3 : Rule :=
  ⟨"本市", ["统筹"], "职业教育、高等教育、继续教育协同创新，建立完善不同层次职业教育纵向贯通、职业教育与普通教育横向融通、产教深度融合、校企深入联通、服务全民终身学习的职业教育发展格局"⟩
theorem rule_1b9d89d6a25f_3 (e : Evidence) (f : String → Fact) :
    ((review check_1b9d89d6a25f_3 e).1 = .recorded ↔
      check_1b9d89d6a25f_3.verbs ≠ [] ∧ e.scope check_1b9d89d6a25f_3.context = .yes ∧
      e.sameSubject check_1b9d89d6a25f_3.subject = .yes ∧
      ∀ v ∈ check_1b9d89d6a25f_3.verbs, e.measure v check_1b9d89d6a25f_3.subject = .yes) ∧
    review check_1b9d89d6a25f_3 {e with outcome := f} = ((review check_1b9d89d6a25f_3 e).1, f check_1b9d89d6a25f_3.subject) :=
  ⟨recorded_iff check_1b9d89d6a25f_3 e, outcome_independent check_1b9d89d6a25f_3 e f⟩
example : tests check_1b9d89d6a25f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第八条（节选）　鼓励职业教育领域的对外交流与合作，支持引进境外优质职业教育资源，鼓励有条件的职业学校开展多种形式的境外办学。
工作措施与目标分列核对
-/
def check_1b9d89d6a25f_8 : Rule :=
  ⟨"", ["鼓励"], "职业教育领域的对外交流与合作，支持引进境外优质职业教育资源，鼓励有条件的职业学校开展多种形式的境外办学"⟩
theorem rule_1b9d89d6a25f_8 (e : Evidence) (f : String → Fact) :
    ((review check_1b9d89d6a25f_8 e).1 = .recorded ↔
      check_1b9d89d6a25f_8.verbs ≠ [] ∧ e.scope check_1b9d89d6a25f_8.context = .yes ∧
      e.sameSubject check_1b9d89d6a25f_8.subject = .yes ∧
      ∀ v ∈ check_1b9d89d6a25f_8.verbs, e.measure v check_1b9d89d6a25f_8.subject = .yes) ∧
    review check_1b9d89d6a25f_8 {e with outcome := f} = ((review check_1b9d89d6a25f_8 e).1, f check_1b9d89d6a25f_8.subject) :=
  ⟨recorded_iff check_1b9d89d6a25f_8 e, outcome_independent check_1b9d89d6a25f_8 e f⟩
example : tests check_1b9d89d6a25f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五十三条（节选）　鼓励和支持开展多种形式的车联网技术与应用体验活动，加强专业领域宣传，营造支持车联网先导区建设的良好氛围。
两项措施逐项核对
-/
def check_1449a441bb63_53 : Rule :=
  ⟨"", ["鼓励", "支持"], "开展多种形式的车联网技术与应用体验活动，加强专业领域宣传，营造支持车联网先导区建设的良好氛围"⟩
theorem rule_1449a441bb63_53 (e : Evidence) (f : String → Fact) :
    ((review check_1449a441bb63_53 e).1 = .recorded ↔
      check_1449a441bb63_53.verbs ≠ [] ∧ e.scope check_1449a441bb63_53.context = .yes ∧
      e.sameSubject check_1449a441bb63_53.subject = .yes ∧
      ∀ v ∈ check_1449a441bb63_53.verbs, e.measure v check_1449a441bb63_53.subject = .yes) ∧
    review check_1449a441bb63_53 {e with outcome := f} = ((review check_1449a441bb63_53 e).1, f check_1449a441bb63_53.subject) :=
  ⟨recorded_iff check_1449a441bb63_53 e, outcome_independent check_1449a441bb63_53 e f⟩
example : tests check_1449a441bb63_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
