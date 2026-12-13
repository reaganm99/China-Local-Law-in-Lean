import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第三条（节选）　常委会组成人员要始终坚持党对人大工作的全面领导，把党中央集中统一领导贯彻体现到人大工作各方面全过程，始终坚持党的领导、人民当家作主、依法治国有机统一，坚持和完善人民代表大会制度，充分发挥好党领导国家政权机关的重要制度载体、实现我国全过程人民民主的重要制度载体的作用。
制度和政策行动的记录与成效分核
-/
def check_f9c75906eda6_3 : Rule :=
  ⟨"常委会组成人员要始终", ["坚持"], "党对人大工作的全面领导，把党中央集中统一领导贯彻体现到人大工作各方面全过程，始终坚持党的领导、人民当家作主、依法治国有机统一，坚持和完善人民代表大会制度，充分发挥好党领导国家政权机关的重要制度载体、实现我国全过程人民民主的重要制度载体的作用"⟩
theorem rule_f9c75906eda6_3 (e : Evidence) (f : String → Fact) :
    ((review check_f9c75906eda6_3 e).1 = .recorded ↔
      check_f9c75906eda6_3.verbs ≠ [] ∧ e.scope check_f9c75906eda6_3.context = .yes ∧
      e.sameSubject check_f9c75906eda6_3.subject = .yes ∧
      ∀ v ∈ check_f9c75906eda6_3.verbs, e.measure v check_f9c75906eda6_3.subject = .yes) ∧
    review check_f9c75906eda6_3 {e with outcome := f} = ((review check_f9c75906eda6_3 e).1, f check_f9c75906eda6_3.subject) :=
  ⟨recorded_iff check_f9c75906eda6_3 e, outcome_independent check_f9c75906eda6_3 e f⟩
example : tests check_f9c75906eda6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十三条（节选）　坚持联系代表的制度，反映代表对国家机关的意见和要求。
制度和政策行动的记录与成效分核
-/
def check_3f7a809d3a08_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "联系代表的制度，反映代表对国家机关的意见和要求"⟩
theorem rule_3f7a809d3a08_23 (e : Evidence) (f : String → Fact) :
    ((review check_3f7a809d3a08_23 e).1 = .recorded ↔
      check_3f7a809d3a08_23.verbs ≠ [] ∧ e.scope check_3f7a809d3a08_23.context = .yes ∧
      e.sameSubject check_3f7a809d3a08_23.subject = .yes ∧
      ∀ v ∈ check_3f7a809d3a08_23.verbs, e.measure v check_3f7a809d3a08_23.subject = .yes) ∧
    review check_3f7a809d3a08_23 {e with outcome := f} = ((review check_3f7a809d3a08_23 e).1, f check_3f7a809d3a08_23.subject) :=
  ⟨recorded_iff check_3f7a809d3a08_23 e, outcome_independent check_3f7a809d3a08_23 e f⟩
example : tests check_3f7a809d3a08_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十四条（节选）　加强同下级人民代表大会常务委员会、有关的专门委员会及常务委员会有关办事机构的联系。
制度和政策行动的记录与成效分核
-/
def check_3f7a809d3a08_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "同下级人民代表大会常务委员会、有关的专门委员会及常务委员会有关办事机构的联系"⟩
theorem rule_3f7a809d3a08_24 (e : Evidence) (f : String → Fact) :
    ((review check_3f7a809d3a08_24 e).1 = .recorded ↔
      check_3f7a809d3a08_24.verbs ≠ [] ∧ e.scope check_3f7a809d3a08_24.context = .yes ∧
      e.sameSubject check_3f7a809d3a08_24.subject = .yes ∧
      ∀ v ∈ check_3f7a809d3a08_24.verbs, e.measure v check_3f7a809d3a08_24.subject = .yes) ∧
    review check_3f7a809d3a08_24 {e with outcome := f} = ((review check_3f7a809d3a08_24 e).1, f check_3f7a809d3a08_24.subject) :=
  ⟨recorded_iff check_3f7a809d3a08_24 e, outcome_independent check_3f7a809d3a08_24 e f⟩
example : tests check_3f7a809d3a08_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十四条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_f38deb8c9401_14 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_f38deb8c9401_14 (e : Evidence) (f : String → Fact) :
    ((review check_f38deb8c9401_14 e).1 = .recorded ↔
      check_f38deb8c9401_14.verbs ≠ [] ∧ e.scope check_f38deb8c9401_14.context = .yes ∧
      e.sameSubject check_f38deb8c9401_14.subject = .yes ∧
      ∀ v ∈ check_f38deb8c9401_14.verbs, e.measure v check_f38deb8c9401_14.subject = .yes) ∧
    review check_f38deb8c9401_14 {e with outcome := f} = ((review check_f38deb8c9401_14 e).1, f check_f38deb8c9401_14.subject) :=
  ⟨recorded_iff check_f38deb8c9401_14 e, outcome_independent check_f38deb8c9401_14 e f⟩
example : tests check_f38deb8c9401_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十四条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_d63fdf5fb53d_24 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_d63fdf5fb53d_24 (e : Evidence) (f : String → Fact) :
    ((review check_d63fdf5fb53d_24 e).1 = .recorded ↔
      check_d63fdf5fb53d_24.verbs ≠ [] ∧ e.scope check_d63fdf5fb53d_24.context = .yes ∧
      e.sameSubject check_d63fdf5fb53d_24.subject = .yes ∧
      ∀ v ∈ check_d63fdf5fb53d_24.verbs, e.measure v check_d63fdf5fb53d_24.subject = .yes) ∧
    review check_d63fdf5fb53d_24 {e with outcome := f} = ((review check_d63fdf5fb53d_24 e).1, f check_d63fdf5fb53d_24.subject) :=
  ⟨recorded_iff check_d63fdf5fb53d_24 e, outcome_independent check_d63fdf5fb53d_24 e f⟩
example : tests check_d63fdf5fb53d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第四条（节选）　全民阅读促进工作坚持政府主导、社会参与、资源共享和普惠大众的原则，建立健全服务保障体系，提高全民阅读服务质量。
制度和政策行动的记录与成效分核
-/
def check_e2c4a707c4fe_4 : Rule :=
  ⟨"全民阅读促进工作", ["坚持"], "政府主导、社会参与、资源共享和普惠大众的原则，建立健全服务保障体系，提高全民阅读服务质量"⟩
theorem rule_e2c4a707c4fe_4 (e : Evidence) (f : String → Fact) :
    ((review check_e2c4a707c4fe_4 e).1 = .recorded ↔
      check_e2c4a707c4fe_4.verbs ≠ [] ∧ e.scope check_e2c4a707c4fe_4.context = .yes ∧
      e.sameSubject check_e2c4a707c4fe_4.subject = .yes ∧
      ∀ v ∈ check_e2c4a707c4fe_4.verbs, e.measure v check_e2c4a707c4fe_4.subject = .yes) ∧
    review check_e2c4a707c4fe_4 {e with outcome := f} = ((review check_e2c4a707c4fe_4 e).1, f check_e2c4a707c4fe_4.subject) :=
  ⟨recorded_iff check_e2c4a707c4fe_4 e, outcome_independent check_e2c4a707c4fe_4 e f⟩
example : tests check_e2c4a707c4fe_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十条（节选）　发展农村水利事业，要采取节水措施，推行节水灌溉技术，实行计划用水、科学用水、节约用水。
制度和政策行动的记录与成效分核
-/
def check_0499cfb75e65_30 : Rule :=
  ⟨"发展农村水利事业，要采取节水措施，", ["推行"], "节水灌溉技术，实行计划用水、科学用水、节约用水"⟩
