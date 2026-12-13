import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十一条（节选）　规划建设自贸试验区联动创新区，开展改革试点经验叠加复制和集成创新，强化政策联动、产业对接，形成优势互补、各具特色、共建共享的协同发展格局。
制度和政策行动的记录与成效分核
-/
def check_9698b9dfea35_21 : Rule :=
  ⟨"规划建设自贸试验区联动创新区，", ["开展"], "改革试点经验叠加复制和集成创新，强化政策联动、产业对接，形成优势互补、各具特色、共建共享的协同发展格局"⟩
theorem rule_9698b9dfea35_21 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_21 e).1 = .recorded ↔
      check_9698b9dfea35_21.verbs ≠ [] ∧ e.scope check_9698b9dfea35_21.context = .yes ∧
      e.sameSubject check_9698b9dfea35_21.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_21.verbs, e.measure v check_9698b9dfea35_21.subject = .yes) ∧
    review check_9698b9dfea35_21 {e with outcome := f} = ((review check_9698b9dfea35_21 e).1, f check_9698b9dfea35_21.subject) :=
  ⟨recorded_iff check_9698b9dfea35_21 e, outcome_independent check_9698b9dfea35_21 e f⟩
example : tests check_9698b9dfea35_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十一条（节选）　实施创新驱动发展战略，支持在自贸试验区率先开展创新体制改革试点，加快建设科技创新攻坚力量体系，建设具有重要影响力的科技创新策源地。
制度和政策行动的记录与成效分核
-/
def check_9698b9dfea35_31 : Rule :=
  ⟨"实施创新驱动发展战略，", ["支持"], "在自贸试验区率先开展创新体制改革试点，加快建设科技创新攻坚力量体系，建设具有重要影响力的科技创新策源地"⟩
theorem rule_9698b9dfea35_31 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_31 e).1 = .recorded ↔
      check_9698b9dfea35_31.verbs ≠ [] ∧ e.scope check_9698b9dfea35_31.context = .yes ∧
      e.sameSubject check_9698b9dfea35_31.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_31.verbs, e.measure v check_9698b9dfea35_31.subject = .yes) ∧
    review check_9698b9dfea35_31 {e with outcome := f} = ((review check_9698b9dfea35_31 e).1, f check_9698b9dfea35_31.subject) :=
  ⟨recorded_iff check_9698b9dfea35_31 e, outcome_independent check_9698b9dfea35_31 e f⟩
example : tests check_9698b9dfea35_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十五条（节选）　加快发展自贸试验区现代产业体系，提升在全球产业链、供应链、价值链中的地位，建设成为具有重要影响力的新兴产业聚集地。
制度和政策行动的记录与成效分核
-/
def check_9698b9dfea35_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "发展自贸试验区现代产业体系，提升在全球产业链、供应链、价值链中的地位，建设成为具有重要影响力的新兴产业聚集地"⟩
theorem rule_9698b9dfea35_45 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_45 e).1 = .recorded ↔
      check_9698b9dfea35_45.verbs ≠ [] ∧ e.scope check_9698b9dfea35_45.context = .yes ∧
      e.sameSubject check_9698b9dfea35_45.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_45.verbs, e.measure v check_9698b9dfea35_45.subject = .yes) ∧
    review check_9698b9dfea35_45 {e with outcome := f} = ((review check_9698b9dfea35_45 e).1, f check_9698b9dfea35_45.subject) :=
  ⟨recorded_iff check_9698b9dfea35_45 e, outcome_independent check_9698b9dfea35_45 e f⟩
example : tests check_9698b9dfea35_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十八条（节选）　促进自贸试验区数字经济和实体经济深度融合，加快推动数字产业化，产业数字化。
制度和政策行动的记录与成效分核
-/
def check_9698b9dfea35_48 : Rule :=
  ⟨"促进自贸试验区数字经济和实体经济深度融合，", ["加快"], "推动数字产业化，产业数字化"⟩
theorem rule_9698b9dfea35_48 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_48 e).1 = .recorded ↔
      check_9698b9dfea35_48.verbs ≠ [] ∧ e.scope check_9698b9dfea35_48.context = .yes ∧
      e.sameSubject check_9698b9dfea35_48.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_48.verbs, e.measure v check_9698b9dfea35_48.subject = .yes) ∧
    review check_9698b9dfea35_48 {e with outcome := f} = ((review check_9698b9dfea35_48 e).1, f check_9698b9dfea35_48.subject) :=
  ⟨recorded_iff check_9698b9dfea35_48 e, outcome_independent check_9698b9dfea35_48 e f⟩
example : tests check_9698b9dfea35_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，坚决做到“两个维护”，不断提高政治判断力、政治领悟力、政治执行力。
制度和政策行动的记录与成效分核
-/
def check_718df954bca4_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，坚决做到“两个维护”，不断提高政治判断力、政治领悟力、政治执行力"⟩
theorem rule_718df954bca4_2 (e : Evidence) (f : String → Fact) :
    ((review check_718df954bca4_2 e).1 = .recorded ↔
      check_718df954bca4_2.verbs ≠ [] ∧ e.scope check_718df954bca4_2.context = .yes ∧
      e.sameSubject check_718df954bca4_2.subject = .yes ∧
      ∀ v ∈ check_718df954bca4_2.verbs, e.measure v check_718df954bca4_2.subject = .yes) ∧
    review check_718df954bca4_2 {e with outcome := f} = ((review check_718df954bca4_2 e).1, f check_718df954bca4_2.subject) :=
  ⟨recorded_iff check_718df954bca4_2 e, outcome_independent check_718df954bca4_2 e f⟩
