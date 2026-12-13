import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十条（节选）　鼓励、引导企业通过实施股权激励、企业年金和其他补充保险等措施对人才给予奖励。
两项措施逐项核对
-/
def check_dc288d5eb02b_30 : Rule :=
  ⟨"", ["鼓励", "引导"], "企业通过实施股权激励、企业年金和其他补充保险等措施对人才给予奖励"⟩
theorem rule_dc288d5eb02b_30 (e : Evidence) (f : String → Fact) :
    ((review check_dc288d5eb02b_30 e).1 = .recorded ↔
      check_dc288d5eb02b_30.verbs ≠ [] ∧ e.scope check_dc288d5eb02b_30.context = .yes ∧
      e.sameSubject check_dc288d5eb02b_30.subject = .yes ∧
      ∀ v ∈ check_dc288d5eb02b_30.verbs, e.measure v check_dc288d5eb02b_30.subject = .yes) ∧
    review check_dc288d5eb02b_30 {e with outcome := f} = ((review check_dc288d5eb02b_30 e).1, f check_dc288d5eb02b_30.subject) :=
  ⟨recorded_iff check_dc288d5eb02b_30 e, outcome_independent check_dc288d5eb02b_30 e f⟩
example : tests check_dc288d5eb02b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十六条（节选）　鼓励在各级政务服务大厅设立惠企政策集中办理窗口。
工作措施与目标分列核对
-/
def check_2def7840c361_26 : Rule :=
  ⟨"", ["鼓励"], "在各级政务服务大厅设立惠企政策集中办理窗口"⟩
theorem rule_2def7840c361_26 (e : Evidence) (f : String → Fact) :
    ((review check_2def7840c361_26 e).1 = .recorded ↔
      check_2def7840c361_26.verbs ≠ [] ∧ e.scope check_2def7840c361_26.context = .yes ∧
      e.sameSubject check_2def7840c361_26.subject = .yes ∧
      ∀ v ∈ check_2def7840c361_26.verbs, e.measure v check_2def7840c361_26.subject = .yes) ∧
    review check_2def7840c361_26 {e with outcome := f} = ((review check_2def7840c361_26 e).1, f check_2def7840c361_26.subject) :=
  ⟨recorded_iff check_2def7840c361_26 e, outcome_independent check_2def7840c361_26 e f⟩
example : tests check_2def7840c361_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十六条（节选）　支持引导民营企业完善法人治理结构、规范股东行为、强化内部监督，实现治理规范、有效制衡、合规经营，鼓励有条件的民营企业建立完善中国特色现代企业制度。
工作措施与目标分列核对
-/
def check_2def7840c361_46 : Rule :=
  ⟨"", ["支持"], "引导民营企业完善法人治理结构、规范股东行为、强化内部监督，实现治理规范、有效制衡、合规经营，鼓励有条件的民营企业建立完善中国特色现代企业制度"⟩
theorem rule_2def7840c361_46 (e : Evidence) (f : String → Fact) :
    ((review check_2def7840c361_46 e).1 = .recorded ↔
      check_2def7840c361_46.verbs ≠ [] ∧ e.scope check_2def7840c361_46.context = .yes ∧
      e.sameSubject check_2def7840c361_46.subject = .yes ∧
      ∀ v ∈ check_2def7840c361_46.verbs, e.measure v check_2def7840c361_46.subject = .yes) ∧
    review check_2def7840c361_46 {e with outcome := f} = ((review check_2def7840c361_46 e).1, f check_2def7840c361_46.subject) :=
  ⟨recorded_iff check_2def7840c361_46 e, outcome_independent check_2def7840c361_46 e f⟩
example : tests check_2def7840c361_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等人民团体发挥各自优势，根据职责或者章程，参与养老服务工作。
工作措施与目标分列核对
-/
def check_0b0128ef2a8e_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等人民团体", ["发挥"], "各自优势，根据职责或者章程，参与养老服务工作"⟩
theorem rule_0b0128ef2a8e_6 (e : Evidence) (f : String → Fact) :
    ((review check_0b0128ef2a8e_6 e).1 = .recorded ↔
      check_0b0128ef2a8e_6.verbs ≠ [] ∧ e.scope check_0b0128ef2a8e_6.context = .yes ∧
      e.sameSubject check_0b0128ef2a8e_6.subject = .yes ∧
      ∀ v ∈ check_0b0128ef2a8e_6.verbs, e.measure v check_0b0128ef2a8e_6.subject = .yes) ∧
    review check_0b0128ef2a8e_6 {e with outcome := f} = ((review check_0b0128ef2a8e_6 e).1, f check_0b0128ef2a8e_6.subject) :=
  ⟨recorded_iff check_0b0128ef2a8e_6 e, outcome_independent check_0b0128ef2a8e_6 e f⟩
example : tests check_0b0128ef2a8e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十七条（节选）　本市实行长期护理保险制度。
工作措施与目标分列核对
-/
def check_0b0128ef2a8e_37 : Rule :=
  ⟨"本市", ["实行"], "长期护理保险制度"⟩
theorem rule_0b0128ef2a8e_37 (e : Evidence) (f : String → Fact) :
    ((review check_0b0128ef2a8e_37 e).1 = .recorded ↔
      check_0b0128ef2a8e_37.verbs ≠ [] ∧ e.scope check_0b0128ef2a8e_37.context = .yes ∧
      e.sameSubject check_0b0128ef2a8e_37.subject = .yes ∧
      ∀ v ∈ check_0b0128ef2a8e_37.verbs, e.measure v check_0b0128ef2a8e_37.subject = .yes) ∧
    review check_0b0128ef2a8e_37 {e with outcome := f} = ((review check_0b0128ef2a8e_37 e).1, f check_0b0128ef2a8e_37.subject) :=
  ⟨recorded_iff check_0b0128ef2a8e_37 e, outcome_independent check_0b0128ef2a8e_37 e f⟩