theorem rule_0499cfb75e65_30 (e : Evidence) (f : String → Fact) :
    ((review check_0499cfb75e65_30 e).1 = .recorded ↔
      check_0499cfb75e65_30.verbs ≠ [] ∧ e.scope check_0499cfb75e65_30.context = .yes ∧
      e.sameSubject check_0499cfb75e65_30.subject = .yes ∧
      ∀ v ∈ check_0499cfb75e65_30.verbs, e.measure v check_0499cfb75e65_30.subject = .yes) ∧
    review check_0499cfb75e65_30 {e with outcome := f} = ((review check_0499cfb75e65_30 e).1, f check_0499cfb75e65_30.subject) :=
  ⟨recorded_iff check_0499cfb75e65_30 e, outcome_independent check_0499cfb75e65_30 e f⟩
example : tests check_0499cfb75e65_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第五条（节选）　各级人民政府农业行政主管部门和乡（镇）农村经济经营管理机构是承包合同的管理机关，对承包合同实行统一管理。
制度和政策行动的记录与成效分核
-/
def check_4d9ebb1a4ac5_5 : Rule :=
  ⟨"各级人民政府农业行政主管部门和乡（镇）农村经济经营管理机构是承包合同的管理机关，对承包合同", ["实行"], "统一管理"⟩
theorem rule_4d9ebb1a4ac5_5 (e : Evidence) (f : String → Fact) :
    ((review check_4d9ebb1a4ac5_5 e).1 = .recorded ↔
      check_4d9ebb1a4ac5_5.verbs ≠ [] ∧ e.scope check_4d9ebb1a4ac5_5.context = .yes ∧
      e.sameSubject check_4d9ebb1a4ac5_5.subject = .yes ∧
      ∀ v ∈ check_4d9ebb1a4ac5_5.verbs, e.measure v check_4d9ebb1a4ac5_5.subject = .yes) ∧
    review check_4d9ebb1a4ac5_5 {e with outcome := f} = ((review check_4d9ebb1a4ac5_5 e).1, f check_4d9ebb1a4ac5_5.subject) :=
  ⟨recorded_iff check_4d9ebb1a4ac5_5 e, outcome_independent check_4d9ebb1a4ac5_5 e f⟩
example : tests check_4d9ebb1a4ac5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第三条（节选）　危险废物污染环境的防治，坚持预防为主、过程严管、污染担责的原则，促进危险废物减量化、资源化、无害化。
制度和政策行动的记录与成效分核
-/
def check_d09ea93f6dae_3 : Rule :=
  ⟨"危险废物污染环境的防治，", ["坚持"], "预防为主、过程严管、污染担责的原则，促进危险废物减量化、资源化、无害化"⟩
theorem rule_d09ea93f6dae_3 (e : Evidence) (f : String → Fact) :
    ((review check_d09ea93f6dae_3 e).1 = .recorded ↔
      check_d09ea93f6dae_3.verbs ≠ [] ∧ e.scope check_d09ea93f6dae_3.context = .yes ∧
      e.sameSubject check_d09ea93f6dae_3.subject = .yes ∧
      ∀ v ∈ check_d09ea93f6dae_3.verbs, e.measure v check_d09ea93f6dae_3.subject = .yes) ∧
    review check_d09ea93f6dae_3 {e with outcome := f} = ((review check_d09ea93f6dae_3 e).1, f check_d09ea93f6dae_3.subject) :=
  ⟨recorded_iff check_d09ea93f6dae_3 e, outcome_independent check_d09ea93f6dae_3 e f⟩
example : tests check_d09ea93f6dae_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四条（节选）　坚持中国共产党的领导，充分发扬社会主义民主，实行差额选举，严格依法办事，切实保障人民民主权利。
制度和政策行动的记录与成效分核
-/
def check_b609e7393bec_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党的领导，充分发扬社会主义民主，实行差额选举，严格依法办事，切实保障人民民主权利"⟩
theorem rule_b609e7393bec_4 (e : Evidence) (f : String → Fact) :
    ((review check_b609e7393bec_4 e).1 = .recorded ↔
      check_b609e7393bec_4.verbs ≠ [] ∧ e.scope check_b609e7393bec_4.context = .yes ∧
      e.sameSubject check_b609e7393bec_4.subject = .yes ∧
      ∀ v ∈ check_b609e7393bec_4.verbs, e.measure v check_b609e7393bec_4.subject = .yes) ∧
    review check_b609e7393bec_4 {e with outcome := f} = ((review check_b609e7393bec_4 e).1, f check_b609e7393bec_4.subject) :=
  ⟨recorded_iff check_b609e7393bec_4 e, outcome_independent check_b609e7393bec_4 e f⟩
example : tests check_b609e7393bec_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十条（节选）　代表根据本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席的统一安排，围绕本行政区域经济、政治、文化、社会、生态建设、关系人民群众切身利益和社会普遍关注的重大问题，开展有针对性的专题调研。
制度和政策行动的记录与成效分核
-/
def check_1ff4c66268bc_30 : Rule :=
  ⟨"代表根据本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席的统一安排，围绕本行政区域经济、政治、文化、社会、生态建设、关系人民群众切身利益和社会普遍关注的重大问题，", ["开展"], "有针对性的专题调研"⟩
theorem rule_1ff4c66268bc_30 (e : Evidence) (f : String → Fact) :
    ((review check_1ff4c66268bc_30 e).1 = .recorded ↔
      check_1ff4c66268bc_30.verbs ≠ [] ∧ e.scope check_1ff4c66268bc_30.context = .yes ∧
      e.sameSubject check_1ff4c66268bc_30.subject = .yes ∧
      ∀ v ∈ check_1ff4c66268bc_30.verbs, e.measure v check_1ff4c66268bc_30.subject = .yes) ∧
    review check_1ff4c66268bc_30 {e with outcome := f} = ((review check_1ff4c66268bc_30 e).1, f check_1ff4c66268bc_30.subject) :=
  ⟨recorded_iff check_1ff4c66268bc_30 e, outcome_independent check_1ff4c66268bc_30 e f⟩
example : tests check_1ff4c66268bc_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第三条（节选）　各级人民政府要重视少数民族教育，推进少数民族教育的改革与发展。
制度和政策行动的记录与成效分核
-/
def check_6fad89b6f5e2_3 : Rule :=
  ⟨"各级人民政府要重视少数民族教育，", ["推进"], "少数民族教育的改革与发展"⟩
theorem rule_6fad89b6f5e2_3 (e : Evidence) (f : String → Fact) :
    ((review check_6fad89b6f5e2_3 e).1 = .recorded ↔
      check_6fad89b6f5e2_3.verbs ≠ [] ∧ e.scope check_6fad89b6f5e2_3.context = .yes ∧
      e.sameSubject check_6fad89b6f5e2_3.subject = .yes ∧
      ∀ v ∈ check_6fad89b6f5e2_3.verbs, e.measure v check_6fad89b6f5e2_3.subject = .yes) ∧
    review check_6fad89b6f5e2_3 {e with outcome := f} = ((review check_6fad89b6f5e2_3 e).1, f check_6fad89b6f5e2_3.subject) :=
  ⟨recorded_iff check_6fad89b6f5e2_3 e, outcome_independent check_6fad89b6f5e2_3 e f⟩