example : tests check_718df954bca4_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十七条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_718df954bca4_27 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_718df954bca4_27 (e : Evidence) (f : String → Fact) :
    ((review check_718df954bca4_27 e).1 = .recorded ↔
      check_718df954bca4_27.verbs ≠ [] ∧ e.scope check_718df954bca4_27.context = .yes ∧
      e.sameSubject check_718df954bca4_27.subject = .yes ∧
      ∀ v ∈ check_718df954bca4_27.verbs, e.measure v check_718df954bca4_27.subject = .yes) ∧
    review check_718df954bca4_27 {e with outcome := f} = ((review check_718df954bca4_27 e).1, f check_718df954bca4_27.subject) :=
  ⟨recorded_iff check_718df954bca4_27 e, outcome_independent check_718df954bca4_27 e f⟩
example : tests check_718df954bca4_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十三条（节选）　培育和发展技术市场，鼓励创办科技中介服务机构，加强技术经纪人队伍建设，为技术交易提供交易场所、信息平台以及信息检索、加工与分析、评估、经纪等服务。
制度和政策行动的记录与成效分核
-/
def check_7e7f5cd456b2_43 : Rule :=
  ⟨"培育和发展技术市场，", ["鼓励"], "创办科技中介服务机构，加强技术经纪人队伍建设，为技术交易提供交易场所、信息平台以及信息检索、加工与分析、评估、经纪等服务"⟩
theorem rule_7e7f5cd456b2_43 (e : Evidence) (f : String → Fact) :
    ((review check_7e7f5cd456b2_43 e).1 = .recorded ↔
      check_7e7f5cd456b2_43.verbs ≠ [] ∧ e.scope check_7e7f5cd456b2_43.context = .yes ∧
      e.sameSubject check_7e7f5cd456b2_43.subject = .yes ∧
      ∀ v ∈ check_7e7f5cd456b2_43.verbs, e.measure v check_7e7f5cd456b2_43.subject = .yes) ∧
    review check_7e7f5cd456b2_43 {e with outcome := f} = ((review check_7e7f5cd456b2_43 e).1, f check_7e7f5cd456b2_43.subject) :=
  ⟨recorded_iff check_7e7f5cd456b2_43 e, outcome_independent check_7e7f5cd456b2_43 e f⟩
example : tests check_7e7f5cd456b2_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十六条（节选）　推动公共图书馆、博物馆、文化馆等公共文化设施管理单位，根据功能定位，建立健全法人治理结构，吸收有关方面代表、专业人士和公众参与管理。
制度和政策行动的记录与成效分核
-/
def check_295adec6670b_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "公共图书馆、博物馆、文化馆等公共文化设施管理单位，根据功能定位，建立健全法人治理结构，吸收有关方面代表、专业人士和公众参与管理"⟩
theorem rule_295adec6670b_16 (e : Evidence) (f : String → Fact) :
    ((review check_295adec6670b_16 e).1 = .recorded ↔
      check_295adec6670b_16.verbs ≠ [] ∧ e.scope check_295adec6670b_16.context = .yes ∧
      e.sameSubject check_295adec6670b_16.subject = .yes ∧
      ∀ v ∈ check_295adec6670b_16.verbs, e.measure v check_295adec6670b_16.subject = .yes) ∧
    review check_295adec6670b_16 {e with outcome := f} = ((review check_295adec6670b_16 e).1, f check_295adec6670b_16.subject) :=
  ⟨recorded_iff check_295adec6670b_16 e, outcome_independent check_295adec6670b_16 e f⟩
example : tests check_295adec6670b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四十五条（节选）　农村公路实行县、乡、村三级路长制。
制度和政策行动的记录与成效分核
-/
def check_1546c9175fe3_45 : Rule :=
  ⟨"农村公路", ["实行"], "县、乡、村三级路长制"⟩
theorem rule_1546c9175fe3_45 (e : Evidence) (f : String → Fact) :
    ((review check_1546c9175fe3_45 e).1 = .recorded ↔
      check_1546c9175fe3_45.verbs ≠ [] ∧ e.scope check_1546c9175fe3_45.context = .yes ∧
      e.sameSubject check_1546c9175fe3_45.subject = .yes ∧
      ∀ v ∈ check_1546c9175fe3_45.verbs, e.measure v check_1546c9175fe3_45.subject = .yes) ∧
    review check_1546c9175fe3_45 {e with outcome := f} = ((review check_1546c9175fe3_45 e).1, f check_1546c9175fe3_45.subject) :=
  ⟨recorded_iff check_1546c9175fe3_45 e, outcome_independent check_1546c9175fe3_45 e f⟩
example : tests check_1546c9175fe3_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十二条（节选）　鼓励种植绿肥，增施有机肥，递减化肥用量，保护和培肥地力。
制度和政策行动的记录与成效分核
-/
def check_41386f0ad75b_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "种植绿肥，增施有机肥，递减化肥用量，保护和培肥地力"⟩
theorem rule_41386f0ad75b_12 (e : Evidence) (f : String → Fact) :
    ((review check_41386f0ad75b_12 e).1 = .recorded ↔
      check_41386f0ad75b_12.verbs ≠ [] ∧ e.scope check_41386f0ad75b_12.context = .yes ∧
      e.sameSubject check_41386f0ad75b_12.subject = .yes ∧
      ∀ v ∈ check_41386f0ad75b_12.verbs, e.measure v check_41386f0ad75b_12.subject = .yes) ∧
    review check_41386f0ad75b_12 {e with outcome := f} = ((review check_41386f0ad75b_12 e).1, f check_41386f0ad75b_12.subject) :=
  ⟨recorded_iff check_41386f0ad75b_12 e, outcome_independent check_41386f0ad75b_12 e f⟩
example : tests check_41386f0ad75b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十五条（节选）　农作物新品种权受法律保护，实行有偿转让。
制度和政策行动的记录与成效分核
-/
def check_13d312b14424_15 : Rule :=
  ⟨"农作物新品种权受法律保护，", ["实行"], "有偿转让"⟩
