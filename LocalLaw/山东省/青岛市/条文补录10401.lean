import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第六条（节选）　本市建立鼓励改革创新、宽容失败的激励机制和容错免责机制。
工作措施与目标分列核对
-/
def check_b9ee649dd88f_6 : Rule :=
  ⟨"本市", ["建立"], "鼓励改革创新、宽容失败的激励机制和容错免责机制"⟩
theorem rule_b9ee649dd88f_6 (e : Evidence) (f : String → Fact) :
    ((review check_b9ee649dd88f_6 e).1 = .recorded ↔
      check_b9ee649dd88f_6.verbs ≠ [] ∧ e.scope check_b9ee649dd88f_6.context = .yes ∧
      e.sameSubject check_b9ee649dd88f_6.subject = .yes ∧
      ∀ v ∈ check_b9ee649dd88f_6.verbs, e.measure v check_b9ee649dd88f_6.subject = .yes) ∧
    review check_b9ee649dd88f_6 {e with outcome := f} = ((review check_b9ee649dd88f_6 e).1, f check_b9ee649dd88f_6.subject) :=
  ⟨recorded_iff check_b9ee649dd88f_6 e, outcome_independent check_b9ee649dd88f_6 e f⟩
example : tests check_b9ee649dd88f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第四条（节选）　鼓励利用工业余热和可再生能源、清洁能源供热，鼓励供热新技术、新工艺、新材料、新设备的研究开发和推广使用。
工作措施与目标分列核对
-/
def check_9ebeece0cf03_4 : Rule :=
  ⟨"", ["鼓励"], "利用工业余热和可再生能源、清洁能源供热，鼓励供热新技术、新工艺、新材料、新设备的研究开发和推广使用"⟩
theorem rule_9ebeece0cf03_4 (e : Evidence) (f : String → Fact) :
    ((review check_9ebeece0cf03_4 e).1 = .recorded ↔
      check_9ebeece0cf03_4.verbs ≠ [] ∧ e.scope check_9ebeece0cf03_4.context = .yes ∧
      e.sameSubject check_9ebeece0cf03_4.subject = .yes ∧
      ∀ v ∈ check_9ebeece0cf03_4.verbs, e.measure v check_9ebeece0cf03_4.subject = .yes) ∧
    review check_9ebeece0cf03_4 {e with outcome := f} = ((review check_9ebeece0cf03_4 e).1, f check_9ebeece0cf03_4.subject) :=
  ⟨recorded_iff check_9ebeece0cf03_4 e, outcome_independent check_9ebeece0cf03_4 e f⟩
example : tests check_9ebeece0cf03_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第七条（节选）　支持和推广停车服务、管理的智能化、信息化建设，实行全市停车数据信息联网，促进智慧城市建设。
两项措施逐项核对
-/
def check_709e18a77cb9_7 : Rule :=
  ⟨"", ["支持", "推广"], "停车服务、管理的智能化、信息化建设，实行全市停车数据信息联网，促进智慧城市建设"⟩
theorem rule_709e18a77cb9_7 (e : Evidence) (f : String → Fact) :
    ((review check_709e18a77cb9_7 e).1 = .recorded ↔
      check_709e18a77cb9_7.verbs ≠ [] ∧ e.scope check_709e18a77cb9_7.context = .yes ∧
      e.sameSubject check_709e18a77cb9_7.subject = .yes ∧
      ∀ v ∈ check_709e18a77cb9_7.verbs, e.measure v check_709e18a77cb9_7.subject = .yes) ∧
    review check_709e18a77cb9_7 {e with outcome := f} = ((review check_709e18a77cb9_7 e).1, f check_709e18a77cb9_7.subject) :=
  ⟨recorded_iff check_709e18a77cb9_7 e, outcome_independent check_709e18a77cb9_7 e f⟩
example : tests check_709e18a77cb9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十条（节选）　鼓励建设停车楼、机械式立体停车场。
工作措施与目标分列核对
-/
def check_709e18a77cb9_20 : Rule :=
  ⟨"", ["鼓励"], "建设停车楼、机械式立体停车场"⟩
theorem rule_709e18a77cb9_20 (e : Evidence) (f : String → Fact) :
    ((review check_709e18a77cb9_20 e).1 = .recorded ↔
      check_709e18a77cb9_20.verbs ≠ [] ∧ e.scope check_709e18a77cb9_20.context = .yes ∧
      e.sameSubject check_709e18a77cb9_20.subject = .yes ∧
      ∀ v ∈ check_709e18a77cb9_20.verbs, e.measure v check_709e18a77cb9_20.subject = .yes) ∧
    review check_709e18a77cb9_20 {e with outcome := f} = ((review check_709e18a77cb9_20 e).1, f check_709e18a77cb9_20.subject) :=
  ⟨recorded_iff check_709e18a77cb9_20 e, outcome_independent check_709e18a77cb9_20 e f⟩
example : tests check_709e18a77cb9_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十一条（节选）　本市建立老年人才市场和专业人才库,为有专业知识和技能的老年人发挥专业、特长创造条件。
工作措施与目标分列核对
-/
def check_18ac2ae92b39_21 : Rule :=
  ⟨"本市", ["建立"], "老年人才市场和专业人才库,为有专业知识和技能的老年人发挥专业、特长创造条件"⟩