example : tests check_6fad89b6f5e2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第十条（节选）　工会、共青团、妇联、残联以及其他社会组织，协助人民政府开展促进就业工作，引导和帮助劳动者实现就业，依法维护劳动者的劳动权利。
制度和政策行动的记录与成效分核
-/
def check_e90f7417c287_10 : Rule :=
  ⟨"工会、共青团、妇联、残联以及其他社会组织，协助人民政府", ["开展"], "促进就业工作，引导和帮助劳动者实现就业，依法维护劳动者的劳动权利"⟩
theorem rule_e90f7417c287_10 (e : Evidence) (f : String → Fact) :
    ((review check_e90f7417c287_10 e).1 = .recorded ↔
      check_e90f7417c287_10.verbs ≠ [] ∧ e.scope check_e90f7417c287_10.context = .yes ∧
      e.sameSubject check_e90f7417c287_10.subject = .yes ∧
      ∀ v ∈ check_e90f7417c287_10.verbs, e.measure v check_e90f7417c287_10.subject = .yes) ∧
    review check_e90f7417c287_10 {e with outcome := f} = ((review check_e90f7417c287_10 e).1, f check_e90f7417c287_10.subject) :=
  ⟨recorded_iff check_e90f7417c287_10 e, outcome_independent check_e90f7417c287_10 e f⟩
example : tests check_e90f7417c287_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第三条（节选）　性病防治实行预防为主，防治结合、综合治理的方针。
制度和政策行动的记录与成效分核
-/
def check_6af593f55ae3_3 : Rule :=
  ⟨"性病防治", ["实行"], "预防为主，防治结合、综合治理的方针"⟩
theorem rule_6af593f55ae3_3 (e : Evidence) (f : String → Fact) :
    ((review check_6af593f55ae3_3 e).1 = .recorded ↔
      check_6af593f55ae3_3.verbs ≠ [] ∧ e.scope check_6af593f55ae3_3.context = .yes ∧
      e.sameSubject check_6af593f55ae3_3.subject = .yes ∧
      ∀ v ∈ check_6af593f55ae3_3.verbs, e.measure v check_6af593f55ae3_3.subject = .yes) ∧
    review check_6af593f55ae3_3 {e with outcome := f} = ((review check_6af593f55ae3_3 e).1, f check_6af593f55ae3_3.subject) :=
  ⟨recorded_iff check_6af593f55ae3_3 e, outcome_independent check_6af593f55ae3_3 e f⟩
example : tests check_6af593f55ae3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十二条（节选）　但涉及国家安全或者重大利益需要保密的技术和国家实行许可证制度的技术进入技术市场，以及向境外出口技术或者向外商投资企业转让技术，按照《中华人民共和国科学技术进步法》《中华人民共和国对外贸易法》等相关规定执行。
制度和政策行动的记录与成效分核
-/
def check_aa89eb196cb2_12 : Rule :=
  ⟨"但涉及国家安全或者重大利益需要保密的技术和国家", ["实行"], "许可证制度的技术进入技术市场，以及向境外出口技术或者向外商投资企业转让技术，按照《中华人民共和国科学技术进步法》《中华人民共和国对外贸易法》等相关规定执行"⟩
theorem rule_aa89eb196cb2_12 (e : Evidence) (f : String → Fact) :
    ((review check_aa89eb196cb2_12 e).1 = .recorded ↔
      check_aa89eb196cb2_12.verbs ≠ [] ∧ e.scope check_aa89eb196cb2_12.context = .yes ∧
      e.sameSubject check_aa89eb196cb2_12.subject = .yes ∧
      ∀ v ∈ check_aa89eb196cb2_12.verbs, e.measure v check_aa89eb196cb2_12.subject = .yes) ∧
    review check_aa89eb196cb2_12 {e with outcome := f} = ((review check_aa89eb196cb2_12 e).1, f check_aa89eb196cb2_12.subject) :=
  ⟨recorded_iff check_aa89eb196cb2_12 e, outcome_independent check_aa89eb196cb2_12 e f⟩
example : tests check_aa89eb196cb2_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十一条（节选）　提名投票时，设立秘密写票处。
制度和政策行动的记录与成效分核
-/
def check_7844bf58a150_21 : Rule :=
  ⟨"提名投票时，", ["设立"], "秘密写票处"⟩
theorem rule_7844bf58a150_21 (e : Evidence) (f : String → Fact) :
    ((review check_7844bf58a150_21 e).1 = .recorded ↔
      check_7844bf58a150_21.verbs ≠ [] ∧ e.scope check_7844bf58a150_21.context = .yes ∧
      e.sameSubject check_7844bf58a150_21.subject = .yes ∧
      ∀ v ∈ check_7844bf58a150_21.verbs, e.measure v check_7844bf58a150_21.subject = .yes) ∧
    review check_7844bf58a150_21 {e with outcome := f} = ((review check_7844bf58a150_21 e).1, f check_7844bf58a150_21.subject) :=
  ⟨recorded_iff check_7844bf58a150_21 e, outcome_independent check_7844bf58a150_21 e f⟩
example : tests check_7844bf58a150_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第四条（节选）　林地保护管理，依据国家有关法律法规实行林地登记发证制度和林地用途管制制度。
制度和政策行动的记录与成效分核
-/
def check_ab302f4a14e9_4 : Rule :=
  ⟨"林地保护管理，依据国家有关法律法规", ["实行"], "林地登记发证制度和林地用途管制制度"⟩
theorem rule_ab302f4a14e9_4 (e : Evidence) (f : String → Fact) :
    ((review check_ab302f4a14e9_4 e).1 = .recorded ↔
      check_ab302f4a14e9_4.verbs ≠ [] ∧ e.scope check_ab302f4a14e9_4.context = .yes ∧
      e.sameSubject check_ab302f4a14e9_4.subject = .yes ∧
      ∀ v ∈ check_ab302f4a14e9_4.verbs, e.measure v check_ab302f4a14e9_4.subject = .yes) ∧
    review check_ab302f4a14e9_4 {e with outcome := f} = ((review check_ab302f4a14e9_4 e).1, f check_ab302f4a14e9_4.subject) :=
  ⟨recorded_iff check_ab302f4a14e9_4 e, outcome_independent check_ab302f4a14e9_4 e f⟩
example : tests check_ab302f4a14e9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第六条（节选）　加强林业教育和科学研究，积极培养林业技术人才，努力改善科研条件，不断提高林业科学技术水平。
制度和政策行动的记录与成效分核
-/
def check_686679d1da66_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "林业教育和科学研究，积极培养林业技术人才，努力改善科研条件，不断提高林业科学技术水平"⟩
theorem rule_686679d1da66_6 (e : Evidence) (f : String → Fact) :
    ((review check_686679d1da66_6 e).1 = .recorded ↔
      check_686679d1da66_6.verbs ≠ [] ∧ e.scope check_686679d1da66_6.context = .yes ∧
      e.sameSubject check_686679d1da66_6.subject = .yes ∧
      ∀ v ∈ check_686679d1da66_6.verbs, e.measure v check_686679d1da66_6.subject = .yes) ∧
    review check_686679d1da66_6 {e with outcome := f} = ((review check_686679d1da66_6 e).1, f check_686679d1da66_6.subject) :=
  ⟨recorded_iff check_686679d1da66_6 e, outcome_independent check_686679d1da66_6 e f⟩