theorem rule_13d312b14424_15 (e : Evidence) (f : String → Fact) :
    ((review check_13d312b14424_15 e).1 = .recorded ↔
      check_13d312b14424_15.verbs ≠ [] ∧ e.scope check_13d312b14424_15.context = .yes ∧
      e.sameSubject check_13d312b14424_15.subject = .yes ∧
      ∀ v ∈ check_13d312b14424_15.verbs, e.measure v check_13d312b14424_15.subject = .yes) ∧
    review check_13d312b14424_15 {e with outcome := f} = ((review check_13d312b14424_15 e).1, f check_13d312b14424_15.subject) :=
  ⟨recorded_iff check_13d312b14424_15 e, outcome_independent check_13d312b14424_15 e f⟩
example : tests check_13d312b14424_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第八条（节选）　各级劳动行政部门综合管理劳动保护工作，对用人单位遵守劳动保护法律、法规情况实行国家监察。
制度和政策行动的记录与成效分核
-/
def check_4c8391f57392_8 : Rule :=
  ⟨"各级劳动行政部门综合管理劳动保护工作，对用人单位遵守劳动保护法律、法规情况", ["实行"], "国家监察"⟩
theorem rule_4c8391f57392_8 (e : Evidence) (f : String → Fact) :
    ((review check_4c8391f57392_8 e).1 = .recorded ↔
      check_4c8391f57392_8.verbs ≠ [] ∧ e.scope check_4c8391f57392_8.context = .yes ∧
      e.sameSubject check_4c8391f57392_8.subject = .yes ∧
      ∀ v ∈ check_4c8391f57392_8.verbs, e.measure v check_4c8391f57392_8.subject = .yes) ∧
    review check_4c8391f57392_8 {e with outcome := f} = ((review check_4c8391f57392_8 e).1, f check_4c8391f57392_8.subject) :=
  ⟨recorded_iff check_4c8391f57392_8 e, outcome_independent check_4c8391f57392_8 e f⟩
example : tests check_4c8391f57392_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十一条（节选）　地方各级人民代表大会代表实行差额选举，代表候选人的人数应多于应选代表的名额。
制度和政策行动的记录与成效分核
-/
def check_8238333422ae_31 : Rule :=
  ⟨"地方各级人民代表大会代表", ["实行"], "差额选举，代表候选人的人数应多于应选代表的名额"⟩
theorem rule_8238333422ae_31 (e : Evidence) (f : String → Fact) :
    ((review check_8238333422ae_31 e).1 = .recorded ↔
      check_8238333422ae_31.verbs ≠ [] ∧ e.scope check_8238333422ae_31.context = .yes ∧
      e.sameSubject check_8238333422ae_31.subject = .yes ∧
      ∀ v ∈ check_8238333422ae_31.verbs, e.measure v check_8238333422ae_31.subject = .yes) ∧
    review check_8238333422ae_31 {e with outcome := f} = ((review check_8238333422ae_31 e).1, f check_8238333422ae_31.subject) :=
  ⟨recorded_iff check_8238333422ae_31 e, outcome_independent check_8238333422ae_31 e f⟩
example : tests check_8238333422ae_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十四条（节选）　商会依法参与仲裁工作，引导会员选择仲裁方式解决民商事纠纷，推荐符合任职条件的企业家担任仲裁员。
制度和政策行动的记录与成效分核
-/
def check_9a2f85d84462_14 : Rule :=
  ⟨"商会依法参与仲裁工作，", ["引导"], "会员选择仲裁方式解决民商事纠纷，推荐符合任职条件的企业家担任仲裁员"⟩
theorem rule_9a2f85d84462_14 (e : Evidence) (f : String → Fact) :
    ((review check_9a2f85d84462_14 e).1 = .recorded ↔
      check_9a2f85d84462_14.verbs ≠ [] ∧ e.scope check_9a2f85d84462_14.context = .yes ∧
      e.sameSubject check_9a2f85d84462_14.subject = .yes ∧
      ∀ v ∈ check_9a2f85d84462_14.verbs, e.measure v check_9a2f85d84462_14.subject = .yes) ∧
    review check_9a2f85d84462_14 {e with outcome := f} = ((review check_9a2f85d84462_14 e).1, f check_9a2f85d84462_14.subject) :=
  ⟨recorded_iff check_9a2f85d84462_14 e, outcome_independent check_9a2f85d84462_14 e f⟩
example : tests check_9a2f85d84462_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第八条（节选）　综治统筹协调部门将多元化解纠纷综合性一站式服务纳入县（市、区）、乡镇（街道）、村（社区）综治中心工作范围，组织开展纠纷排查、分流处置、归口管理和跟踪落实工作，协调化解各类纠纷。
制度和政策行动的记录与成效分核
-/
def check_45e59abc919f_8 : Rule :=
  ⟨"综治统筹协调部门将多元化解纠纷综合性一站式服务纳入县（市、区）、乡镇（街道）、村（社区）综治中心工作范围，", ["组织开展"], "纠纷排查、分流处置、归口管理和跟踪落实工作，协调化解各类纠纷"⟩
theorem rule_45e59abc919f_8 (e : Evidence) (f : String → Fact) :
    ((review check_45e59abc919f_8 e).1 = .recorded ↔
      check_45e59abc919f_8.verbs ≠ [] ∧ e.scope check_45e59abc919f_8.context = .yes ∧
      e.sameSubject check_45e59abc919f_8.subject = .yes ∧
      ∀ v ∈ check_45e59abc919f_8.verbs, e.measure v check_45e59abc919f_8.subject = .yes) ∧
    review check_45e59abc919f_8 {e with outcome := f} = ((review check_45e59abc919f_8 e).1, f check_45e59abc919f_8.subject) :=
  ⟨recorded_iff check_45e59abc919f_8 e, outcome_independent check_45e59abc919f_8 e f⟩
