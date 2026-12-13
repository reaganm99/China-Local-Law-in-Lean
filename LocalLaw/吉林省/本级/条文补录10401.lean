import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十六条（节选）　鼓励金融机构开展专利权质押贷款等业务为专利实施提供信贷支持，鼓励保险公司开发专利保险产品。
工作措施与目标分列核对
-/
def check_8ba98cc32898_16 : Rule :=
  ⟨"", ["鼓励"], "金融机构开展专利权质押贷款等业务为专利实施提供信贷支持，鼓励保险公司开发专利保险产品"⟩
theorem rule_8ba98cc32898_16 (e : Evidence) (f : String → Fact) :
    ((review check_8ba98cc32898_16 e).1 = .recorded ↔
      check_8ba98cc32898_16.verbs ≠ [] ∧ e.scope check_8ba98cc32898_16.context = .yes ∧
      e.sameSubject check_8ba98cc32898_16.subject = .yes ∧
      ∀ v ∈ check_8ba98cc32898_16.verbs, e.measure v check_8ba98cc32898_16.subject = .yes) ∧
    review check_8ba98cc32898_16 {e with outcome := f} = ((review check_8ba98cc32898_16 e).1, f check_8ba98cc32898_16.subject) :=
  ⟨recorded_iff check_8ba98cc32898_16 e, outcome_independent check_8ba98cc32898_16 e f⟩
example : tests check_8ba98cc32898_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十三条（节选）　省人民政府建立和实施乡村振兴战略目标责任制和考核评价制度，完善考核评价指标体系。
两项措施逐项核对
-/
def check_445e192f3103_83 : Rule :=
  ⟨"省人民政府", ["建立", "实施"], "乡村振兴战略目标责任制和考核评价制度，完善考核评价指标体系"⟩
theorem rule_445e192f3103_83 (e : Evidence) (f : String → Fact) :
    ((review check_445e192f3103_83 e).1 = .recorded ↔
      check_445e192f3103_83.verbs ≠ [] ∧ e.scope check_445e192f3103_83.context = .yes ∧
      e.sameSubject check_445e192f3103_83.subject = .yes ∧
      ∀ v ∈ check_445e192f3103_83.verbs, e.measure v check_445e192f3103_83.subject = .yes) ∧
    review check_445e192f3103_83 {e with outcome := f} = ((review check_445e192f3103_83 e).1, f check_445e192f3103_83.subject) :=
  ⟨recorded_iff check_445e192f3103_83 e, outcome_independent check_445e192f3103_83 e f⟩
example : tests check_445e192f3103_83 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十七条（节选）　省人民政府建立和实施乡村振兴激励机制和容错机制，鼓励和支持各级人民政府、有关部门及其工作人员在乡村振兴促进工作中担当作为和改革创新。
两项措施逐项核对
-/
def check_445e192f3103_87 : Rule :=
  ⟨"省人民政府", ["建立", "实施"], "乡村振兴激励机制和容错机制，鼓励和支持各级人民政府、有关部门及其工作人员在乡村振兴促进工作中担当作为和改革创新"⟩
theorem rule_445e192f3103_87 (e : Evidence) (f : String → Fact) :
    ((review check_445e192f3103_87 e).1 = .recorded ↔
      check_445e192f3103_87.verbs ≠ [] ∧ e.scope check_445e192f3103_87.context = .yes ∧
      e.sameSubject check_445e192f3103_87.subject = .yes ∧
      ∀ v ∈ check_445e192f3103_87.verbs, e.measure v check_445e192f3103_87.subject = .yes) ∧
    review check_445e192f3103_87 {e with outcome := f} = ((review check_445e192f3103_87 e).1, f check_445e192f3103_87.subject) :=
  ⟨recorded_iff check_445e192f3103_87 e, outcome_independent check_445e192f3103_87 e f⟩
example : tests check_445e192f3103_87 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第十二条（节选）　鼓励和支持有条件的县级以上人民政府建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，通过购买服务、场地补贴、项目资助、引才补贴等多种方式，对入驻产业园的人力资源服务机构予以扶持。
两项措施逐项核对
-/
def check_e3d8dc5376ba_12 : Rule :=
  ⟨"", ["鼓励", "支持"], "有条件的县级以上人民政府建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，通过购买服务、场地补贴、项目资助、引才补贴等多种方式，对入驻产业园的人力资源服务机构予以扶持"⟩
theorem rule_e3d8dc5376ba_12 (e : Evidence) (f : String → Fact) :
    ((review check_e3d8dc5376ba_12 e).1 = .recorded ↔
      check_e3d8dc5376ba_12.verbs ≠ [] ∧ e.scope check_e3d8dc5376ba_12.context = .yes ∧
      e.sameSubject check_e3d8dc5376ba_12.subject = .yes ∧
      ∀ v ∈ check_e3d8dc5376ba_12.verbs, e.measure v check_e3d8dc5376ba_12.subject = .yes) ∧
    review check_e3d8dc5376ba_12 {e with outcome := f} = ((review check_e3d8dc5376ba_12 e).1, f check_e3d8dc5376ba_12.subject) :=
  ⟨recorded_iff check_e3d8dc5376ba_12 e, outcome_independent check_e3d8dc5376ba_12 e f⟩
example : tests check_e3d8dc5376ba_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十九条（节选）　省人民政府扶持人参品牌建设，推动地理标志的培育与运用，通过高品质定位、高质量生产、高标准管理和广泛宣传，培育具有地域优势和特色的吉林长白山人参区域公用品牌。
工作措施与目标分列核对
-/
def check_2e4d9cf7473b_39 : Rule :=
  ⟨"省人民政府", ["扶持"], "人参品牌建设，推动地理标志的培育与运用，通过高品质定位、高质量生产、高标准管理和广泛宣传，培育具有地域优势和特色的吉林长白山人参区域公用品牌"⟩
theorem rule_2e4d9cf7473b_39 (e : Evidence) (f : String → Fact) :
    ((review check_2e4d9cf7473b_39 e).1 = .recorded ↔
      check_2e4d9cf7473b_39.verbs ≠ [] ∧ e.scope check_2e4d9cf7473b_39.context = .yes ∧
      e.sameSubject check_2e4d9cf7473b_39.subject = .yes ∧
      ∀ v ∈ check_2e4d9cf7473b_39.verbs, e.measure v check_2e4d9cf7473b_39.subject = .yes) ∧
    review check_2e4d9cf7473b_39 {e with outcome := f} = ((review check_2e4d9cf7473b_39 e).1, f check_2e4d9cf7473b_39.subject) :=
  ⟨recorded_iff check_2e4d9cf7473b_39 e, outcome_independent check_2e4d9cf7473b_39 e f⟩
example : tests check_2e4d9cf7473b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四条（节选）　省人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_d63fdf5fb53d_4 : Rule :=
  ⟨"省人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_d63fdf5fb53d_4 (e : Evidence) (f : String → Fact) :
    ((review check_d63fdf5fb53d_4 e).1 = .recorded ↔
      check_d63fdf5fb53d_4.verbs ≠ [] ∧ e.scope check_d63fdf5fb53d_4.context = .yes ∧
      e.sameSubject check_d63fdf5fb53d_4.subject = .yes ∧
      ∀ v ∈ check_d63fdf5fb53d_4.verbs, e.measure v check_d63fdf5fb53d_4.subject = .yes) ∧
    review check_d63fdf5fb53d_4 {e with outcome := f} = ((review check_d63fdf5fb53d_4 e).1, f check_d63fdf5fb53d_4.subject) :=
  ⟨recorded_iff check_d63fdf5fb53d_4 e, outcome_independent check_d63fdf5fb53d_4 e f⟩