example : tests check_686679d1da66_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十四条（节选）　各级人民政府应按照“预防为主，积极消灭”的方针，制定森林防火措施，切实做好森林火灾的预防和扑救工作。
制度和政策行动的记录与成效分核
-/
def check_686679d1da66_24 : Rule :=
  ⟨"各级人民政府应按照“预防为主，积极消灭”的方针，", ["制定"], "森林防火措施，切实做好森林火灾的预防和扑救工作"⟩
theorem rule_686679d1da66_24 (e : Evidence) (f : String → Fact) :
    ((review check_686679d1da66_24 e).1 = .recorded ↔
      check_686679d1da66_24.verbs ≠ [] ∧ e.scope check_686679d1da66_24.context = .yes ∧
      e.sameSubject check_686679d1da66_24.subject = .yes ∧
      ∀ v ∈ check_686679d1da66_24.verbs, e.measure v check_686679d1da66_24.subject = .yes) ∧
    review check_686679d1da66_24 {e with outcome := f} = ((review check_686679d1da66_24 e).1, f check_686679d1da66_24.subject) :=
  ⟨recorded_iff check_686679d1da66_24 e, outcome_independent check_686679d1da66_24 e f⟩
example : tests check_686679d1da66_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十九条（节选）　封山育林区由县（市）人民政府明令公布，设立标志，注明四至、面积、封山时间和封育类型。
制度和政策行动的记录与成效分核
-/
def check_686679d1da66_39 : Rule :=
  ⟨"封山育林区由县（市）人民政府明令公布，", ["设立"], "标志，注明四至、面积、封山时间和封育类型"⟩
theorem rule_686679d1da66_39 (e : Evidence) (f : String → Fact) :
    ((review check_686679d1da66_39 e).1 = .recorded ↔
      check_686679d1da66_39.verbs ≠ [] ∧ e.scope check_686679d1da66_39.context = .yes ∧
      e.sameSubject check_686679d1da66_39.subject = .yes ∧
      ∀ v ∈ check_686679d1da66_39.verbs, e.measure v check_686679d1da66_39.subject = .yes) ∧
    review check_686679d1da66_39 {e with outcome := f} = ((review check_686679d1da66_39 e).1, f check_686679d1da66_39.subject) :=
  ⟨recorded_iff check_686679d1da66_39 e, outcome_independent check_686679d1da66_39 e f⟩
example : tests check_686679d1da66_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二条（节选）　民族团结进步事业坚持中国共产党的全面领导，高举中国特色社会主义伟大旗帜，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，巩固各民族团结奋斗的共同思想政治基础，坚定不移走中国特色解决民族问题的正确道路，为强国建设、民族复兴凝聚吉林力量。
制度和政策行动的记录与成效分核
-/
def check_a981f432ac65_2 : Rule :=
  ⟨"民族团结进步事业", ["坚持"], "中国共产党的全面领导，高举中国特色社会主义伟大旗帜，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，巩固各民族团结奋斗的共同思想政治基础，坚定不移走中国特色解决民族问题的正确道路，为强国建设、民族复兴凝聚吉林力量"⟩
theorem rule_a981f432ac65_2 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_2 e).1 = .recorded ↔
      check_a981f432ac65_2.verbs ≠ [] ∧ e.scope check_a981f432ac65_2.context = .yes ∧
      e.sameSubject check_a981f432ac65_2.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_2.verbs, e.measure v check_a981f432ac65_2.subject = .yes) ∧
    review check_a981f432ac65_2 {e with outcome := f} = ((review check_a981f432ac65_2 e).1, f check_a981f432ac65_2.subject) :=
  ⟨recorded_iff check_a981f432ac65_2 e, outcome_independent check_a981f432ac65_2 e f⟩
example : tests check_a981f432ac65_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十八条（节选）　坚持以社会主义核心价值观为引领，深化爱国主义、集体主义、社会主义教育，引导各族群众弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
制度和政策行动的记录与成效分核
-/
def check_a981f432ac65_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "以社会主义核心价值观为引领，深化爱国主义、集体主义、社会主义教育，引导各族群众弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同"⟩
theorem rule_a981f432ac65_18 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_18 e).1 = .recorded ↔
      check_a981f432ac65_18.verbs ≠ [] ∧ e.scope check_a981f432ac65_18.context = .yes ∧
      e.sameSubject check_a981f432ac65_18.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_18.verbs, e.measure v check_a981f432ac65_18.subject = .yes) ∧
    review check_a981f432ac65_18 {e with outcome := f} = ((review check_a981f432ac65_18 e).1, f check_a981f432ac65_18.subject) :=
  ⟨recorded_iff check_a981f432ac65_18 e, outcome_independent check_a981f432ac65_18 e f⟩
example : tests check_a981f432ac65_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第六条（节选）　推行河湖警长制，加强河湖治安管理和行政执法保障，严厉打击涉河湖违法犯罪行为。
制度和政策行动的记录与成效分核
-/
def check_9a0e18412545_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "河湖警长制，加强河湖治安管理和行政执法保障，严厉打击涉河湖违法犯罪行为"⟩
theorem rule_9a0e18412545_6 (e : Evidence) (f : String → Fact) :
    ((review check_9a0e18412545_6 e).1 = .recorded ↔
      check_9a0e18412545_6.verbs ≠ [] ∧ e.scope check_9a0e18412545_6.context = .yes ∧
      e.sameSubject check_9a0e18412545_6.subject = .yes ∧
      ∀ v ∈ check_9a0e18412545_6.verbs, e.measure v check_9a0e18412545_6.subject = .yes) ∧
    review check_9a0e18412545_6 {e with outcome := f} = ((review check_9a0e18412545_6 e).1, f check_9a0e18412545_6.subject) :=
  ⟨recorded_iff check_9a0e18412545_6 e, outcome_independent check_9a0e18412545_6 e f⟩
example : tests check_9a0e18412545_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十六条（节选）　按照分级管理的原则，上级行政区域对下一级行政区域实施河湖长制工作，实行差异化考核评价。
制度和政策行动的记录与成效分核
-/
def check_9a0e18412545_36 : Rule :=
  ⟨"按照分级管理的原则，上级行政区域对下一级行政区域实施河湖长制工作，", ["实行"], "差异化考核评价"⟩
theorem rule_9a0e18412545_36 (e : Evidence) (f : String → Fact) :
    ((review check_9a0e18412545_36 e).1 = .recorded ↔
      check_9a0e18412545_36.verbs ≠ [] ∧ e.scope check_9a0e18412545_36.context = .yes ∧
      e.sameSubject check_9a0e18412545_36.subject = .yes ∧
      ∀ v ∈ check_9a0e18412545_36.verbs, e.measure v check_9a0e18412545_36.subject = .yes) ∧
    review check_9a0e18412545_36 {e with outcome := f} = ((review check_9a0e18412545_36 e).1, f check_9a0e18412545_36.subject) :=
  ⟨recorded_iff check_9a0e18412545_36 e, outcome_independent check_9a0e18412545_36 e f⟩
example : tests check_9a0e18412545_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十九条（节选）　河道清障实行“谁设障，谁清除”的原则。
制度和政策行动的记录与成效分核
-/
def check_01dab53e3469_29 : Rule :=
  ⟨"河道清障", ["实行"], "“谁设障，谁清除”的原则"⟩