example : tests check_45e59abc919f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第二条（节选）　体育工作坚持中国共产党的领导，坚持以人民为中心，落实全民健身战略，优先发展青少年和学校体育，促进群众体育、竞技体育、体育产业、体育文化高质量发展，推进体育强省和健康安徽建设。
制度和政策行动的记录与成效分核
-/
def check_e178674ad6ff_2 : Rule :=
  ⟨"体育工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，落实全民健身战略，优先发展青少年和学校体育，促进群众体育、竞技体育、体育产业、体育文化高质量发展，推进体育强省和健康安徽建设"⟩
theorem rule_e178674ad6ff_2 (e : Evidence) (f : String → Fact) :
    ((review check_e178674ad6ff_2 e).1 = .recorded ↔
      check_e178674ad6ff_2.verbs ≠ [] ∧ e.scope check_e178674ad6ff_2.context = .yes ∧
      e.sameSubject check_e178674ad6ff_2.subject = .yes ∧
      ∀ v ∈ check_e178674ad6ff_2.verbs, e.measure v check_e178674ad6ff_2.subject = .yes) ∧
    review check_e178674ad6ff_2 {e with outcome := f} = ((review check_e178674ad6ff_2 e).1, f check_e178674ad6ff_2.subject) :=
  ⟨recorded_iff check_e178674ad6ff_2 e, outcome_independent check_e178674ad6ff_2 e f⟩
example : tests check_e178674ad6ff_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十九条（节选）　代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展专题调研。
制度和政策行动的记录与成效分核
-/
def check_18ed021294cb_19 : Rule :=
  ⟨"代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，", ["开展"], "专题调研"⟩
theorem rule_18ed021294cb_19 (e : Evidence) (f : String → Fact) :
    ((review check_18ed021294cb_19 e).1 = .recorded ↔
      check_18ed021294cb_19.verbs ≠ [] ∧ e.scope check_18ed021294cb_19.context = .yes ∧
      e.sameSubject check_18ed021294cb_19.subject = .yes ∧
      ∀ v ∈ check_18ed021294cb_19.verbs, e.measure v check_18ed021294cb_19.subject = .yes) ∧
    review check_18ed021294cb_19 {e with outcome := f} = ((review check_18ed021294cb_19 e).1, f check_18ed021294cb_19.subject) :=
  ⟨recorded_iff check_18ed021294cb_19 e, outcome_independent check_18ed021294cb_19 e f⟩
example : tests check_18ed021294cb_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第九条（节选）　设区的市图书馆参与本行政区域内公共图书馆业务的指导和协调，组织实施统一的业务标准和服务规范，推进信息化管理系统和图书馆数字化建设，组织专业化培训。
制度和政策行动的记录与成效分核
-/
def check_497408186716_9 : Rule :=
  ⟨"设区的市图书馆参与本行政区域内公共图书馆业务的指导和协调，组织实施统一的业务标准和服务规范，", ["推进"], "信息化管理系统和图书馆数字化建设，组织专业化培训"⟩
theorem rule_497408186716_9 (e : Evidence) (f : String → Fact) :
    ((review check_497408186716_9 e).1 = .recorded ↔
      check_497408186716_9.verbs ≠ [] ∧ e.scope check_497408186716_9.context = .yes ∧
      e.sameSubject check_497408186716_9.subject = .yes ∧
      ∀ v ∈ check_497408186716_9.verbs, e.measure v check_497408186716_9.subject = .yes) ∧
    review check_497408186716_9 {e with outcome := f} = ((review check_497408186716_9 e).1, f check_497408186716_9.subject) :=
  ⟨recorded_iff check_497408186716_9 e, outcome_independent check_497408186716_9 e f⟩
example : tests check_497408186716_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二条（节选）　坚持中国共产党对妇女权益保障工作的领导，贯彻男女平等基本国策，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
制度和政策行动的记录与成效分核
-/
def check_a8e4bc7c704c_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对妇女权益保障工作的领导，贯彻男女平等基本国策，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_a8e4bc7c704c_2 (e : Evidence) (f : String → Fact) :
    ((review check_a8e4bc7c704c_2 e).1 = .recorded ↔
      check_a8e4bc7c704c_2.verbs ≠ [] ∧ e.scope check_a8e4bc7c704c_2.context = .yes ∧
      e.sameSubject check_a8e4bc7c704c_2.subject = .yes ∧
      ∀ v ∈ check_a8e4bc7c704c_2.verbs, e.measure v check_a8e4bc7c704c_2.subject = .yes) ∧
    review check_a8e4bc7c704c_2 {e with outcome := f} = ((review check_a8e4bc7c704c_2 e).1, f check_a8e4bc7c704c_2.subject) :=
  ⟨recorded_iff check_a8e4bc7c704c_2 e, outcome_independent check_a8e4bc7c704c_2 e f⟩
example : tests check_a8e4bc7c704c_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会以及其他社会组织，协助人民政府开展促进就业工作，依法维护劳动者的劳动权利。
制度和政策行动的记录与成效分核
-/
def check_f70dffa541a2_8 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会以及其他社会组织，协助人民政府", ["开展"], "促进就业工作，依法维护劳动者的劳动权利"⟩
theorem rule_f70dffa541a2_8 (e : Evidence) (f : String → Fact) :
    ((review check_f70dffa541a2_8 e).1 = .recorded ↔
      check_f70dffa541a2_8.verbs ≠ [] ∧ e.scope check_f70dffa541a2_8.context = .yes ∧
      e.sameSubject check_f70dffa541a2_8.subject = .yes ∧
      ∀ v ∈ check_f70dffa541a2_8.verbs, e.measure v check_f70dffa541a2_8.subject = .yes) ∧
    review check_f70dffa541a2_8 {e with outcome := f} = ((review check_f70dffa541a2_8 e).1, f check_f70dffa541a2_8.subject) :=
  ⟨recorded_iff check_f70dffa541a2_8 e, outcome_independent check_f70dffa541a2_8 e f⟩