example : tests check_d63fdf5fb53d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第十三条（节选）　县级以上人民政府支持中小企业参与政府和社会资本合作项目，引导中小企业公平参与项目建设。
工作措施与目标分列核对
-/
def check_29f2b5dcb97a_13 : Rule :=
  ⟨"县级以上人民政府", ["支持"], "中小企业参与政府和社会资本合作项目，引导中小企业公平参与项目建设"⟩
theorem rule_29f2b5dcb97a_13 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_13 e).1 = .recorded ↔
      check_29f2b5dcb97a_13.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_13.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_13.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_13.verbs, e.measure v check_29f2b5dcb97a_13.subject = .yes) ∧
    review check_29f2b5dcb97a_13 {e with outcome := f} = ((review check_29f2b5dcb97a_13 e).1, f check_29f2b5dcb97a_13.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_13 e, outcome_independent check_29f2b5dcb97a_13 e f⟩
example : tests check_29f2b5dcb97a_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第十四条（节选）　省人民政府建立中小企业信贷激励机制，鼓励和引导金融机构推动调整信贷结构和信贷产品创新，加大对小型微型企业的信贷支持，改善小型微型企业融资环境。
工作措施与目标分列核对
-/
def check_29f2b5dcb97a_14 : Rule :=
  ⟨"省人民政府", ["建立"], "中小企业信贷激励机制，鼓励和引导金融机构推动调整信贷结构和信贷产品创新，加大对小型微型企业的信贷支持，改善小型微型企业融资环境"⟩
theorem rule_29f2b5dcb97a_14 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_14 e).1 = .recorded ↔
      check_29f2b5dcb97a_14.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_14.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_14.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_14.verbs, e.measure v check_29f2b5dcb97a_14.subject = .yes) ∧
    review check_29f2b5dcb97a_14 {e with outcome := f} = ((review check_29f2b5dcb97a_14 e).1, f check_29f2b5dcb97a_14.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_14 e, outcome_independent check_29f2b5dcb97a_14 e f⟩
example : tests check_29f2b5dcb97a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十八条（节选）　鼓励创办科技型中小企业，支持以知识产权等非货币资产和权益作价出资。
工作措施与目标分列核对
-/
def check_29f2b5dcb97a_28 : Rule :=
  ⟨"", ["鼓励"], "创办科技型中小企业，支持以知识产权等非货币资产和权益作价出资"⟩
theorem rule_29f2b5dcb97a_28 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_28 e).1 = .recorded ↔
      check_29f2b5dcb97a_28.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_28.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_28.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_28.verbs, e.measure v check_29f2b5dcb97a_28.subject = .yes) ∧
    review check_29f2b5dcb97a_28 {e with outcome := f} = ((review check_29f2b5dcb97a_28 e).1, f check_29f2b5dcb97a_28.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_28 e, outcome_independent check_29f2b5dcb97a_28 e f⟩
example : tests check_29f2b5dcb97a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十九条（节选）　引导大专院校、科研机构、大型骨干企业等联合建立协同创新平台，支持中小企业开展关键技术联合攻关，促进中小企业创新发展。
工作措施与目标分列核对
-/
def check_29f2b5dcb97a_29 : Rule :=
  ⟨"", ["引导"], "大专院校、科研机构、大型骨干企业等联合建立协同创新平台，支持中小企业开展关键技术联合攻关，促进中小企业创新发展"⟩
theorem rule_29f2b5dcb97a_29 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_29 e).1 = .recorded ↔
      check_29f2b5dcb97a_29.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_29.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_29.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_29.verbs, e.measure v check_29f2b5dcb97a_29.subject = .yes) ∧
    review check_29f2b5dcb97a_29 {e with outcome := f} = ((review check_29f2b5dcb97a_29 e).1, f check_29f2b5dcb97a_29.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_29 e, outcome_independent check_29f2b5dcb97a_29 e f⟩
example : tests check_29f2b5dcb97a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十八条（节选）　鼓励和支持大中型企业与小型微型企业开展多种形式的经济技术合作，引导小型微型企业通过专业分工、服务外包、订单生产等方式，与大中型企业建立稳定的供应、生产、销售等方面的协作关系，带动和促进中小企业发展。
两项措施逐项核对
-/
def check_29f2b5dcb97a_38 : Rule :=
  ⟨"", ["鼓励", "支持"], "大中型企业与小型微型企业开展多种形式的经济技术合作，引导小型微型企业通过专业分工、服务外包、订单生产等方式，与大中型企业建立稳定的供应、生产、销售等方面的协作关系，带动和促进中小企业发展"⟩
theorem rule_29f2b5dcb97a_38 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_38 e).1 = .recorded ↔
      check_29f2b5dcb97a_38.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_38.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_38.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_38.verbs, e.measure v check_29f2b5dcb97a_38.subject = .yes) ∧
    review check_29f2b5dcb97a_38 {e with outcome := f} = ((review check_29f2b5dcb97a_38 e).1, f check_29f2b5dcb97a_38.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_38 e, outcome_independent check_29f2b5dcb97a_38 e f⟩
example : tests check_29f2b5dcb97a_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第四十一条（节选）　县级以上人民政府优先扶持中小企业生产的产品进入国家重点工程和大企业采购体系，支持中小企业扩大产品销售。
工作措施与目标分列核对
-/
def check_29f2b5dcb97a_41 : Rule :=
  ⟨"县级以上人民政府优先", ["扶持"], "中小企业生产的产品进入国家重点工程和大企业采购体系，支持中小企业扩大产品销售"⟩
theorem rule_29f2b5dcb97a_41 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_41 e).1 = .recorded ↔
      check_29f2b5dcb97a_41.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_41.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_41.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_41.verbs, e.measure v check_29f2b5dcb97a_41.subject = .yes) ∧
    review check_29f2b5dcb97a_41 {e with outcome := f} = ((review check_29f2b5dcb97a_41 e).1, f check_29f2b5dcb97a_41.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_41 e, outcome_independent check_29f2b5dcb97a_41 e f⟩
example : tests check_29f2b5dcb97a_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第十六条（节选）　县级以上人民政府科技成果转化有关部门支持中试基地的建设，引导有条件的产业园区、孵化器、企业、研究开发机构、高等院校、科技成果转化服务机构联合建设中试基地与公共研究开发平台，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等服务。
工作措施与目标分列核对
-/
def check_4624ad00a18e_16 : Rule :=
  ⟨"县级以上人民政府科技成果转化有关部门", ["支持"], "中试基地的建设，引导有条件的产业园区、孵化器、企业、研究开发机构、高等院校、科技成果转化服务机构联合建设中试基地与公共研究开发平台，为科技成果转化提供技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等服务"⟩
theorem rule_4624ad00a18e_16 (e : Evidence) (f : String → Fact) :
    ((review check_4624ad00a18e_16 e).1 = .recorded ↔
      check_4624ad00a18e_16.verbs ≠ [] ∧ e.scope check_4624ad00a18e_16.context = .yes ∧
      e.sameSubject check_4624ad00a18e_16.subject = .yes ∧
      ∀ v ∈ check_4624ad00a18e_16.verbs, e.measure v check_4624ad00a18e_16.subject = .yes) ∧
    review check_4624ad00a18e_16 {e with outcome := f} = ((review check_4624ad00a18e_16 e).1, f check_4624ad00a18e_16.subject) :=
  ⟨recorded_iff check_4624ad00a18e_16 e, outcome_independent check_4624ad00a18e_16 e f⟩
example : tests check_4624ad00a18e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四条（节选）　全民健身工作实行政府统筹协调、部门各负其责、社会共同支持、公民积极参与的机制。
工作措施与目标分列核对
-/
def check_1924b68527be_4 : Rule :=
  ⟨"全民健身工作实行政府", ["统筹"], "协调、部门各负其责、社会共同支持、公民积极参与的机制"⟩
theorem rule_1924b68527be_4 (e : Evidence) (f : String → Fact) :
    ((review check_1924b68527be_4 e).1 = .recorded ↔
      check_1924b68527be_4.verbs ≠ [] ∧ e.scope check_1924b68527be_4.context = .yes ∧
      e.sameSubject check_1924b68527be_4.subject = .yes ∧
      ∀ v ∈ check_1924b68527be_4.verbs, e.measure v check_1924b68527be_4.subject = .yes) ∧
    review check_1924b68527be_4 {e with outcome := f} = ((review check_1924b68527be_4 e).1, f check_1924b68527be_4.subject) :=
  ⟨recorded_iff check_1924b68527be_4 e, outcome_independent check_1924b68527be_4 e f⟩
example : tests check_1924b68527be_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第二十九条（节选）　鼓励通过邻里互助、亲友相助、志愿服务等模式开展互助养老，鼓励低龄健康老年人为高龄、独居、空巢等老年人服务。
工作措施与目标分列核对
-/
def check_7b8e5a0b6768_29 : Rule :=
  ⟨"", ["鼓励"], "通过邻里互助、亲友相助、志愿服务等模式开展互助养老，鼓励低龄健康老年人为高龄、独居、空巢等老年人服务"⟩
theorem rule_7b8e5a0b6768_29 (e : Evidence) (f : String → Fact) :
    ((review check_7b8e5a0b6768_29 e).1 = .recorded ↔
      check_7b8e5a0b6768_29.verbs ≠ [] ∧ e.scope check_7b8e5a0b6768_29.context = .yes ∧
      e.sameSubject check_7b8e5a0b6768_29.subject = .yes ∧
      ∀ v ∈ check_7b8e5a0b6768_29.verbs, e.measure v check_7b8e5a0b6768_29.subject = .yes) ∧
    review check_7b8e5a0b6768_29 {e with outcome := f} = ((review check_7b8e5a0b6768_29 e).1, f check_7b8e5a0b6768_29.subject) :=
  ⟨recorded_iff check_7b8e5a0b6768_29 e, outcome_independent check_7b8e5a0b6768_29 e f⟩
example : tests check_7b8e5a0b6768_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第二十三条（节选）　（三）农业、林业、旅游等部门应当支持贫困地区发展各类专业合作社，合理开发利用贫困地区优势资源，建设特色农业，兴办农副产品加工业、乡村旅游业。
工作措施与目标分列核对
-/
def check_60469e0e59da_23 : Rule :=
  ⟨"（三）农业、林业、旅游等部门应当", ["支持"], "贫困地区发展各类专业合作社，合理开发利用贫困地区优势资源，建设特色农业，兴办农副产品加工业、乡村旅游业"⟩
theorem rule_60469e0e59da_23 (e : Evidence) (f : String → Fact) :
    ((review check_60469e0e59da_23 e).1 = .recorded ↔
      check_60469e0e59da_23.verbs ≠ [] ∧ e.scope check_60469e0e59da_23.context = .yes ∧
      e.sameSubject check_60469e0e59da_23.subject = .yes ∧
      ∀ v ∈ check_60469e0e59da_23.verbs, e.measure v check_60469e0e59da_23.subject = .yes) ∧
    review check_60469e0e59da_23 {e with outcome := f} = ((review check_60469e0e59da_23 e).1, f check_60469e0e59da_23.subject) :=
  ⟨recorded_iff check_60469e0e59da_23 e, outcome_independent check_60469e0e59da_23 e f⟩
example : tests check_60469e0e59da_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第七条（节选）　各级工会组织依法对用人单位遵守劳动保障法律、法规的情况进行监督。
工作措施与目标分列核对
-/
def check_83574a9fca6b_7 : Rule :=
  ⟨"各级工会", ["组织"], "依法对用人单位遵守劳动保障法律、法规的情况进行监督"⟩
theorem rule_83574a9fca6b_7 (e : Evidence) (f : String → Fact) :
    ((review check_83574a9fca6b_7 e).1 = .recorded ↔
      check_83574a9fca6b_7.verbs ≠ [] ∧ e.scope check_83574a9fca6b_7.context = .yes ∧
      e.sameSubject check_83574a9fca6b_7.subject = .yes ∧
      ∀ v ∈ check_83574a9fca6b_7.verbs, e.measure v check_83574a9fca6b_7.subject = .yes) ∧
    review check_83574a9fca6b_7 {e with outcome := f} = ((review check_83574a9fca6b_7 e).1, f check_83574a9fca6b_7.subject) :=
  ⟨recorded_iff check_83574a9fca6b_7 e, outcome_independent check_83574a9fca6b_7 e f⟩
example : tests check_83574a9fca6b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十四条（节选）　鼓励博物馆在机场、城市公交枢纽、大型商业综合体等公共场所宣传推广，推动博物馆虚拟展览融入社区等城市公共空间，支持有条件的博物馆错时开放、延时开放，提升博物馆公共文化服务的便捷性。
工作措施与目标分列核对
-/
def check_c585ace03d55_44 : Rule :=
  ⟨"", ["鼓励"], "博物馆在机场、城市公交枢纽、大型商业综合体等公共场所宣传推广，推动博物馆虚拟展览融入社区等城市公共空间，支持有条件的博物馆错时开放、延时开放，提升博物馆公共文化服务的便捷性"⟩
theorem rule_c585ace03d55_44 (e : Evidence) (f : String → Fact) :
    ((review check_c585ace03d55_44 e).1 = .recorded ↔
      check_c585ace03d55_44.verbs ≠ [] ∧ e.scope check_c585ace03d55_44.context = .yes ∧
      e.sameSubject check_c585ace03d55_44.subject = .yes ∧
      ∀ v ∈ check_c585ace03d55_44.verbs, e.measure v check_c585ace03d55_44.subject = .yes) ∧
    review check_c585ace03d55_44 {e with outcome := f} = ((review check_c585ace03d55_44 e).1, f check_c585ace03d55_44.subject) :=
  ⟨recorded_iff check_c585ace03d55_44 e, outcome_independent check_c585ace03d55_44 e f⟩
example : tests check_c585ace03d55_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十三条（节选）　支持保险机构开展古树名木保险业务，鼓励县级以上人民政府为古树名木保险提供保费补贴。
工作措施与目标分列核对
-/
def check_0a1b5ce57a17_23 : Rule :=
  ⟨"", ["支持"], "保险机构开展古树名木保险业务，鼓励县级以上人民政府为古树名木保险提供保费补贴"⟩
theorem rule_0a1b5ce57a17_23 (e : Evidence) (f : String → Fact) :
    ((review check_0a1b5ce57a17_23 e).1 = .recorded ↔
      check_0a1b5ce57a17_23.verbs ≠ [] ∧ e.scope check_0a1b5ce57a17_23.context = .yes ∧
      e.sameSubject check_0a1b5ce57a17_23.subject = .yes ∧
      ∀ v ∈ check_0a1b5ce57a17_23.verbs, e.measure v check_0a1b5ce57a17_23.subject = .yes) ∧
    review check_0a1b5ce57a17_23 {e with outcome := f} = ((review check_0a1b5ce57a17_23 e).1, f check_0a1b5ce57a17_23.subject) :=
  ⟨recorded_iff check_0a1b5ce57a17_23 e, outcome_independent check_0a1b5ce57a17_23 e f⟩
example : tests check_0a1b5ce57a17_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第二条（节选）　本省各级人大常委会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_cb0b626188a9_2 : Rule :=
  ⟨"本省各级人大常委会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_cb0b626188a9_2 (e : Evidence) (f : String → Fact) :
    ((review check_cb0b626188a9_2 e).1 = .recorded ↔
      check_cb0b626188a9_2.verbs ≠ [] ∧ e.scope check_cb0b626188a9_2.context = .yes ∧
      e.sameSubject check_cb0b626188a9_2.subject = .yes ∧
      ∀ v ∈ check_cb0b626188a9_2.verbs, e.measure v check_cb0b626188a9_2.subject = .yes) ∧
    review check_cb0b626188a9_2 {e with outcome := f} = ((review check_cb0b626188a9_2 e).1, f check_cb0b626188a9_2.subject) :=
  ⟨recorded_iff check_cb0b626188a9_2 e, outcome_independent check_cb0b626188a9_2 e f⟩
example : tests check_cb0b626188a9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第五十二条（节选）　乡镇人民代表大会和县级人大常委会在街道设立的工作机构开展备案审查工作，参照适用本条例有关规定。
工作措施与目标分列核对
-/
def check_cb0b626188a9_52 : Rule :=
  ⟨"乡镇人民代表大会和县级人大常委会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例有关规定"⟩
theorem rule_cb0b626188a9_52 (e : Evidence) (f : String → Fact) :
    ((review check_cb0b626188a9_52 e).1 = .recorded ↔
      check_cb0b626188a9_52.verbs ≠ [] ∧ e.scope check_cb0b626188a9_52.context = .yes ∧
      e.sameSubject check_cb0b626188a9_52.subject = .yes ∧
      ∀ v ∈ check_cb0b626188a9_52.verbs, e.measure v check_cb0b626188a9_52.subject = .yes) ∧
    review check_cb0b626188a9_52 {e with outcome := f} = ((review check_cb0b626188a9_52 e).1, f check_cb0b626188a9_52.subject) :=
  ⟨recorded_iff check_cb0b626188a9_52 e, outcome_independent check_cb0b626188a9_52 e f⟩
example : tests check_cb0b626188a9_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十八条（节选）　鼓励依法建立纠纷化解相关基金会，鼓励社会各界为公益性纠纷解决服务提供捐赠、资助。
工作措施与目标分列核对
-/
def check_7e9aa5386f95_48 : Rule :=
  ⟨"", ["鼓励"], "依法建立纠纷化解相关基金会，鼓励社会各界为公益性纠纷解决服务提供捐赠、资助"⟩
theorem rule_7e9aa5386f95_48 (e : Evidence) (f : String → Fact) :
    ((review check_7e9aa5386f95_48 e).1 = .recorded ↔
      check_7e9aa5386f95_48.verbs ≠ [] ∧ e.scope check_7e9aa5386f95_48.context = .yes ∧
      e.sameSubject check_7e9aa5386f95_48.subject = .yes ∧
      ∀ v ∈ check_7e9aa5386f95_48.verbs, e.measure v check_7e9aa5386f95_48.subject = .yes) ∧
    review check_7e9aa5386f95_48 {e with outcome := f} = ((review check_7e9aa5386f95_48 e).1, f check_7e9aa5386f95_48.subject) :=
  ⟨recorded_iff check_7e9aa5386f95_48 e, outcome_independent check_7e9aa5386f95_48 e f⟩
example : tests check_7e9aa5386f95_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第六十八条（节选）　积极发展数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、资产评估、争议仲裁、风险评估、人才培训等第三方专业服务机构，提升数据流通和交易全流程服务能力。
工作措施与目标分列核对
-/
def check_d64efb7df639_68 : Rule :=
  ⟨"积极发展数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、资产评估、争议仲裁、风险评估、人才培训等第三方专业服务机构，", ["提升"], "数据流通和交易全流程服务能力"⟩
theorem rule_d64efb7df639_68 (e : Evidence) (f : String → Fact) :
    ((review check_d64efb7df639_68 e).1 = .recorded ↔
      check_d64efb7df639_68.verbs ≠ [] ∧ e.scope check_d64efb7df639_68.context = .yes ∧
      e.sameSubject check_d64efb7df639_68.subject = .yes ∧
      ∀ v ∈ check_d64efb7df639_68.verbs, e.measure v check_d64efb7df639_68.subject = .yes) ∧
    review check_d64efb7df639_68 {e with outcome := f} = ((review check_d64efb7df639_68 e).1, f check_d64efb7df639_68.subject) :=
  ⟨recorded_iff check_d64efb7df639_68 e, outcome_independent check_d64efb7df639_68 e f⟩
example : tests check_d64efb7df639_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十六条（节选）　生态环境主管部门鼓励排污单位根据国家和地方有关规定，通过签订委托治理合同的方式，委托第三方治理企业进行大气污染治理，并承担相应的大气污染治理责任。
工作措施与目标分列核对
-/
def check_0ca52f429a69_36 : Rule :=
  ⟨"生态环境主管部门", ["鼓励"], "排污单位根据国家和地方有关规定，通过签订委托治理合同的方式，委托第三方治理企业进行大气污染治理，并承担相应的大气污染治理责任"⟩
theorem rule_0ca52f429a69_36 (e : Evidence) (f : String → Fact) :
    ((review check_0ca52f429a69_36 e).1 = .recorded ↔
      check_0ca52f429a69_36.verbs ≠ [] ∧ e.scope check_0ca52f429a69_36.context = .yes ∧
      e.sameSubject check_0ca52f429a69_36.subject = .yes ∧
      ∀ v ∈ check_0ca52f429a69_36.verbs, e.measure v check_0ca52f429a69_36.subject = .yes) ∧
    review check_0ca52f429a69_36 {e with outcome := f} = ((review check_0ca52f429a69_36 e).1, f check_0ca52f429a69_36.subject) :=
  ⟨recorded_iff check_0ca52f429a69_36 e, outcome_independent check_0ca52f429a69_36 e f⟩
example : tests check_0ca52f429a69_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第十六条（节选）　鼓励境内外组织和个人以捐资赠物等形式支持学前教育的发展。
工作措施与目标分列核对
-/
def check_fa9cb7ce2361_16 : Rule :=
  ⟨"", ["鼓励"], "境内外组织和个人以捐资赠物等形式支持学前教育的发展"⟩
theorem rule_fa9cb7ce2361_16 (e : Evidence) (f : String → Fact) :
    ((review check_fa9cb7ce2361_16 e).1 = .recorded ↔
      check_fa9cb7ce2361_16.verbs ≠ [] ∧ e.scope check_fa9cb7ce2361_16.context = .yes ∧
      e.sameSubject check_fa9cb7ce2361_16.subject = .yes ∧
      ∀ v ∈ check_fa9cb7ce2361_16.verbs, e.measure v check_fa9cb7ce2361_16.subject = .yes) ∧
    review check_fa9cb7ce2361_16 {e with outcome := f} = ((review check_fa9cb7ce2361_16 e).1, f check_fa9cb7ce2361_16.subject) :=
  ⟨recorded_iff check_fa9cb7ce2361_16 e, outcome_independent check_fa9cb7ce2361_16 e f⟩
example : tests check_fa9cb7ce2361_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第四条（节选）　县级以上各级人民政府及其侨务工作机构，组织协调有关部门做好保护归侨、侨眷合法权益的工作。
工作措施与目标分列核对
-/
def check_76896c41a232_4 : Rule :=
  ⟨"县级以上各级人民政府及其侨务工作机构，", ["组织"], "协调有关部门做好保护归侨、侨眷合法权益的工作"⟩
theorem rule_76896c41a232_4 (e : Evidence) (f : String → Fact) :
    ((review check_76896c41a232_4 e).1 = .recorded ↔
      check_76896c41a232_4.verbs ≠ [] ∧ e.scope check_76896c41a232_4.context = .yes ∧
      e.sameSubject check_76896c41a232_4.subject = .yes ∧
      ∀ v ∈ check_76896c41a232_4.verbs, e.measure v check_76896c41a232_4.subject = .yes) ∧
    review check_76896c41a232_4 {e with outcome := f} = ((review check_76896c41a232_4 e).1, f check_76896c41a232_4.subject) :=
  ⟨recorded_iff check_76896c41a232_4 e, outcome_independent check_76896c41a232_4 e f⟩
example : tests check_76896c41a232_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十八条（节选）　鼓励和支持有利于未成年人健康成长的网络内容的创作与传播，鼓励和支持研发易于接受、便于互动、科学有效的家庭教育服务新媒体产品。
两项措施逐项核对
-/
def check_2c2c9f7ed72f_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "有利于未成年人健康成长的网络内容的创作与传播，鼓励和支持研发易于接受、便于互动、科学有效的家庭教育服务新媒体产品"⟩
theorem rule_2c2c9f7ed72f_28 (e : Evidence) (f : String → Fact) :
    ((review check_2c2c9f7ed72f_28 e).1 = .recorded ↔
      check_2c2c9f7ed72f_28.verbs ≠ [] ∧ e.scope check_2c2c9f7ed72f_28.context = .yes ∧
      e.sameSubject check_2c2c9f7ed72f_28.subject = .yes ∧
      ∀ v ∈ check_2c2c9f7ed72f_28.verbs, e.measure v check_2c2c9f7ed72f_28.subject = .yes) ∧
    review check_2c2c9f7ed72f_28 {e with outcome := f} = ((review check_2c2c9f7ed72f_28 e).1, f check_2c2c9f7ed72f_28.subject) :=
  ⟨recorded_iff check_2c2c9f7ed72f_28 e, outcome_independent check_2c2c9f7ed72f_28 e f⟩
example : tests check_2c2c9f7ed72f_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二十八条（节选）　鼓励各类金融机构为技术市场主体提供各种形式的融资支持。
工作措施与目标分列核对
-/
def check_aa89eb196cb2_28 : Rule :=
  ⟨"", ["鼓励"], "各类金融机构为技术市场主体提供各种形式的融资支持"⟩
theorem rule_aa89eb196cb2_28 (e : Evidence) (f : String → Fact) :
    ((review check_aa89eb196cb2_28 e).1 = .recorded ↔
      check_aa89eb196cb2_28.verbs ≠ [] ∧ e.scope check_aa89eb196cb2_28.context = .yes ∧
      e.sameSubject check_aa89eb196cb2_28.subject = .yes ∧
      ∀ v ∈ check_aa89eb196cb2_28.verbs, e.measure v check_aa89eb196cb2_28.subject = .yes) ∧
    review check_aa89eb196cb2_28 {e with outcome := f} = ((review check_aa89eb196cb2_28 e).1, f check_aa89eb196cb2_28.subject) :=
  ⟨recorded_iff check_aa89eb196cb2_28 e, outcome_independent check_aa89eb196cb2_28 e f⟩
example : tests check_aa89eb196cb2_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十二条（节选）　县级以上人民政府畜牧兽医主管部门制定本行政区域官方兽医培训计划，在省人民政府畜牧兽医主管部门的指导下，定期对官方兽医进行培训和考核。
工作措施与目标分列核对
-/
def check_788e56ce49a4_52 : Rule :=
  ⟨"县级以上人民政府畜牧兽医主管部门", ["制定"], "本行政区域官方兽医培训计划，在省人民政府畜牧兽医主管部门的指导下，定期对官方兽医进行培训和考核"⟩
theorem rule_788e56ce49a4_52 (e : Evidence) (f : String → Fact) :
    ((review check_788e56ce49a4_52 e).1 = .recorded ↔
      check_788e56ce49a4_52.verbs ≠ [] ∧ e.scope check_788e56ce49a4_52.context = .yes ∧
      e.sameSubject check_788e56ce49a4_52.subject = .yes ∧
      ∀ v ∈ check_788e56ce49a4_52.verbs, e.measure v check_788e56ce49a4_52.subject = .yes) ∧
    review check_788e56ce49a4_52 {e with outcome := f} = ((review check_788e56ce49a4_52 e).1, f check_788e56ce49a4_52.subject) :=
  ⟨recorded_iff check_788e56ce49a4_52 e, outcome_independent check_788e56ce49a4_52 e f⟩
example : tests check_788e56ce49a4_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第七条（节选）　省人民政府及其有关部门鼓励和支持高等院校、科研院所和企业开展松花江流域水生态环境保护和修复等方面的科学技术研究、开发和推广应用，加强协同创新，推动关键性技术研究，引导社会资金参与科技成果转化，提升科技创新支撑能力。
两项措施逐项核对
-/
def check_d30df981da4e_7 : Rule :=
  ⟨"省人民政府及其有关部门", ["鼓励", "支持"], "高等院校、科研院所和企业开展松花江流域水生态环境保护和修复等方面的科学技术研究、开发和推广应用，加强协同创新，推动关键性技术研究，引导社会资金参与科技成果转化，提升科技创新支撑能力"⟩
theorem rule_d30df981da4e_7 (e : Evidence) (f : String → Fact) :
    ((review check_d30df981da4e_7 e).1 = .recorded ↔
      check_d30df981da4e_7.verbs ≠ [] ∧ e.scope check_d30df981da4e_7.context = .yes ∧
      e.sameSubject check_d30df981da4e_7.subject = .yes ∧
      ∀ v ∈ check_d30df981da4e_7.verbs, e.measure v check_d30df981da4e_7.subject = .yes) ∧
    review check_d30df981da4e_7 {e with outcome := f} = ((review check_d30df981da4e_7 e).1, f check_d30df981da4e_7.subject) :=
  ⟨recorded_iff check_d30df981da4e_7 e, outcome_independent check_d30df981da4e_7 e f⟩
example : tests check_d30df981da4e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十一条（节选）　任何单位和个人推广母婴保健技术，均须符合国家和本省的有关规定。
工作措施与目标分列核对
-/
def check_ef929c25537b_31 : Rule :=
  ⟨"任何单位和个人", ["推广"], "母婴保健技术，均须符合国家和本省的有关规定"⟩
theorem rule_ef929c25537b_31 (e : Evidence) (f : String → Fact) :
    ((review check_ef929c25537b_31 e).1 = .recorded ↔
      check_ef929c25537b_31.verbs ≠ [] ∧ e.scope check_ef929c25537b_31.context = .yes ∧
      e.sameSubject check_ef929c25537b_31.subject = .yes ∧
      ∀ v ∈ check_ef929c25537b_31.verbs, e.measure v check_ef929c25537b_31.subject = .yes) ∧
    review check_ef929c25537b_31 {e with outcome := f} = ((review check_ef929c25537b_31 e).1, f check_ef929c25537b_31.subject) :=
  ⟨recorded_iff check_ef929c25537b_31 e, outcome_independent check_ef929c25537b_31 e f⟩
example : tests check_ef929c25537b_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二十二条（节选）　支持高等学校、干部培训机构、科研院所、学术团体等加强对中华民族共同体重大基础性问题的研究，推进各民族交往交流交融史和东北边疆史研究，促进对文物、文化遗存、史料史实的挖掘和转化，阐释中华民族共同体的形成和发展、中华民族和中华文明多元一体格局的历史与内涵。
工作措施与目标分列核对
-/
def check_a981f432ac65_22 : Rule :=
  ⟨"", ["支持"], "高等学校、干部培训机构、科研院所、学术团体等加强对中华民族共同体重大基础性问题的研究，推进各民族交往交流交融史和东北边疆史研究，促进对文物、文化遗存、史料史实的挖掘和转化，阐释中华民族共同体的形成和发展、中华民族和中华文明多元一体格局的历史与内涵"⟩
theorem rule_a981f432ac65_22 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_22 e).1 = .recorded ↔
      check_a981f432ac65_22.verbs ≠ [] ∧ e.scope check_a981f432ac65_22.context = .yes ∧
      e.sameSubject check_a981f432ac65_22.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_22.verbs, e.measure v check_a981f432ac65_22.subject = .yes) ∧
    review check_a981f432ac65_22 {e with outcome := f} = ((review check_a981f432ac65_22 e).1, f check_a981f432ac65_22.subject) :=
  ⟨recorded_iff check_a981f432ac65_22 e, outcome_independent check_a981f432ac65_22 e f⟩