theorem rule_01dab53e3469_29 (e : Evidence) (f : String → Fact) :
    ((review check_01dab53e3469_29 e).1 = .recorded ↔
      check_01dab53e3469_29.verbs ≠ [] ∧ e.scope check_01dab53e3469_29.context = .yes ∧
      e.sameSubject check_01dab53e3469_29.subject = .yes ∧
      ∀ v ∈ check_01dab53e3469_29.verbs, e.measure v check_01dab53e3469_29.subject = .yes) ∧
    review check_01dab53e3469_29 {e with outcome := f} = ((review check_01dab53e3469_29 e).1, f check_01dab53e3469_29.subject) :=
  ⟨recorded_iff check_01dab53e3469_29 e, outcome_independent check_01dab53e3469_29 e f⟩
example : tests check_01dab53e3469_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第七条（节选）　鼓励畜禽就地屠宰，引导畜禽屠宰厂向养殖主产区转移，推动畜禽养殖、屠宰、加工、配送、销售一体化发展，推行标准化屠宰，开展屠宰标准化示范创建，支持建设冷链流通和配送体系。
制度和政策行动的记录与成效分核
-/
def check_4345d502c9a6_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "畜禽就地屠宰，引导畜禽屠宰厂向养殖主产区转移，推动畜禽养殖、屠宰、加工、配送、销售一体化发展，推行标准化屠宰，开展屠宰标准化示范创建，支持建设冷链流通和配送体系"⟩
theorem rule_4345d502c9a6_7 (e : Evidence) (f : String → Fact) :
    ((review check_4345d502c9a6_7 e).1 = .recorded ↔
      check_4345d502c9a6_7.verbs ≠ [] ∧ e.scope check_4345d502c9a6_7.context = .yes ∧
      e.sameSubject check_4345d502c9a6_7.subject = .yes ∧
      ∀ v ∈ check_4345d502c9a6_7.verbs, e.measure v check_4345d502c9a6_7.subject = .yes) ∧
    review check_4345d502c9a6_7 {e with outcome := f} = ((review check_4345d502c9a6_7 e).1, f check_4345d502c9a6_7.subject) :=
  ⟨recorded_iff check_4345d502c9a6_7 e, outcome_independent check_4345d502c9a6_7 e f⟩
example : tests check_4345d502c9a6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第三条（节选）　矿产资源实行统一规划、合理开发、综合利用，坚持在保护中开发，在开发中保护的原则。
制度和政策行动的记录与成效分核
-/
def check_60f8bc77ca1d_3 : Rule :=
  ⟨"矿产资源", ["实行"], "统一规划、合理开发、综合利用，坚持在保护中开发，在开发中保护的原则"⟩
theorem rule_60f8bc77ca1d_3 (e : Evidence) (f : String → Fact) :
    ((review check_60f8bc77ca1d_3 e).1 = .recorded ↔
      check_60f8bc77ca1d_3.verbs ≠ [] ∧ e.scope check_60f8bc77ca1d_3.context = .yes ∧
      e.sameSubject check_60f8bc77ca1d_3.subject = .yes ∧
      ∀ v ∈ check_60f8bc77ca1d_3.verbs, e.measure v check_60f8bc77ca1d_3.subject = .yes) ∧
    review check_60f8bc77ca1d_3 {e with outcome := f} = ((review check_60f8bc77ca1d_3 e).1, f check_60f8bc77ca1d_3.subject) :=
  ⟨recorded_iff check_60f8bc77ca1d_3 e, outcome_independent check_60f8bc77ca1d_3 e f⟩
example : tests check_60f8bc77ca1d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三条（节选）　禁毒工作实行政府统一领导，有关部门各负其责，社会力量广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_d544f69c1a05_3 : Rule :=
  ⟨"禁毒工作", ["实行"], "政府统一领导，有关部门各负其责，社会力量广泛参与的工作机制"⟩
theorem rule_d544f69c1a05_3 (e : Evidence) (f : String → Fact) :
    ((review check_d544f69c1a05_3 e).1 = .recorded ↔
      check_d544f69c1a05_3.verbs ≠ [] ∧ e.scope check_d544f69c1a05_3.context = .yes ∧
      e.sameSubject check_d544f69c1a05_3.subject = .yes ∧
      ∀ v ∈ check_d544f69c1a05_3.verbs, e.measure v check_d544f69c1a05_3.subject = .yes) ∧
    review check_d544f69c1a05_3 {e with outcome := f} = ((review check_d544f69c1a05_3 e).1, f check_d544f69c1a05_3.subject) :=
  ⟨recorded_iff check_d544f69c1a05_3 e, outcome_independent check_d544f69c1a05_3 e f⟩
example : tests check_d544f69c1a05_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十九条（节选）　鼓励企业为戒毒康复人员提供就业岗位。
制度和政策行动的记录与成效分核
-/
def check_d544f69c1a05_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业为戒毒康复人员提供就业岗位"⟩
theorem rule_d544f69c1a05_29 (e : Evidence) (f : String → Fact) :
    ((review check_d544f69c1a05_29 e).1 = .recorded ↔
      check_d544f69c1a05_29.verbs ≠ [] ∧ e.scope check_d544f69c1a05_29.context = .yes ∧
      e.sameSubject check_d544f69c1a05_29.subject = .yes ∧
      ∀ v ∈ check_d544f69c1a05_29.verbs, e.measure v check_d544f69c1a05_29.subject = .yes) ∧
    review check_d544f69c1a05_29 {e with outcome := f} = ((review check_d544f69c1a05_29 e).1, f check_d544f69c1a05_29.subject) :=
  ⟨recorded_iff check_d544f69c1a05_29 e, outcome_independent check_d544f69c1a05_29 e f⟩
example : tests check_d544f69c1a05_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第四条（节选）　科协组织科学技术工作者围绕地方经济和社会发展以及科学技术进步，开展科学技术的普及与推广，科学技术的咨询与服务，科学技术的研究与开发以及学术交流等工作。
制度和政策行动的记录与成效分核
-/
def check_574836463789_4 : Rule :=
  ⟨"科协组织科学技术工作者围绕地方经济和社会发展以及科学技术进步，", ["开展"], "科学技术的普及与推广，科学技术的咨询与服务，科学技术的研究与开发以及学术交流等工作"⟩
theorem rule_574836463789_4 (e : Evidence) (f : String → Fact) :
    ((review check_574836463789_4 e).1 = .recorded ↔
      check_574836463789_4.verbs ≠ [] ∧ e.scope check_574836463789_4.context = .yes ∧
      e.sameSubject check_574836463789_4.subject = .yes ∧
      ∀ v ∈ check_574836463789_4.verbs, e.measure v check_574836463789_4.subject = .yes) ∧
    review check_574836463789_4 {e with outcome := f} = ((review check_574836463789_4 e).1, f check_574836463789_4.subject) :=
  ⟨recorded_iff check_574836463789_4 e, outcome_independent check_574836463789_4 e f⟩
example : tests check_574836463789_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十六条（节选）　科协依法开展国内外民间的科学技术交流与合作，促进同国际科学技术组织、学术团体以及科学技术工作者的友好交往。
制度和政策行动的记录与成效分核
-/
def check_574836463789_16 : Rule :=
  ⟨"科协依法", ["开展"], "国内外民间的科学技术交流与合作，促进同国际科学技术组织、学术团体以及科学技术工作者的友好交往"⟩