example : tests check_f70dffa541a2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十九条（节选）　省档案主管部门、省档案馆会同有关部门统一规划建设全省电子档案管理信息系统，制定电子档案移交接收标准，推进与办公自动化系统、业务系统的相互衔接，实现电子文件归档和电子档案的有效管理和利用。
制度和政策行动的记录与成效分核
-/
def check_2e0a6486a30a_29 : Rule :=
  ⟨"省档案主管部门、省档案馆会同有关部门统一规划建设全省电子档案管理信息系统，", ["制定"], "电子档案移交接收标准，推进与办公自动化系统、业务系统的相互衔接，实现电子文件归档和电子档案的有效管理和利用"⟩
theorem rule_2e0a6486a30a_29 (e : Evidence) (f : String → Fact) :
    ((review check_2e0a6486a30a_29 e).1 = .recorded ↔
      check_2e0a6486a30a_29.verbs ≠ [] ∧ e.scope check_2e0a6486a30a_29.context = .yes ∧
      e.sameSubject check_2e0a6486a30a_29.subject = .yes ∧
      ∀ v ∈ check_2e0a6486a30a_29.verbs, e.measure v check_2e0a6486a30a_29.subject = .yes) ∧
    review check_2e0a6486a30a_29 {e with outcome := f} = ((review check_2e0a6486a30a_29 e).1, f check_2e0a6486a30a_29.subject) :=
  ⟨recorded_iff check_2e0a6486a30a_29 e, outcome_independent check_2e0a6486a30a_29 e f⟩
example : tests check_2e0a6486a30a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十三条（节选）　鼓励电力市场主体参与综合能源管理，引导能源服务企业为用户提供能效诊断、咨询等服务，满足多元化用能需求。
制度和政策行动的记录与成效分核
-/
def check_b06286f3bb1d_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "电力市场主体参与综合能源管理，引导能源服务企业为用户提供能效诊断、咨询等服务，满足多元化用能需求"⟩
theorem rule_b06286f3bb1d_53 (e : Evidence) (f : String → Fact) :
    ((review check_b06286f3bb1d_53 e).1 = .recorded ↔
      check_b06286f3bb1d_53.verbs ≠ [] ∧ e.scope check_b06286f3bb1d_53.context = .yes ∧
      e.sameSubject check_b06286f3bb1d_53.subject = .yes ∧
      ∀ v ∈ check_b06286f3bb1d_53.verbs, e.measure v check_b06286f3bb1d_53.subject = .yes) ∧
    review check_b06286f3bb1d_53 {e with outcome := f} = ((review check_b06286f3bb1d_53 e).1, f check_b06286f3bb1d_53.subject) :=
  ⟨recorded_iff check_b06286f3bb1d_53 e, outcome_independent check_b06286f3bb1d_53 e f⟩
example : tests check_b06286f3bb1d_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二条（节选）　粮食安全工作坚持中国共产党的领导，贯彻总体国家安全观，落实国家粮食安全战略，坚持藏粮于地、藏粮于技，巩固提高粮食生产能力，夯实政府粮食储备，促进粮食产业高质量发展，保障粮食市场平稳运行，高水平建设江淮粮仓。
制度和政策行动的记录与成效分核
-/
def check_6af9ac4b316a_2 : Rule :=
  ⟨"粮食安全工作", ["坚持"], "中国共产党的领导，贯彻总体国家安全观，落实国家粮食安全战略，坚持藏粮于地、藏粮于技，巩固提高粮食生产能力，夯实政府粮食储备，促进粮食产业高质量发展，保障粮食市场平稳运行，高水平建设江淮粮仓"⟩
theorem rule_6af9ac4b316a_2 (e : Evidence) (f : String → Fact) :
    ((review check_6af9ac4b316a_2 e).1 = .recorded ↔
      check_6af9ac4b316a_2.verbs ≠ [] ∧ e.scope check_6af9ac4b316a_2.context = .yes ∧
      e.sameSubject check_6af9ac4b316a_2.subject = .yes ∧
      ∀ v ∈ check_6af9ac4b316a_2.verbs, e.measure v check_6af9ac4b316a_2.subject = .yes) ∧
    review check_6af9ac4b316a_2 {e with outcome := f} = ((review check_6af9ac4b316a_2 e).1, f check_6af9ac4b316a_2.subject) :=
  ⟨recorded_iff check_6af9ac4b316a_2 e, outcome_independent check_6af9ac4b316a_2 e f⟩
example : tests check_6af9ac4b316a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第八条（节选）　建立征兵任务统筹机制，依法优先保证普通高等学校毕业生和对政治、身体条件或者专业技能有特别要求的兵员征集。
制度和政策行动的记录与成效分核
-/
def check_57076d6f3e8a_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "征兵任务统筹机制，依法优先保证普通高等学校毕业生和对政治、身体条件或者专业技能有特别要求的兵员征集"⟩
theorem rule_57076d6f3e8a_8 (e : Evidence) (f : String → Fact) :
    ((review check_57076d6f3e8a_8 e).1 = .recorded ↔
      check_57076d6f3e8a_8.verbs ≠ [] ∧ e.scope check_57076d6f3e8a_8.context = .yes ∧
      e.sameSubject check_57076d6f3e8a_8.subject = .yes ∧
      ∀ v ∈ check_57076d6f3e8a_8.verbs, e.measure v check_57076d6f3e8a_8.subject = .yes) ∧
    review check_57076d6f3e8a_8 {e with outcome := f} = ((review check_57076d6f3e8a_8 e).1, f check_57076d6f3e8a_8.subject) :=
  ⟨recorded_iff check_57076d6f3e8a_8 e, outcome_independent check_57076d6f3e8a_8 e f⟩