example : tests check_a981f432ac65_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四十八条（节选）　各级人民政府及其有关部门制定鼓励民营经济组织创业的政策，提供创业辅导、政策咨询、管理培训、风险防范、人才引育等服务，推动创业促进就业。
工作措施与目标分列核对
-/
def check_18a634f3a76b_48 : Rule :=
  ⟨"各级人民政府及其有关部门", ["制定"], "鼓励民营经济组织创业的政策，提供创业辅导、政策咨询、管理培训、风险防范、人才引育等服务，推动创业促进就业"⟩
theorem rule_18a634f3a76b_48 (e : Evidence) (f : String → Fact) :
    ((review check_18a634f3a76b_48 e).1 = .recorded ↔
      check_18a634f3a76b_48.verbs ≠ [] ∧ e.scope check_18a634f3a76b_48.context = .yes ∧
      e.sameSubject check_18a634f3a76b_48.subject = .yes ∧
      ∀ v ∈ check_18a634f3a76b_48.verbs, e.measure v check_18a634f3a76b_48.subject = .yes) ∧
    review check_18a634f3a76b_48 {e with outcome := f} = ((review check_18a634f3a76b_48 e).1, f check_18a634f3a76b_48.subject) :=
  ⟨recorded_iff check_18a634f3a76b_48 e, outcome_independent check_18a634f3a76b_48 e f⟩