theorem rule_574836463789_16 (e : Evidence) (f : String → Fact) :
    ((review check_574836463789_16 e).1 = .recorded ↔
      check_574836463789_16.verbs ≠ [] ∧ e.scope check_574836463789_16.context = .yes ∧
      e.sameSubject check_574836463789_16.subject = .yes ∧
      ∀ v ∈ check_574836463789_16.verbs, e.measure v check_574836463789_16.subject = .yes) ∧
    review check_574836463789_16 {e with outcome := f} = ((review check_574836463789_16 e).1, f check_574836463789_16.subject) :=
  ⟨recorded_iff check_574836463789_16 e, outcome_independent check_574836463789_16 e f⟩
example : tests check_574836463789_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三条（节选）　坚持中国共产党对科学技术事业的全面领导。
制度和政策行动的记录与成效分核
-/
def check_513a1b55672b_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对科学技术事业的全面领导"⟩
theorem rule_513a1b55672b_3 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_3 e).1 = .recorded ↔
      check_513a1b55672b_3.verbs ≠ [] ∧ e.scope check_513a1b55672b_3.context = .yes ∧
      e.sameSubject check_513a1b55672b_3.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_3.verbs, e.measure v check_513a1b55672b_3.subject = .yes) ∧
    review check_513a1b55672b_3 {e with outcome := f} = ((review check_513a1b55672b_3 e).1, f check_513a1b55672b_3.subject) :=
  ⟨recorded_iff check_513a1b55672b_3 e, outcome_independent check_513a1b55672b_3 e f⟩
example : tests check_513a1b55672b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十三条（节选）　营造尊重人才、爱护人才的社会环境，落实引进人才的优惠政策，完善培养人才、聘用人才的制度体系。
制度和政策行动的记录与成效分核
-/
def check_513a1b55672b_43 : Rule :=
  ⟨"营造尊重人才、爱护人才的社会环境，", ["落实"], "引进人才的优惠政策，完善培养人才、聘用人才的制度体系"⟩
theorem rule_513a1b55672b_43 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_43 e).1 = .recorded ↔
      check_513a1b55672b_43.verbs ≠ [] ∧ e.scope check_513a1b55672b_43.context = .yes ∧
      e.sameSubject check_513a1b55672b_43.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_43.verbs, e.measure v check_513a1b55672b_43.subject = .yes) ∧
    review check_513a1b55672b_43 {e with outcome := f} = ((review check_513a1b55672b_43 e).1, f check_513a1b55672b_43.subject) :=
  ⟨recorded_iff check_513a1b55672b_43 e, outcome_independent check_513a1b55672b_43 e f⟩
example : tests check_513a1b55672b_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第六条（节选）　省红十字会在中国红十字会总会指导下，依法发展同国外红十字会和红新月会的友好合作关系，加强同香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，开展省际间红十字会的协作。
制度和政策行动的记录与成效分核
-/
def check_bdbe34b4f9a2_6 : Rule :=
  ⟨"省红十字会在中国红十字会总会指导下，依法发展同国外红十字会和红新月会的友好合作关系，", ["加强"], "同香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，开展省际间红十字会的协作"⟩
theorem rule_bdbe34b4f9a2_6 (e : Evidence) (f : String → Fact) :
    ((review check_bdbe34b4f9a2_6 e).1 = .recorded ↔
      check_bdbe34b4f9a2_6.verbs ≠ [] ∧ e.scope check_bdbe34b4f9a2_6.context = .yes ∧
      e.sameSubject check_bdbe34b4f9a2_6.subject = .yes ∧
      ∀ v ∈ check_bdbe34b4f9a2_6.verbs, e.measure v check_bdbe34b4f9a2_6.subject = .yes) ∧
    review check_bdbe34b4f9a2_6 {e with outcome := f} = ((review check_bdbe34b4f9a2_6 e).1, f check_bdbe34b4f9a2_6.subject) :=
  ⟨recorded_iff check_bdbe34b4f9a2_6 e, outcome_independent check_bdbe34b4f9a2_6 e f⟩
example : tests check_bdbe34b4f9a2_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第六条（节选）　红色资源保护传承联席会议设立专家委员会，对红色资源保护传承相关工作进行咨询、论证、评审和专业指导。
制度和政策行动的记录与成效分核
-/
def check_72d025b3457e_6 : Rule :=
  ⟨"红色资源保护传承联席会议", ["设立"], "专家委员会，对红色资源保护传承相关工作进行咨询、论证、评审和专业指导"⟩
theorem rule_72d025b3457e_6 (e : Evidence) (f : String → Fact) :
    ((review check_72d025b3457e_6 e).1 = .recorded ↔
      check_72d025b3457e_6.verbs ≠ [] ∧ e.scope check_72d025b3457e_6.context = .yes ∧
      e.sameSubject check_72d025b3457e_6.subject = .yes ∧
      ∀ v ∈ check_72d025b3457e_6.verbs, e.measure v check_72d025b3457e_6.subject = .yes) ∧
    review check_72d025b3457e_6 {e with outcome := f} = ((review check_72d025b3457e_6 e).1, f check_72d025b3457e_6.subject) :=
  ⟨recorded_iff check_72d025b3457e_6 e, outcome_independent check_72d025b3457e_6 e f⟩
example : tests check_72d025b3457e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第三条（节选）　耕地质量保护实行政府主导、所有者和使用者为主体、多元投入、全面规划、用养并重、综合治理的原则。
制度和政策行动的记录与成效分核
-/
def check_aed8d7f8c4bc_3 : Rule :=
  ⟨"耕地质量保护", ["实行"], "政府主导、所有者和使用者为主体、多元投入、全面规划、用养并重、综合治理的原则"⟩
theorem rule_aed8d7f8c4bc_3 (e : Evidence) (f : String → Fact) :
    ((review check_aed8d7f8c4bc_3 e).1 = .recorded ↔
      check_aed8d7f8c4bc_3.verbs ≠ [] ∧ e.scope check_aed8d7f8c4bc_3.context = .yes ∧
      e.sameSubject check_aed8d7f8c4bc_3.subject = .yes ∧
      ∀ v ∈ check_aed8d7f8c4bc_3.verbs, e.measure v check_aed8d7f8c4bc_3.subject = .yes) ∧
    review check_aed8d7f8c4bc_3 {e with outcome := f} = ((review check_aed8d7f8c4bc_3 e).1, f check_aed8d7f8c4bc_3.subject) :=
  ⟨recorded_iff check_aed8d7f8c4bc_3 e, outcome_independent check_aed8d7f8c4bc_3 e f⟩
example : tests check_aed8d7f8c4bc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第五条（节选）　校企合作实行校企双主体主导并实施、政府推动、行业指导、社会参与的合作机制。
制度和政策行动的记录与成效分核
-/
def check_0cf2fb8e93ea_5 : Rule :=
  ⟨"校企合作", ["实行"], "校企双主体主导并实施、政府推动、行业指导、社会参与的合作机制"⟩
theorem rule_0cf2fb8e93ea_5 (e : Evidence) (f : String → Fact) :
    ((review check_0cf2fb8e93ea_5 e).1 = .recorded ↔
      check_0cf2fb8e93ea_5.verbs ≠ [] ∧ e.scope check_0cf2fb8e93ea_5.context = .yes ∧
      e.sameSubject check_0cf2fb8e93ea_5.subject = .yes ∧
      ∀ v ∈ check_0cf2fb8e93ea_5.verbs, e.measure v check_0cf2fb8e93ea_5.subject = .yes) ∧
    review check_0cf2fb8e93ea_5 {e with outcome := f} = ((review check_0cf2fb8e93ea_5 e).1, f check_0cf2fb8e93ea_5.subject) :=
  ⟨recorded_iff check_0cf2fb8e93ea_5 e, outcome_independent check_0cf2fb8e93ea_5 e f⟩