theorem rule_18ac2ae92b39_21 (e : Evidence) (f : String → Fact) :
    ((review check_18ac2ae92b39_21 e).1 = .recorded ↔
      check_18ac2ae92b39_21.verbs ≠ [] ∧ e.scope check_18ac2ae92b39_21.context = .yes ∧
      e.sameSubject check_18ac2ae92b39_21.subject = .yes ∧
      ∀ v ∈ check_18ac2ae92b39_21.verbs, e.measure v check_18ac2ae92b39_21.subject = .yes) ∧
    review check_18ac2ae92b39_21 {e with outcome := f} = ((review check_18ac2ae92b39_21 e).1, f check_18ac2ae92b39_21.subject) :=
  ⟨recorded_iff check_18ac2ae92b39_21 e, outcome_independent check_18ac2ae92b39_21 e f⟩
example : tests check_18ac2ae92b39_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第九条（节选）　鼓励和扶持民用建筑节能的科学研究和技术开发，推广民用建筑节能新技术、新工艺、新材料和新设备。
两项措施逐项核对
-/
def check_f571ba7bf12b_9 : Rule :=
  ⟨"", ["鼓励", "扶持"], "民用建筑节能的科学研究和技术开发，推广民用建筑节能新技术、新工艺、新材料和新设备"⟩
theorem rule_f571ba7bf12b_9 (e : Evidence) (f : String → Fact) :
    ((review check_f571ba7bf12b_9 e).1 = .recorded ↔
      check_f571ba7bf12b_9.verbs ≠ [] ∧ e.scope check_f571ba7bf12b_9.context = .yes ∧
      e.sameSubject check_f571ba7bf12b_9.subject = .yes ∧
      ∀ v ∈ check_f571ba7bf12b_9.verbs, e.measure v check_f571ba7bf12b_9.subject = .yes) ∧
    review check_f571ba7bf12b_9 {e with outcome := f} = ((review check_f571ba7bf12b_9 e).1, f check_f571ba7bf12b_9.subject) :=
  ⟨recorded_iff check_f571ba7bf12b_9 e, outcome_independent check_f571ba7bf12b_9 e f⟩
example : tests check_f571ba7bf12b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第七条（节选）　本市发挥人才第一资源作用，建立符合科技创新规律和人才成长规律的人才发展体制机制，营造尊重人才、爱护人才、公正平等、竞争择优的人才发展环境，建设高水平人才高地。
工作措施与目标分列核对
-/
def check_ab0717cf7995_7 : Rule :=
  ⟨"本市", ["发挥"], "人才第一资源作用，建立符合科技创新规律和人才成长规律的人才发展体制机制，营造尊重人才、爱护人才、公正平等、竞争择优的人才发展环境，建设高水平人才高地"⟩
theorem rule_ab0717cf7995_7 (e : Evidence) (f : String → Fact) :
    ((review check_ab0717cf7995_7 e).1 = .recorded ↔
      check_ab0717cf7995_7.verbs ≠ [] ∧ e.scope check_ab0717cf7995_7.context = .yes ∧
      e.sameSubject check_ab0717cf7995_7.subject = .yes ∧
      ∀ v ∈ check_ab0717cf7995_7.verbs, e.measure v check_ab0717cf7995_7.subject = .yes) ∧
    review check_ab0717cf7995_7 {e with outcome := f} = ((review check_ab0717cf7995_7 e).1, f check_ab0717cf7995_7.subject) :=
  ⟨recorded_iff check_ab0717cf7995_7 e, outcome_independent check_ab0717cf7995_7 e f⟩
example : tests check_ab0717cf7995_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十八条（节选）　鼓励企业加强原始创新和对引进技术的消化、吸收、再创新，开展技术合作与交流，增加研究开发和技术创新的投入。
工作措施与目标分列核对
-/
def check_ab0717cf7995_28 : Rule :=
  ⟨"", ["鼓励"], "企业加强原始创新和对引进技术的消化、吸收、再创新，开展技术合作与交流，增加研究开发和技术创新的投入"⟩
theorem rule_ab0717cf7995_28 (e : Evidence) (f : String → Fact) :
    ((review check_ab0717cf7995_28 e).1 = .recorded ↔
      check_ab0717cf7995_28.verbs ≠ [] ∧ e.scope check_ab0717cf7995_28.context = .yes ∧
      e.sameSubject check_ab0717cf7995_28.subject = .yes ∧
      ∀ v ∈ check_ab0717cf7995_28.verbs, e.measure v check_ab0717cf7995_28.subject = .yes) ∧
    review check_ab0717cf7995_28 {e with outcome := f} = ((review check_ab0717cf7995_28 e).1, f check_ab0717cf7995_28.subject) :=
  ⟨recorded_iff check_ab0717cf7995_28 e, outcome_independent check_ab0717cf7995_28 e f⟩