example : tests check_57076d6f3e8a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第十三条（节选）　支持驻地部队开展文化、体育活动。
制度和政策行动的记录与成效分核
-/
def check_95cb8e645411_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "驻地部队开展文化、体育活动"⟩
theorem rule_95cb8e645411_13 (e : Evidence) (f : String → Fact) :
    ((review check_95cb8e645411_13 e).1 = .recorded ↔
      check_95cb8e645411_13.verbs ≠ [] ∧ e.scope check_95cb8e645411_13.context = .yes ∧
      e.sameSubject check_95cb8e645411_13.subject = .yes ∧
      ∀ v ∈ check_95cb8e645411_13.verbs, e.measure v check_95cb8e645411_13.subject = .yes) ∧
    review check_95cb8e645411_13 {e with outcome := f} = ((review check_95cb8e645411_13 e).1, f check_95cb8e645411_13.subject) :=
  ⟨recorded_iff check_95cb8e645411_13 e, outcome_independent check_95cb8e645411_13 e f⟩
example : tests check_95cb8e645411_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第五条（节选）　依托长三角区域合作机制，完善各领域配套措施、统一应用场景，推进跨区域业务协同，实现应用互通、证照互认。
制度和政策行动的记录与成效分核
-/
def check_8762c8b02065_5 : Rule :=
  ⟨"依托长三角区域合作机制，", ["完善"], "各领域配套措施、统一应用场景，推进跨区域业务协同，实现应用互通、证照互认"⟩
theorem rule_8762c8b02065_5 (e : Evidence) (f : String → Fact) :
    ((review check_8762c8b02065_5 e).1 = .recorded ↔
      check_8762c8b02065_5.verbs ≠ [] ∧ e.scope check_8762c8b02065_5.context = .yes ∧
      e.sameSubject check_8762c8b02065_5.subject = .yes ∧
      ∀ v ∈ check_8762c8b02065_5.verbs, e.measure v check_8762c8b02065_5.subject = .yes) ∧
    review check_8762c8b02065_5 {e with outcome := f} = ((review check_8762c8b02065_5 e).1, f check_8762c8b02065_5.subject) :=
  ⟨recorded_iff check_8762c8b02065_5 e, outcome_independent check_8762c8b02065_5 e f⟩
example : tests check_8762c8b02065_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十五条（节选）　本省与上海市、江苏省、浙江省共同推进数字长三角建设，落实数字政府建设各项任务，促进长三角一卡通和长三角“一网通办”融合发展，扩大电子社会保障卡等电子证照应用领域，推动与全国其他地区的互通互认，提高长三角区域公共服务普惠化、便捷化水平。
制度和政策行动的记录与成效分核
-/
def check_8762c8b02065_15 : Rule :=
  ⟨"本省与上海市、江苏省、浙江省共同", ["推进"], "数字长三角建设，落实数字政府建设各项任务，促进长三角一卡通和长三角“一网通办”融合发展，扩大电子社会保障卡等电子证照应用领域，推动与全国其他地区的互通互认，提高长三角区域公共服务普惠化、便捷化水平"⟩
theorem rule_8762c8b02065_15 (e : Evidence) (f : String → Fact) :
    ((review check_8762c8b02065_15 e).1 = .recorded ↔
      check_8762c8b02065_15.verbs ≠ [] ∧ e.scope check_8762c8b02065_15.context = .yes ∧
      e.sameSubject check_8762c8b02065_15.subject = .yes ∧
      ∀ v ∈ check_8762c8b02065_15.verbs, e.measure v check_8762c8b02065_15.subject = .yes) ∧
    review check_8762c8b02065_15 {e with outcome := f} = ((review check_8762c8b02065_15 e).1, f check_8762c8b02065_15.subject) :=
  ⟨recorded_iff check_8762c8b02065_15 e, outcome_independent check_8762c8b02065_15 e f⟩
example : tests check_8762c8b02065_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第九条（节选）　支持招引全球汽车领域头部企业、顶尖高校及科研机构设立高水平创新平台。
制度和政策行动的记录与成效分核
-/
def check_935fed87757d_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "招引全球汽车领域头部企业、顶尖高校及科研机构设立高水平创新平台"⟩
theorem rule_935fed87757d_9 (e : Evidence) (f : String → Fact) :
    ((review check_935fed87757d_9 e).1 = .recorded ↔
      check_935fed87757d_9.verbs ≠ [] ∧ e.scope check_935fed87757d_9.context = .yes ∧
      e.sameSubject check_935fed87757d_9.subject = .yes ∧
      ∀ v ∈ check_935fed87757d_9.verbs, e.measure v check_935fed87757d_9.subject = .yes) ∧
    review check_935fed87757d_9 {e with outcome := f} = ((review check_935fed87757d_9 e).1, f check_935fed87757d_9.subject) :=
  ⟨recorded_iff check_935fed87757d_9 e, outcome_independent check_935fed87757d_9 e f⟩
example : tests check_935fed87757d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三条（节选）　坚持最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
制度和政策行动的记录与成效分核
-/
def check_c64f875be52e_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利"⟩
theorem rule_c64f875be52e_3 (e : Evidence) (f : String → Fact) :
    ((review check_c64f875be52e_3 e).1 = .recorded ↔
      check_c64f875be52e_3.verbs ≠ [] ∧ e.scope check_c64f875be52e_3.context = .yes ∧
      e.sameSubject check_c64f875be52e_3.subject = .yes ∧
      ∀ v ∈ check_c64f875be52e_3.verbs, e.measure v check_c64f875be52e_3.subject = .yes) ∧
    review check_c64f875be52e_3 {e with outcome := f} = ((review check_c64f875be52e_3 e).1, f check_c64f875be52e_3.subject) :=
  ⟨recorded_iff check_c64f875be52e_3 e, outcome_independent check_c64f875be52e_3 e f⟩
example : tests check_c64f875be52e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十四条（节选）　必要时，实行统防统治。
制度和政策行动的记录与成效分核
-/
def check_60c97001bf12_34 : Rule :=
  ⟨"必要时，", ["实行"], "统防统治"⟩