example : tests check_0cf2fb8e93ea_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三条（节选）　艾滋病防治工作坚持预防为主、防治结合的方针，建立政府组织领导、部门各负其责、全社会共同参与的机制，采取加强宣传教育、行为干预和关怀救助等措施，实行综合防治。
制度和政策行动的记录与成效分核
-/
def check_5bf8b144e547_3 : Rule :=
  ⟨"艾滋病防治工作", ["坚持"], "预防为主、防治结合的方针，建立政府组织领导、部门各负其责、全社会共同参与的机制，采取加强宣传教育、行为干预和关怀救助等措施，实行综合防治"⟩
theorem rule_5bf8b144e547_3 (e : Evidence) (f : String → Fact) :
    ((review check_5bf8b144e547_3 e).1 = .recorded ↔
      check_5bf8b144e547_3.verbs ≠ [] ∧ e.scope check_5bf8b144e547_3.context = .yes ∧
      e.sameSubject check_5bf8b144e547_3.subject = .yes ∧
      ∀ v ∈ check_5bf8b144e547_3.verbs, e.measure v check_5bf8b144e547_3.subject = .yes) ∧
    review check_5bf8b144e547_3 {e with outcome := f} = ((review check_5bf8b144e547_3 e).1, f check_5bf8b144e547_3.subject) :=
  ⟨recorded_iff check_5bf8b144e547_3 e, outcome_independent check_5bf8b144e547_3 e f⟩
example : tests check_5bf8b144e547_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第四条（节选）　节能工作实行政府引导、市场运作、科技推动和社会参与的原则，坚持节能与社会经济发展相互促进。
制度和政策行动的记录与成效分核
-/
def check_208942c30fe6_4 : Rule :=
  ⟨"节能工作", ["实行"], "政府引导、市场运作、科技推动和社会参与的原则，坚持节能与社会经济发展相互促进"⟩
theorem rule_208942c30fe6_4 (e : Evidence) (f : String → Fact) :
    ((review check_208942c30fe6_4 e).1 = .recorded ↔
      check_208942c30fe6_4.verbs ≠ [] ∧ e.scope check_208942c30fe6_4.context = .yes ∧
      e.sameSubject check_208942c30fe6_4.subject = .yes ∧
      ∀ v ∈ check_208942c30fe6_4.verbs, e.measure v check_208942c30fe6_4.subject = .yes) ∧
    review check_208942c30fe6_4 {e with outcome := f} = ((review check_208942c30fe6_4 e).1, f check_208942c30fe6_4.subject) :=
  ⟨recorded_iff check_208942c30fe6_4 e, outcome_independent check_208942c30fe6_4 e f⟩
example : tests check_208942c30fe6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第六条（节选）　依法实行药品上市许可持有人制度。
制度和政策行动的记录与成效分核
-/
def check_2ec210b2fe84_6 : Rule :=
  ⟨"依法", ["实行"], "药品上市许可持有人制度"⟩
theorem rule_2ec210b2fe84_6 (e : Evidence) (f : String → Fact) :
    ((review check_2ec210b2fe84_6 e).1 = .recorded ↔
      check_2ec210b2fe84_6.verbs ≠ [] ∧ e.scope check_2ec210b2fe84_6.context = .yes ∧
      e.sameSubject check_2ec210b2fe84_6.subject = .yes ∧
      ∀ v ∈ check_2ec210b2fe84_6.verbs, e.measure v check_2ec210b2fe84_6.subject = .yes) ∧
    review check_2ec210b2fe84_6 {e with outcome := f} = ((review check_2ec210b2fe84_6 e).1, f check_2ec210b2fe84_6.subject) :=
  ⟨recorded_iff check_2ec210b2fe84_6 e, outcome_independent check_2ec210b2fe84_6 e f⟩
example : tests check_2ec210b2fe84_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第六十九条（节选）　严格控制地下水资源开发，加强地下水监测，实行地下水取用水量和水位控制，保障地下水合理水位。
制度和政策行动的记录与成效分核
-/
def check_219ff7648ca9_69 : Rule :=
  ⟨"严格控制地下水资源开发，", ["加强"], "地下水监测，实行地下水取用水量和水位控制，保障地下水合理水位"⟩
theorem rule_219ff7648ca9_69 (e : Evidence) (f : String → Fact) :
    ((review check_219ff7648ca9_69 e).1 = .recorded ↔
      check_219ff7648ca9_69.verbs ≠ [] ∧ e.scope check_219ff7648ca9_69.context = .yes ∧
      e.sameSubject check_219ff7648ca9_69.subject = .yes ∧
      ∀ v ∈ check_219ff7648ca9_69.verbs, e.measure v check_219ff7648ca9_69.subject = .yes) ∧
    review check_219ff7648ca9_69 {e with outcome := f} = ((review check_219ff7648ca9_69 e).1, f check_219ff7648ca9_69.subject) :=
  ⟨recorded_iff check_219ff7648ca9_69 e, outcome_independent check_219ff7648ca9_69 e f⟩
example : tests check_219ff7648ca9_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三条（节选）　防汛工作实行“安全第一、常备不懈、以防为主、全力抢险”的方针，遵循团结协作和局部利益服从全局利益的原则。
制度和政策行动的记录与成效分核
-/
def check_b7f3355d82a7_3 : Rule :=
  ⟨"防汛工作", ["实行"], "“安全第一、常备不懈、以防为主、全力抢险”的方针，遵循团结协作和局部利益服从全局利益的原则"⟩
theorem rule_b7f3355d82a7_3 (e : Evidence) (f : String → Fact) :
    ((review check_b7f3355d82a7_3 e).1 = .recorded ↔
      check_b7f3355d82a7_3.verbs ≠ [] ∧ e.scope check_b7f3355d82a7_3.context = .yes ∧
      e.sameSubject check_b7f3355d82a7_3.subject = .yes ∧
      ∀ v ∈ check_b7f3355d82a7_3.verbs, e.measure v check_b7f3355d82a7_3.subject = .yes) ∧
    review check_b7f3355d82a7_3 {e with outcome := f} = ((review check_b7f3355d82a7_3 e).1, f check_b7f3355d82a7_3.subject) :=
  ⟨recorded_iff check_b7f3355d82a7_3 e, outcome_independent check_b7f3355d82a7_3 e f⟩
example : tests check_b7f3355d82a7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第六条（节选）　县级以上人民政府设立防讯指挥机构，其办事机构设在同级水行政主管部门。
制度和政策行动的记录与成效分核
-/
def check_b7f3355d82a7_6 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "防讯指挥机构，其办事机构设在同级水行政主管部门"⟩
theorem rule_b7f3355d82a7_6 (e : Evidence) (f : String → Fact) :
    ((review check_b7f3355d82a7_6 e).1 = .recorded ↔
      check_b7f3355d82a7_6.verbs ≠ [] ∧ e.scope check_b7f3355d82a7_6.context = .yes ∧
      e.sameSubject check_b7f3355d82a7_6.subject = .yes ∧
      ∀ v ∈ check_b7f3355d82a7_6.verbs, e.measure v check_b7f3355d82a7_6.subject = .yes) ∧
    review check_b7f3355d82a7_6 {e with outcome := f} = ((review check_b7f3355d82a7_6 e).1, f check_b7f3355d82a7_6.subject) :=
  ⟨recorded_iff check_b7f3355d82a7_6 e, outcome_independent check_b7f3355d82a7_6 e f⟩