example : tests check_18a634f3a76b_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第五十六条（节选）　司法行政部门组织协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务。
工作措施与目标分列核对
-/
def check_18a634f3a76b_56 : Rule :=
  ⟨"司法行政部门", ["组织"], "协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务"⟩
theorem rule_18a634f3a76b_56 (e : Evidence) (f : String → Fact) :
    ((review check_18a634f3a76b_56 e).1 = .recorded ↔
      check_18a634f3a76b_56.verbs ≠ [] ∧ e.scope check_18a634f3a76b_56.context = .yes ∧
      e.sameSubject check_18a634f3a76b_56.subject = .yes ∧
      ∀ v ∈ check_18a634f3a76b_56.verbs, e.measure v check_18a634f3a76b_56.subject = .yes) ∧
    review check_18a634f3a76b_56 {e with outcome := f} = ((review check_18a634f3a76b_56 e).1, f check_18a634f3a76b_56.subject) :=
  ⟨recorded_iff check_18a634f3a76b_56 e, outcome_independent check_18a634f3a76b_56 e f⟩
example : tests check_18a634f3a76b_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十五条（节选）　鼓励依法开展气象信息服务活动，支持与气象信息服务有关的科研开发和成果推广应用，引导和吸引社会资本参与气象信息产业发展。
工作措施与目标分列核对
-/
def check_948b9a0cbd3d_15 : Rule :=
  ⟨"", ["鼓励"], "依法开展气象信息服务活动，支持与气象信息服务有关的科研开发和成果推广应用，引导和吸引社会资本参与气象信息产业发展"⟩