example : tests check_0b0128ef2a8e_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第七条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_87603b381bc0_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_87603b381bc0_7 (e : Evidence) (f : String → Fact) :
    ((review check_87603b381bc0_7 e).1 = .recorded ↔
      check_87603b381bc0_7.verbs ≠ [] ∧ e.scope check_87603b381bc0_7.context = .yes ∧
      e.sameSubject check_87603b381bc0_7.subject = .yes ∧
      ∀ v ∈ check_87603b381bc0_7.verbs, e.measure v check_87603b381bc0_7.subject = .yes) ∧
    review check_87603b381bc0_7 {e with outcome := f} = ((review check_87603b381bc0_7 e).1, f check_87603b381bc0_7.subject) :=
  ⟨recorded_iff check_87603b381bc0_7 e, outcome_independent check_87603b381bc0_7 e f⟩
example : tests check_87603b381bc0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十条（节选）　鼓励设置机械式立体停车设备。
工作措施与目标分列核对
-/
def check_ce0b4a0c23b1_20 : Rule :=
  ⟨"", ["鼓励"], "设置机械式立体停车设备"⟩
theorem rule_ce0b4a0c23b1_20 (e : Evidence) (f : String → Fact) :
    ((review check_ce0b4a0c23b1_20 e).1 = .recorded ↔
      check_ce0b4a0c23b1_20.verbs ≠ [] ∧ e.scope check_ce0b4a0c23b1_20.context = .yes ∧
      e.sameSubject check_ce0b4a0c23b1_20.subject = .yes ∧
      ∀ v ∈ check_ce0b4a0c23b1_20.verbs, e.measure v check_ce0b4a0c23b1_20.subject = .yes) ∧
    review check_ce0b4a0c23b1_20 {e with outcome := f} = ((review check_ce0b4a0c23b1_20 e).1, f check_ce0b4a0c23b1_20.subject) :=
  ⟨recorded_iff check_ce0b4a0c23b1_20 e, outcome_independent check_ce0b4a0c23b1_20 e f⟩
example : tests check_ce0b4a0c23b1_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十四条（节选）　市、县（市、区）人民政府鼓励概念验证中心、中试基地等综合性研究开发公共服务平台的建设，支持企业开展科技成果中试、工程化和产业化开发以及应用，促进成果转化供给与需求的有效对接。
工作措施与目标分列核对
-/
def check_84f95c50e780_14 : Rule :=
  ⟨"市、县（市、区）人民政府", ["鼓励"], "概念验证中心、中试基地等综合性研究开发公共服务平台的建设，支持企业开展科技成果中试、工程化和产业化开发以及应用，促进成果转化供给与需求的有效对接"⟩
theorem rule_84f95c50e780_14 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_14 e).1 = .recorded ↔
      check_84f95c50e780_14.verbs ≠ [] ∧ e.scope check_84f95c50e780_14.context = .yes ∧
      e.sameSubject check_84f95c50e780_14.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_14.verbs, e.measure v check_84f95c50e780_14.subject = .yes) ∧
    review check_84f95c50e780_14 {e with outcome := f} = ((review check_84f95c50e780_14 e).1, f check_84f95c50e780_14.subject) :=
  ⟨recorded_iff check_84f95c50e780_14 e, outcome_independent check_84f95c50e780_14 e f⟩
example : tests check_84f95c50e780_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十八条（节选）　探索跨区域企业培育模式，支持项目在苏南加速孵化，在本市发展壮大。
工作措施与目标分列核对
-/
def check_84f95c50e780_38 : Rule :=
  ⟨"探索跨区域企业", ["培育"], "模式，支持项目在苏南加速孵化，在本市发展壮大"⟩
theorem rule_84f95c50e780_38 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_38 e).1 = .recorded ↔
      check_84f95c50e780_38.verbs ≠ [] ∧ e.scope check_84f95c50e780_38.context = .yes ∧
      e.sameSubject check_84f95c50e780_38.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_38.verbs, e.measure v check_84f95c50e780_38.subject = .yes) ∧
    review check_84f95c50e780_38 {e with outcome := f} = ((review check_84f95c50e780_38 e).1, f check_84f95c50e780_38.subject) :=
  ⟨recorded_iff check_84f95c50e780_38 e, outcome_independent check_84f95c50e780_38 e f⟩
example : tests check_84f95c50e780_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十二条（节选）　市、县（市、区）人民政府实施科技创新型企业入库培育，完善企业上市扶持政策，鼓励企业境内外上市、新三板挂牌、区域股权交易中心挂牌和并购、重组等。
工作措施与目标分列核对
-/
def check_84f95c50e780_42 : Rule :=
  ⟨"市、县（市、区）人民政府", ["实施"], "科技创新型企业入库培育，完善企业上市扶持政策，鼓励企业境内外上市、新三板挂牌、区域股权交易中心挂牌和并购、重组等"⟩
theorem rule_84f95c50e780_42 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_42 e).1 = .recorded ↔
      check_84f95c50e780_42.verbs ≠ [] ∧ e.scope check_84f95c50e780_42.context = .yes ∧
      e.sameSubject check_84f95c50e780_42.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_42.verbs, e.measure v check_84f95c50e780_42.subject = .yes) ∧
    review check_84f95c50e780_42 {e with outcome := f} = ((review check_84f95c50e780_42 e).1, f check_84f95c50e780_42.subject) :=
  ⟨recorded_iff check_84f95c50e780_42 e, outcome_independent check_84f95c50e780_42 e f⟩
example : tests check_84f95c50e780_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