theorem rule_60c97001bf12_34 (e : Evidence) (f : String → Fact) :
    ((review check_60c97001bf12_34 e).1 = .recorded ↔
      check_60c97001bf12_34.verbs ≠ [] ∧ e.scope check_60c97001bf12_34.context = .yes ∧
      e.sameSubject check_60c97001bf12_34.subject = .yes ∧
      ∀ v ∈ check_60c97001bf12_34.verbs, e.measure v check_60c97001bf12_34.subject = .yes) ∧
    review check_60c97001bf12_34 {e with outcome := f} = ((review check_60c97001bf12_34 e).1, f check_60c97001bf12_34.subject) :=
  ⟨recorded_iff check_60c97001bf12_34 e, outcome_independent check_60c97001bf12_34 e f⟩
example : tests check_60c97001bf12_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十九条（节选）　森林资源保护实行林长制。
制度和政策行动的记录与成效分核
-/
def check_60c97001bf12_39 : Rule :=
  ⟨"森林资源保护", ["实行"], "林长制"⟩
theorem rule_60c97001bf12_39 (e : Evidence) (f : String → Fact) :
    ((review check_60c97001bf12_39 e).1 = .recorded ↔
      check_60c97001bf12_39.verbs ≠ [] ∧ e.scope check_60c97001bf12_39.context = .yes ∧
      e.sameSubject check_60c97001bf12_39.subject = .yes ∧
      ∀ v ∈ check_60c97001bf12_39.verbs, e.measure v check_60c97001bf12_39.subject = .yes) ∧
    review check_60c97001bf12_39 {e with outcome := f} = ((review check_60c97001bf12_39 e).1, f check_60c97001bf12_39.subject) :=
  ⟨recorded_iff check_60c97001bf12_39 e, outcome_independent check_60c97001bf12_39 e f⟩
example : tests check_60c97001bf12_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第三条（节选）　特种行业治安管理实行属地管理，依法保护行业经营者、消费者等的合法权益，制止、取缔非法经营，预防和打击违法犯罪活动。
制度和政策行动的记录与成效分核
-/
def check_87282fd196db_3 : Rule :=
  ⟨"特种行业治安管理", ["实行"], "属地管理，依法保护行业经营者、消费者等的合法权益，制止、取缔非法经营，预防和打击违法犯罪活动"⟩
theorem rule_87282fd196db_3 (e : Evidence) (f : String → Fact) :
    ((review check_87282fd196db_3 e).1 = .recorded ↔
      check_87282fd196db_3.verbs ≠ [] ∧ e.scope check_87282fd196db_3.context = .yes ∧
      e.sameSubject check_87282fd196db_3.subject = .yes ∧
      ∀ v ∈ check_87282fd196db_3.verbs, e.measure v check_87282fd196db_3.subject = .yes) ∧
    review check_87282fd196db_3 {e with outcome := f} = ((review check_87282fd196db_3 e).1, f check_87282fd196db_3.subject) :=
  ⟨recorded_iff check_87282fd196db_3 e, outcome_independent check_87282fd196db_3 e f⟩
example : tests check_87282fd196db_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三条（节选）　禁毒工作遵循预防为主、综合治理，禁种、禁制、禁贩、禁吸并举的工作方针；
制度和政策行动的记录与成效分核
-/
def check_5438c35b5889_3 : Rule :=
  ⟨"禁毒工作", ["遵循"], "预防为主、综合治理，禁种、禁制、禁贩、禁吸并举的工作方针"⟩
theorem rule_5438c35b5889_3 (e : Evidence) (f : String → Fact) :
    ((review check_5438c35b5889_3 e).1 = .recorded ↔
      check_5438c35b5889_3.verbs ≠ [] ∧ e.scope check_5438c35b5889_3.context = .yes ∧
      e.sameSubject check_5438c35b5889_3.subject = .yes ∧
      ∀ v ∈ check_5438c35b5889_3.verbs, e.measure v check_5438c35b5889_3.subject = .yes) ∧
    review check_5438c35b5889_3 {e with outcome := f} = ((review check_5438c35b5889_3 e).1, f check_5438c35b5889_3.subject) :=
  ⟨recorded_iff check_5438c35b5889_3 e, outcome_independent check_5438c35b5889_3 e f⟩
example : tests check_5438c35b5889_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十五条（节选）　鼓励吸毒人员自行到戒毒医疗机构、强制隔离戒毒场所接受戒毒治疗。
制度和政策行动的记录与成效分核
-/
def check_5438c35b5889_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "吸毒人员自行到戒毒医疗机构、强制隔离戒毒场所接受戒毒治疗"⟩
theorem rule_5438c35b5889_35 (e : Evidence) (f : String → Fact) :
    ((review check_5438c35b5889_35 e).1 = .recorded ↔
      check_5438c35b5889_35.verbs ≠ [] ∧ e.scope check_5438c35b5889_35.context = .yes ∧
      e.sameSubject check_5438c35b5889_35.subject = .yes ∧
      ∀ v ∈ check_5438c35b5889_35.verbs, e.measure v check_5438c35b5889_35.subject = .yes) ∧
    review check_5438c35b5889_35 {e with outcome := f} = ((review check_5438c35b5889_35 e).1, f check_5438c35b5889_35.subject) :=
  ⟨recorded_iff check_5438c35b5889_35 e, outcome_independent check_5438c35b5889_35 e f⟩