theorem rule_948b9a0cbd3d_15 (e : Evidence) (f : String → Fact) :
    ((review check_948b9a0cbd3d_15 e).1 = .recorded ↔
      check_948b9a0cbd3d_15.verbs ≠ [] ∧ e.scope check_948b9a0cbd3d_15.context = .yes ∧
      e.sameSubject check_948b9a0cbd3d_15.subject = .yes ∧
      ∀ v ∈ check_948b9a0cbd3d_15.verbs, e.measure v check_948b9a0cbd3d_15.subject = .yes) ∧
    review check_948b9a0cbd3d_15 {e with outcome := f} = ((review check_948b9a0cbd3d_15 e).1, f check_948b9a0cbd3d_15.subject) :=
  ⟨recorded_iff check_948b9a0cbd3d_15 e, outcome_independent check_948b9a0cbd3d_15 e f⟩
example : tests check_948b9a0cbd3d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第八条（节选）　县级以上人民政府及其有关部门依法保障开展科学技术研究开发的自由，鼓励科学探索和技术创新，保护科学技术人员自由探索等合法权益。
工作措施与目标分列核对
-/
def check_513a1b55672b_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门依法", ["保障"], "开展科学技术研究开发的自由，鼓励科学探索和技术创新，保护科学技术人员自由探索等合法权益"⟩
theorem rule_513a1b55672b_8 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_8 e).1 = .recorded ↔
      check_513a1b55672b_8.verbs ≠ [] ∧ e.scope check_513a1b55672b_8.context = .yes ∧
      e.sameSubject check_513a1b55672b_8.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_8.verbs, e.measure v check_513a1b55672b_8.subject = .yes) ∧
    review check_513a1b55672b_8 {e with outcome := f} = ((review check_513a1b55672b_8 e).1, f check_513a1b55672b_8.subject) :=
  ⟨recorded_iff check_513a1b55672b_8 e, outcome_independent check_513a1b55672b_8 e f⟩