example : tests check_b7f3355d82a7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十一条（节选）　食品小作坊、小餐饮店、小食杂店实行登记管理，食品摊贩实行备案管理。
制度和政策行动的记录与成效分核
-/
def check_3ca79ad0afe8_11 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店", ["实行"], "登记管理，食品摊贩实行备案管理"⟩
theorem rule_3ca79ad0afe8_11 (e : Evidence) (f : String → Fact) :
    ((review check_3ca79ad0afe8_11 e).1 = .recorded ↔
      check_3ca79ad0afe8_11.verbs ≠ [] ∧ e.scope check_3ca79ad0afe8_11.context = .yes ∧
      e.sameSubject check_3ca79ad0afe8_11.subject = .yes ∧
      ∀ v ∈ check_3ca79ad0afe8_11.verbs, e.measure v check_3ca79ad0afe8_11.subject = .yes) ∧
    review check_3ca79ad0afe8_11 {e with outcome := f} = ((review check_3ca79ad0afe8_11 e).1, f check_3ca79ad0afe8_11.subject) :=
  ⟨recorded_iff check_3ca79ad0afe8_11 e, outcome_independent check_3ca79ad0afe8_11 e f⟩
example : tests check_3ca79ad0afe8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第四条（节选）　合作区鼓励中外投资者在合作区内兴办出口加工业、高新技术产业和相应的第三产业，发展外向型经济。
制度和政策行动的记录与成效分核
-/
def check_5f28983519d0_4 : Rule :=
  ⟨"合作区", ["鼓励"], "中外投资者在合作区内兴办出口加工业、高新技术产业和相应的第三产业，发展外向型经济"⟩
theorem rule_5f28983519d0_4 (e : Evidence) (f : String → Fact) :
    ((review check_5f28983519d0_4 e).1 = .recorded ↔
      check_5f28983519d0_4.verbs ≠ [] ∧ e.scope check_5f28983519d0_4.context = .yes ∧
      e.sameSubject check_5f28983519d0_4.subject = .yes ∧
      ∀ v ∈ check_5f28983519d0_4.verbs, e.measure v check_5f28983519d0_4.subject = .yes) ∧
    review check_5f28983519d0_4 {e with outcome := f} = ((review check_5f28983519d0_4 e).1, f check_5f28983519d0_4.subject) :=
  ⟨recorded_iff check_5f28983519d0_4 e, outcome_independent check_5f28983519d0_4 e f⟩
example : tests check_5f28983519d0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十条（节选）　金融、保险、外汇管理、海关等部门可在合作区内设立分支机构或派出机构，办理有关事务。
制度和政策行动的记录与成效分核
-/
def check_5f28983519d0_10 : Rule :=
  ⟨"金融、保险、外汇管理、海关等部门可在合作区内", ["设立"], "分支机构或派出机构，办理有关事务"⟩
theorem rule_5f28983519d0_10 (e : Evidence) (f : String → Fact) :
    ((review check_5f28983519d0_10 e).1 = .recorded ↔
      check_5f28983519d0_10.verbs ≠ [] ∧ e.scope check_5f28983519d0_10.context = .yes ∧
      e.sameSubject check_5f28983519d0_10.subject = .yes ∧
      ∀ v ∈ check_5f28983519d0_10.verbs, e.measure v check_5f28983519d0_10.subject = .yes) ∧
    review check_5f28983519d0_10 {e with outcome := f} = ((review check_5f28983519d0_10 e).1, f check_5f28983519d0_10.subject) :=
  ⟨recorded_iff check_5f28983519d0_10 e, outcome_independent check_5f28983519d0_10 e f⟩
example : tests check_5f28983519d0_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第七条（节选）　开发区内的企业用人一律实行劳动合同制。
制度和政策行动的记录与成效分核
-/
def check_c55ebd8bb030_7 : Rule :=
  ⟨"开发区内的企业用人一律", ["实行"], "劳动合同制"⟩
theorem rule_c55ebd8bb030_7 (e : Evidence) (f : String → Fact) :
    ((review check_c55ebd8bb030_7 e).1 = .recorded ↔
      check_c55ebd8bb030_7.verbs ≠ [] ∧ e.scope check_c55ebd8bb030_7.context = .yes ∧
      e.sameSubject check_c55ebd8bb030_7.subject = .yes ∧
      ∀ v ∈ check_c55ebd8bb030_7.verbs, e.measure v check_c55ebd8bb030_7.subject = .yes) ∧
    review check_c55ebd8bb030_7 {e with outcome := f} = ((review check_c55ebd8bb030_7 e).1, f check_c55ebd8bb030_7.subject) :=
  ⟨recorded_iff check_c55ebd8bb030_7 e, outcome_independent check_c55ebd8bb030_7 e f⟩
example : tests check_c55ebd8bb030_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第九条（节选）　开发区设立开发区管理委员会（以下简称管委会），管委会为长春市人民政府的派出机构，对开发区的经济和行政事务实行统一管理。
制度和政策行动的记录与成效分核
-/
def check_5cb5a7048bcc_9 : Rule :=
  ⟨"开发区", ["设立"], "开发区管理委员会（以下简称管委会），管委会为长春市人民政府的派出机构，对开发区的经济和行政事务实行统一管理"⟩
theorem rule_5cb5a7048bcc_9 (e : Evidence) (f : String → Fact) :
    ((review check_5cb5a7048bcc_9 e).1 = .recorded ↔
      check_5cb5a7048bcc_9.verbs ≠ [] ∧ e.scope check_5cb5a7048bcc_9.context = .yes ∧
      e.sameSubject check_5cb5a7048bcc_9.subject = .yes ∧
      ∀ v ∈ check_5cb5a7048bcc_9.verbs, e.measure v check_5cb5a7048bcc_9.subject = .yes) ∧
    review check_5cb5a7048bcc_9 {e with outcome := f} = ((review check_5cb5a7048bcc_9 e).1, f check_5cb5a7048bcc_9.subject) :=
  ⟨recorded_iff check_5cb5a7048bcc_9 e, outcome_independent check_5cb5a7048bcc_9 e f⟩
example : tests check_5cb5a7048bcc_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十二条（节选）　银行、保险、外汇管理等部门可在开发区设立分支机构或派出机构，办理有关事务。
制度和政策行动的记录与成效分核
-/
def check_5cb5a7048bcc_12 : Rule :=
  ⟨"银行、保险、外汇管理等部门可在开发区", ["设立"], "分支机构或派出机构，办理有关事务"⟩
theorem rule_5cb5a7048bcc_12 (e : Evidence) (f : String → Fact) :
    ((review check_5cb5a7048bcc_12 e).1 = .recorded ↔
      check_5cb5a7048bcc_12.verbs ≠ [] ∧ e.scope check_5cb5a7048bcc_12.context = .yes ∧
      e.sameSubject check_5cb5a7048bcc_12.subject = .yes ∧
      ∀ v ∈ check_5cb5a7048bcc_12.verbs, e.measure v check_5cb5a7048bcc_12.subject = .yes) ∧
    review check_5cb5a7048bcc_12 {e with outcome := f} = ((review check_5cb5a7048bcc_12 e).1, f check_5cb5a7048bcc_12.subject) :=
  ⟨recorded_iff check_5cb5a7048bcc_12 e, outcome_independent check_5cb5a7048bcc_12 e f⟩
example : tests check_5cb5a7048bcc_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