example : tests check_ab0717cf7995_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十八条（节选）　鼓励开展各类职业技能竞赛、技术开发创新竞赛，对优胜者给予奖励。
工作措施与目标分列核对
-/
def check_7b4a8b7eb0a5_48 : Rule :=
  ⟨"", ["鼓励"], "开展各类职业技能竞赛、技术开发创新竞赛，对优胜者给予奖励"⟩
theorem rule_7b4a8b7eb0a5_48 (e : Evidence) (f : String → Fact) :
    ((review check_7b4a8b7eb0a5_48 e).1 = .recorded ↔
      check_7b4a8b7eb0a5_48.verbs ≠ [] ∧ e.scope check_7b4a8b7eb0a5_48.context = .yes ∧
      e.sameSubject check_7b4a8b7eb0a5_48.subject = .yes ∧
      ∀ v ∈ check_7b4a8b7eb0a5_48.verbs, e.measure v check_7b4a8b7eb0a5_48.subject = .yes) ∧
    review check_7b4a8b7eb0a5_48 {e with outcome := f} = ((review check_7b4a8b7eb0a5_48 e).1, f check_7b4a8b7eb0a5_48.subject) :=
  ⟨recorded_iff check_7b4a8b7eb0a5_48 e, outcome_independent check_7b4a8b7eb0a5_48 e f⟩
example : tests check_7b4a8b7eb0a5_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第八条（节选）　鼓励培育和引进各类财富管理机构，引导金融机构和金融组织开展高端金融业务，支持财富管理培训基地建设和财富管理人才的培养。
工作措施与目标分列核对
-/
def check_c7aa265ed432_8 : Rule :=
  ⟨"", ["鼓励"], "培育和引进各类财富管理机构，引导金融机构和金融组织开展高端金融业务，支持财富管理培训基地建设和财富管理人才的培养"⟩
theorem rule_c7aa265ed432_8 (e : Evidence) (f : String → Fact) :
    ((review check_c7aa265ed432_8 e).1 = .recorded ↔
      check_c7aa265ed432_8.verbs ≠ [] ∧ e.scope check_c7aa265ed432_8.context = .yes ∧
      e.sameSubject check_c7aa265ed432_8.subject = .yes ∧
      ∀ v ∈ check_c7aa265ed432_8.verbs, e.measure v check_c7aa265ed432_8.subject = .yes) ∧
    review check_c7aa265ed432_8 {e with outcome := f} = ((review check_c7aa265ed432_8 e).1, f check_c7aa265ed432_8.subject) :=
  ⟨recorded_iff check_c7aa265ed432_8 e, outcome_independent check_c7aa265ed432_8 e f⟩
example : tests check_c7aa265ed432_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十三条（节选）　鼓励金融机构、金融组织在国家金融管理部门支持下开展金融创新，并在本市推广金融创新成果。
工作措施与目标分列核对
-/
def check_c7aa265ed432_13 : Rule :=
  ⟨"", ["鼓励"], "金融机构、金融组织在国家金融管理部门支持下开展金融创新，并在本市推广金融创新成果"⟩
theorem rule_c7aa265ed432_13 (e : Evidence) (f : String → Fact) :
    ((review check_c7aa265ed432_13 e).1 = .recorded ↔
      check_c7aa265ed432_13.verbs ≠ [] ∧ e.scope check_c7aa265ed432_13.context = .yes ∧
      e.sameSubject check_c7aa265ed432_13.subject = .yes ∧
      ∀ v ∈ check_c7aa265ed432_13.verbs, e.measure v check_c7aa265ed432_13.subject = .yes) ∧
    review check_c7aa265ed432_13 {e with outcome := f} = ((review check_c7aa265ed432_13 e).1, f check_c7aa265ed432_13.subject) :=
  ⟨recorded_iff check_c7aa265ed432_13 e, outcome_independent check_c7aa265ed432_13 e f⟩
example : tests check_c7aa265ed432_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十八条（节选）　支持信用服务机构依法收集处理信用信息，开发和提供信用产品，支持金融机构、金融组织在金融业务活动中使用信用产品，提高信用产品在融资产品中的比重。
工作措施与目标分列核对
-/
def check_c7aa265ed432_28 : Rule :=
  ⟨"", ["支持"], "信用服务机构依法收集处理信用信息，开发和提供信用产品，支持金融机构、金融组织在金融业务活动中使用信用产品，提高信用产品在融资产品中的比重"⟩
theorem rule_c7aa265ed432_28 (e : Evidence) (f : String → Fact) :
    ((review check_c7aa265ed432_28 e).1 = .recorded ↔
      check_c7aa265ed432_28.verbs ≠ [] ∧ e.scope check_c7aa265ed432_28.context = .yes ∧
      e.sameSubject check_c7aa265ed432_28.subject = .yes ∧
      ∀ v ∈ check_c7aa265ed432_28.verbs, e.measure v check_c7aa265ed432_28.subject = .yes) ∧
    review check_c7aa265ed432_28 {e with outcome := f} = ((review check_c7aa265ed432_28 e).1, f check_c7aa265ed432_28.subject) :=
  ⟨recorded_iff check_c7aa265ed432_28 e, outcome_independent check_c7aa265ed432_28 e f⟩
example : tests check_c7aa265ed432_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