example : tests check_513a1b55672b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第二十一条（节选）　鼓励科学技术研究开发机构、高等学校加强共性基础技术研究，鼓励以企业为主导，开展面向市场和产业化应用的研究开发活动。
工作措施与目标分列核对
-/
def check_513a1b55672b_21 : Rule :=
  ⟨"", ["鼓励"], "科学技术研究开发机构、高等学校加强共性基础技术研究，鼓励以企业为主导，开展面向市场和产业化应用的研究开发活动"⟩
theorem rule_513a1b55672b_21 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_21 e).1 = .recorded ↔
      check_513a1b55672b_21.verbs ≠ [] ∧ e.scope check_513a1b55672b_21.context = .yes ∧
      e.sameSubject check_513a1b55672b_21.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_21.verbs, e.measure v check_513a1b55672b_21.subject = .yes) ∧
    review check_513a1b55672b_21 {e with outcome := f} = ((review check_513a1b55672b_21 e).1, f check_513a1b55672b_21.subject) :=
  ⟨recorded_iff check_513a1b55672b_21 e, outcome_independent check_513a1b55672b_21 e f⟩
example : tests check_513a1b55672b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门支持公共研究开发平台和科学技术中介、创新创业服务机构建设和运营，为中小企业的技术创新提供服务。
工作措施与目标分列核对
-/
def check_513a1b55672b_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["支持"], "公共研究开发平台和科学技术中介、创新创业服务机构建设和运营，为中小企业的技术创新提供服务"⟩
theorem rule_513a1b55672b_32 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_32 e).1 = .recorded ↔
      check_513a1b55672b_32.verbs ≠ [] ∧ e.scope check_513a1b55672b_32.context = .yes ∧
      e.sameSubject check_513a1b55672b_32.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_32.verbs, e.measure v check_513a1b55672b_32.subject = .yes) ∧
    review check_513a1b55672b_32 {e with outcome := f} = ((review check_513a1b55672b_32 e).1, f check_513a1b55672b_32.subject) :=
  ⟨recorded_iff check_513a1b55672b_32 e, outcome_independent check_513a1b55672b_32 e f⟩