example : tests check_5438c35b5889_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第四十二条（节选）　鼓励支持在农村大力发展沼气，推广秸秆气化、秸秆发电等生物质能和太阳能、风能等可再生能源利用技术，按照科学规划、有序开发的原则发展小型水力发电，推广节能型的农村住宅和炉灶等，鼓励利用非耕地种植能源植物，大力发展薪炭林等能源林。
制度和政策行动的记录与成效分核
-/
def check_2b082d3eb167_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持在农村大力发展沼气，推广秸秆气化、秸秆发电等生物质能和太阳能、风能等可再生能源利用技术，按照科学规划、有序开发的原则发展小型水力发电，推广节能型的农村住宅和炉灶等，鼓励利用非耕地种植能源植物，大力发展薪炭林等能源林"⟩
theorem rule_2b082d3eb167_42 (e : Evidence) (f : String → Fact) :
    ((review check_2b082d3eb167_42 e).1 = .recorded ↔
      check_2b082d3eb167_42.verbs ≠ [] ∧ e.scope check_2b082d3eb167_42.context = .yes ∧
      e.sameSubject check_2b082d3eb167_42.subject = .yes ∧
      ∀ v ∈ check_2b082d3eb167_42.verbs, e.measure v check_2b082d3eb167_42.subject = .yes) ∧
    review check_2b082d3eb167_42 {e with outcome := f} = ((review check_2b082d3eb167_42 e).1, f check_2b082d3eb167_42.subject) :=
  ⟨recorded_iff check_2b082d3eb167_42 e, outcome_independent check_2b082d3eb167_42 e f⟩
example : tests check_2b082d3eb167_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第五条（节选）　计量监督实行日常监督和重点监督相结合的制度。
制度和政策行动的记录与成效分核
-/
def check_e8ba5ef856ed_5 : Rule :=
  ⟨"计量监督", ["实行"], "日常监督和重点监督相结合的制度"⟩
theorem rule_e8ba5ef856ed_5 (e : Evidence) (f : String → Fact) :
    ((review check_e8ba5ef856ed_5 e).1 = .recorded ↔
      check_e8ba5ef856ed_5.verbs ≠ [] ∧ e.scope check_e8ba5ef856ed_5.context = .yes ∧
      e.sameSubject check_e8ba5ef856ed_5.subject = .yes ∧
      ∀ v ∈ check_e8ba5ef856ed_5.verbs, e.measure v check_e8ba5ef856ed_5.subject = .yes) ∧
    review check_e8ba5ef856ed_5 {e with outcome := f} = ((review check_e8ba5ef856ed_5 e).1, f check_e8ba5ef856ed_5.subject) :=
  ⟨recorded_iff check_e8ba5ef856ed_5 e, outcome_independent check_e8ba5ef856ed_5 e f⟩
example : tests check_e8ba5ef856ed_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第二十七条（节选）　推进服务标准化、品牌化建设，培育知名服务品牌。
制度和政策行动的记录与成效分核
-/
def check_9caecd392556_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "服务标准化、品牌化建设，培育知名服务品牌"⟩
theorem rule_9caecd392556_27 (e : Evidence) (f : String → Fact) :
    ((review check_9caecd392556_27 e).1 = .recorded ↔
      check_9caecd392556_27.verbs ≠ [] ∧ e.scope check_9caecd392556_27.context = .yes ∧
      e.sameSubject check_9caecd392556_27.subject = .yes ∧
      ∀ v ∈ check_9caecd392556_27.verbs, e.measure v check_9caecd392556_27.subject = .yes) ∧
    review check_9caecd392556_27 {e with outcome := f} = ((review check_9caecd392556_27 e).1, f check_9caecd392556_27.subject) :=
  ⟨recorded_iff check_9caecd392556_27 e, outcome_independent check_9caecd392556_27 e f⟩
example : tests check_9caecd392556_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十二条（节选）　非税收入按照类别和性质，实行分类预算管理，分别纳入一般公共预算、政府性基金预算和国有资本经营预算管理。
制度和政策行动的记录与成效分核
-/
def check_375558b297a5_22 : Rule :=
  ⟨"非税收入按照类别和性质，", ["实行"], "分类预算管理，分别纳入一般公共预算、政府性基金预算和国有资本经营预算管理"⟩
theorem rule_375558b297a5_22 (e : Evidence) (f : String → Fact) :
    ((review check_375558b297a5_22 e).1 = .recorded ↔
      check_375558b297a5_22.verbs ≠ [] ∧ e.scope check_375558b297a5_22.context = .yes ∧
      e.sameSubject check_375558b297a5_22.subject = .yes ∧
      ∀ v ∈ check_375558b297a5_22.verbs, e.measure v check_375558b297a5_22.subject = .yes) ∧
    review check_375558b297a5_22 {e with outcome := f} = ((review check_375558b297a5_22 e).1, f check_375558b297a5_22.subject) :=
  ⟨recorded_iff check_375558b297a5_22 e, outcome_independent check_375558b297a5_22 e f⟩
example : tests check_375558b297a5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第十八条（节选）　巢湖流域实行河长制、湖长制，建立省、市、县、乡四级河长制、湖长制体系，分级分段组织领导本行政区域内河道、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
制度和政策行动的记录与成效分核
-/
def check_f2a9deaf6849_18 : Rule :=
  ⟨"巢湖流域", ["实行"], "河长制、湖长制，建立省、市、县、乡四级河长制、湖长制体系，分级分段组织领导本行政区域内河道、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_f2a9deaf6849_18 (e : Evidence) (f : String → Fact) :
    ((review check_f2a9deaf6849_18 e).1 = .recorded ↔
      check_f2a9deaf6849_18.verbs ≠ [] ∧ e.scope check_f2a9deaf6849_18.context = .yes ∧
      e.sameSubject check_f2a9deaf6849_18.subject = .yes ∧
      ∀ v ∈ check_f2a9deaf6849_18.verbs, e.measure v check_f2a9deaf6849_18.subject = .yes) ∧
    review check_f2a9deaf6849_18 {e with outcome := f} = ((review check_f2a9deaf6849_18 e).1, f check_f2a9deaf6849_18.subject) :=
  ⟨recorded_iff check_f2a9deaf6849_18 e, outcome_independent check_f2a9deaf6849_18 e f⟩
example : tests check_f2a9deaf6849_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