example : tests check_513a1b55672b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第五十条（节选）　鼓励科学技术人员自由探索、勇于承担风险，积极营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_513a1b55672b_50 : Rule :=
  ⟨"", ["鼓励"], "科学技术人员自由探索、勇于承担风险，积极营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_513a1b55672b_50 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_50 e).1 = .recorded ↔
      check_513a1b55672b_50.verbs ≠ [] ∧ e.scope check_513a1b55672b_50.context = .yes ∧
      e.sameSubject check_513a1b55672b_50.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_50.verbs, e.measure v check_513a1b55672b_50.subject = .yes) ∧
    review check_513a1b55672b_50 {e with outcome := f} = ((review check_513a1b55672b_50 e).1, f check_513a1b55672b_50.subject) :=
  ⟨recorded_iff check_513a1b55672b_50 e, outcome_independent check_513a1b55672b_50 e f⟩
example : tests check_513a1b55672b_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六十二条（节选）　鼓励有条件的设区的市级、县级人民政府以发放科技创新券等方式支持科技型中小企业购买创新服务、开展技术合作，推进科学技术资源开放共享。
工作措施与目标分列核对
-/
def check_513a1b55672b_62 : Rule :=
  ⟨"", ["鼓励"], "有条件的设区的市级、县级人民政府以发放科技创新券等方式支持科技型中小企业购买创新服务、开展技术合作，推进科学技术资源开放共享"⟩
theorem rule_513a1b55672b_62 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_62 e).1 = .recorded ↔
      check_513a1b55672b_62.verbs ≠ [] ∧ e.scope check_513a1b55672b_62.context = .yes ∧
      e.sameSubject check_513a1b55672b_62.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_62.verbs, e.measure v check_513a1b55672b_62.subject = .yes) ∧
    review check_513a1b55672b_62 {e with outcome := f} = ((review check_513a1b55672b_62 e).1, f check_513a1b55672b_62.subject) :=
  ⟨recorded_iff check_513a1b55672b_62 e, outcome_independent check_513a1b55672b_62 e f⟩
example : tests check_513a1b55672b_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第四十二条（节选）　鼓励利用市场机制，探索版权合作等多样化合作模式，引导各类市场主体利用红色资源开发文化创意产品，将取得的收入用于加强红色资源保护利用。
工作措施与目标分列核对
-/
def check_72d025b3457e_42 : Rule :=
  ⟨"", ["鼓励"], "利用市场机制，探索版权合作等多样化合作模式，引导各类市场主体利用红色资源开发文化创意产品，将取得的收入用于加强红色资源保护利用"⟩
theorem rule_72d025b3457e_42 (e : Evidence) (f : String → Fact) :
    ((review check_72d025b3457e_42 e).1 = .recorded ↔
      check_72d025b3457e_42.verbs ≠ [] ∧ e.scope check_72d025b3457e_42.context = .yes ∧
      e.sameSubject check_72d025b3457e_42.subject = .yes ∧
      ∀ v ∈ check_72d025b3457e_42.verbs, e.measure v check_72d025b3457e_42.subject = .yes) ∧
    review check_72d025b3457e_42 {e with outcome := f} = ((review check_72d025b3457e_42 e).1, f check_72d025b3457e_42.subject) :=
  ⟨recorded_iff check_72d025b3457e_42 e, outcome_independent check_72d025b3457e_42 e f⟩
example : tests check_72d025b3457e_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十九条（节选）　鼓励公民、法人、慈善机构和其他社会组织捐赠、资助老龄事业，为老龄事业发展提供人力、物力、资金和技术支持。
工作措施与目标分列核对
-/
def check_d20e77ef9e0b_29 : Rule :=
  ⟨"", ["鼓励"], "公民、法人、慈善机构和其他社会组织捐赠、资助老龄事业，为老龄事业发展提供人力、物力、资金和技术支持"⟩
theorem rule_d20e77ef9e0b_29 (e : Evidence) (f : String → Fact) :
    ((review check_d20e77ef9e0b_29 e).1 = .recorded ↔
      check_d20e77ef9e0b_29.verbs ≠ [] ∧ e.scope check_d20e77ef9e0b_29.context = .yes ∧
      e.sameSubject check_d20e77ef9e0b_29.subject = .yes ∧
      ∀ v ∈ check_d20e77ef9e0b_29.verbs, e.measure v check_d20e77ef9e0b_29.subject = .yes) ∧
    review check_d20e77ef9e0b_29 {e with outcome := f} = ((review check_d20e77ef9e0b_29 e).1, f check_d20e77ef9e0b_29.subject) :=
  ⟨recorded_iff check_d20e77ef9e0b_29 e, outcome_independent check_d20e77ef9e0b_29 e f⟩
example : tests check_d20e77ef9e0b_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十五条（节选）　各级人民政府民族事务委员会开展少数民族地区艾滋病防治的宣传、教育工作，提供当地少数民族语言文字的宣传、教育材料。
工作措施与目标分列核对
-/
def check_5bf8b144e547_15 : Rule :=
  ⟨"各级人民政府民族事务委员会", ["开展"], "少数民族地区艾滋病防治的宣传、教育工作，提供当地少数民族语言文字的宣传、教育材料"⟩
theorem rule_5bf8b144e547_15 (e : Evidence) (f : String → Fact) :
    ((review check_5bf8b144e547_15 e).1 = .recorded ↔
      check_5bf8b144e547_15.verbs ≠ [] ∧ e.scope check_5bf8b144e547_15.context = .yes ∧
      e.sameSubject check_5bf8b144e547_15.subject = .yes ∧
      ∀ v ∈ check_5bf8b144e547_15.verbs, e.measure v check_5bf8b144e547_15.subject = .yes) ∧
    review check_5bf8b144e547_15 {e with outcome := f} = ((review check_5bf8b144e547_15 e).1, f check_5bf8b144e547_15.subject) :=
  ⟨recorded_iff check_5bf8b144e547_15 e, outcome_independent check_5bf8b144e547_15 e f⟩
example : tests check_5bf8b144e547_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十二条（节选）　鼓励使用标准化、模块化、轻量化厢式半挂车、集装箱运输车辆从事道路货物运输，鼓励发展多式联运、网络货运、城市绿色配送等运输组织方式。
工作措施与目标分列核对
-/
def check_116a26f32e0c_22 : Rule :=
  ⟨"", ["鼓励"], "使用标准化、模块化、轻量化厢式半挂车、集装箱运输车辆从事道路货物运输，鼓励发展多式联运、网络货运、城市绿色配送等运输组织方式"⟩
theorem rule_116a26f32e0c_22 (e : Evidence) (f : String → Fact) :
    ((review check_116a26f32e0c_22 e).1 = .recorded ↔
      check_116a26f32e0c_22.verbs ≠ [] ∧ e.scope check_116a26f32e0c_22.context = .yes ∧
      e.sameSubject check_116a26f32e0c_22.subject = .yes ∧
      ∀ v ∈ check_116a26f32e0c_22.verbs, e.measure v check_116a26f32e0c_22.subject = .yes) ∧
    review check_116a26f32e0c_22 {e with outcome := f} = ((review check_116a26f32e0c_22 e).1, f check_116a26f32e0c_22.subject) :=
  ⟨recorded_iff check_116a26f32e0c_22 e, outcome_independent check_116a26f32e0c_22 e f⟩
example : tests check_116a26f32e0c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第八条（节选）　县级以上人民政府文化主管部门组织认定本级非物质文化遗产代表性项目（以下简称代表性项目），建立健全本级代表性项目名录、资料体系。
工作措施与目标分列核对
-/
def check_fbe185460fad_8 : Rule :=
  ⟨"县级以上人民政府文化主管部门", ["组织"], "认定本级非物质文化遗产代表性项目（以下简称代表性项目），建立健全本级代表性项目名录、资料体系"⟩
theorem rule_fbe185460fad_8 (e : Evidence) (f : String → Fact) :
    ((review check_fbe185460fad_8 e).1 = .recorded ↔
      check_fbe185460fad_8.verbs ≠ [] ∧ e.scope check_fbe185460fad_8.context = .yes ∧
      e.sameSubject check_fbe185460fad_8.subject = .yes ∧
      ∀ v ∈ check_fbe185460fad_8.verbs, e.measure v check_fbe185460fad_8.subject = .yes) ∧
    review check_fbe185460fad_8 {e with outcome := f} = ((review check_fbe185460fad_8 e).1, f check_fbe185460fad_8.subject) :=
  ⟨recorded_iff check_fbe185460fad_8 e, outcome_independent check_fbe185460fad_8 e f⟩
example : tests check_fbe185460fad_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第十六条（节选）　鼓励开展与非物质文化遗产有关的科学技术研究和非物质文化遗产保护、保存方法研究，鼓励开展非物质文化遗产的记录和代表性项目的整理、出版等活动。
工作措施与目标分列核对
-/
def check_fbe185460fad_16 : Rule :=
  ⟨"", ["鼓励"], "开展与非物质文化遗产有关的科学技术研究和非物质文化遗产保护、保存方法研究，鼓励开展非物质文化遗产的记录和代表性项目的整理、出版等活动"⟩
theorem rule_fbe185460fad_16 (e : Evidence) (f : String → Fact) :
    ((review check_fbe185460fad_16 e).1 = .recorded ↔
      check_fbe185460fad_16.verbs ≠ [] ∧ e.scope check_fbe185460fad_16.context = .yes ∧
      e.sameSubject check_fbe185460fad_16.subject = .yes ∧
      ∀ v ∈ check_fbe185460fad_16.verbs, e.measure v check_fbe185460fad_16.subject = .yes) ∧
    review check_fbe185460fad_16 {e with outcome := f} = ((review check_fbe185460fad_16 e).1, f check_fbe185460fad_16.subject) :=
  ⟨recorded_iff check_fbe185460fad_16 e, outcome_independent check_fbe185460fad_16 e f⟩
example : tests check_fbe185460fad_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第六条（节选）　省人民政府文物行政主管部门依法开展对高句丽王城、王陵及贵族墓葬的保护、监督和管理工作。
工作措施与目标分列核对
-/
def check_37f9f0266aea_6 : Rule :=
  ⟨"省人民政府文物行政主管部门依法", ["开展"], "对高句丽王城、王陵及贵族墓葬的保护、监督和管理工作"⟩
theorem rule_37f9f0266aea_6 (e : Evidence) (f : String → Fact) :
    ((review check_37f9f0266aea_6 e).1 = .recorded ↔
      check_37f9f0266aea_6.verbs ≠ [] ∧ e.scope check_37f9f0266aea_6.context = .yes ∧
      e.sameSubject check_37f9f0266aea_6.subject = .yes ∧
      ∀ v ∈ check_37f9f0266aea_6.verbs, e.measure v check_37f9f0266aea_6.subject = .yes) ∧
    review check_37f9f0266aea_6 {e with outcome := f} = ((review check_37f9f0266aea_6 e).1, f check_37f9f0266aea_6.subject) :=
  ⟨recorded_iff check_37f9f0266aea_6 e, outcome_independent check_37f9f0266aea_6 e f⟩
example : tests check_37f9f0266aea_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
