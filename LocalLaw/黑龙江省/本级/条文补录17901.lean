import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第三条（节选）　地区人大工委坚持中国共产党的领导，旗帜鲜明讲政治，坚决维护党中央权威和集中统一领导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，自觉在思想上政治上行动上同以习近平同志为核心的党中央保持高度一致，把党的领导贯彻落实到人大工作各方面全过程。
制度和政策行动的记录与成效分核
-/
def check_4327833460a0_3 : Rule :=
  ⟨"地区人大工委", ["坚持"], "中国共产党的领导，旗帜鲜明讲政治，坚决维护党中央权威和集中统一领导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，自觉在思想上政治上行动上同以习近平同志为核心的党中央保持高度一致，把党的领导贯彻落实到人大工作各方面全过程"⟩
theorem rule_4327833460a0_3 (e : Evidence) (f : String → Fact) :
    ((review check_4327833460a0_3 e).1 = .recorded ↔
      check_4327833460a0_3.verbs ≠ [] ∧ e.scope check_4327833460a0_3.context = .yes ∧
      e.sameSubject check_4327833460a0_3.subject = .yes ∧
      ∀ v ∈ check_4327833460a0_3.verbs, e.measure v check_4327833460a0_3.subject = .yes) ∧
    review check_4327833460a0_3 {e with outcome := f} = ((review check_4327833460a0_3 e).1, f check_4327833460a0_3.subject) :=
  ⟨recorded_iff check_4327833460a0_3 e, outcome_independent check_4327833460a0_3 e f⟩
example : tests check_4327833460a0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十七条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_7e6495edd671_17 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_7e6495edd671_17 (e : Evidence) (f : String → Fact) :
    ((review check_7e6495edd671_17 e).1 = .recorded ↔
      check_7e6495edd671_17.verbs ≠ [] ∧ e.scope check_7e6495edd671_17.context = .yes ∧
      e.sameSubject check_7e6495edd671_17.subject = .yes ∧
      ∀ v ∈ check_7e6495edd671_17.verbs, e.measure v check_7e6495edd671_17.subject = .yes) ∧
    review check_7e6495edd671_17 {e with outcome := f} = ((review check_7e6495edd671_17 e).1, f check_7e6495edd671_17.subject) :=
  ⟨recorded_iff check_7e6495edd671_17 e, outcome_independent check_7e6495edd671_17 e f⟩
example : tests check_7e6495edd671_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第五条（节选）　公共场所和特种行业的治安管理，坚持管理与服务、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_864f6caba34a_5 : Rule :=
  ⟨"公共场所和特种行业的治安管理，", ["坚持"], "管理与服务、教育与处罚相结合的原则"⟩
theorem rule_864f6caba34a_5 (e : Evidence) (f : String → Fact) :
    ((review check_864f6caba34a_5 e).1 = .recorded ↔
      check_864f6caba34a_5.verbs ≠ [] ∧ e.scope check_864f6caba34a_5.context = .yes ∧
      e.sameSubject check_864f6caba34a_5.subject = .yes ∧
      ∀ v ∈ check_864f6caba34a_5.verbs, e.measure v check_864f6caba34a_5.subject = .yes) ∧
    review check_864f6caba34a_5 {e with outcome := f} = ((review check_864f6caba34a_5 e).1, f check_864f6caba34a_5.subject) :=
  ⟨recorded_iff check_864f6caba34a_5 e, outcome_independent check_864f6caba34a_5 e f⟩
example : tests check_864f6caba34a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第六条（节选）　消费者协会和职工物价监督站、群众物价监督站依法开展物价监督活动。
制度和政策行动的记录与成效分核
-/
def check_5381e953ac77_6 : Rule :=
  ⟨"消费者协会和职工物价监督站、群众物价监督站依法", ["开展"], "物价监督活动"⟩
theorem rule_5381e953ac77_6 (e : Evidence) (f : String → Fact) :
    ((review check_5381e953ac77_6 e).1 = .recorded ↔
      check_5381e953ac77_6.verbs ≠ [] ∧ e.scope check_5381e953ac77_6.context = .yes ∧
      e.sameSubject check_5381e953ac77_6.subject = .yes ∧
      ∀ v ∈ check_5381e953ac77_6.verbs, e.measure v check_5381e953ac77_6.subject = .yes) ∧
    review check_5381e953ac77_6 {e with outcome := f} = ((review check_5381e953ac77_6 e).1, f check_5381e953ac77_6.subject) :=
  ⟨recorded_iff check_5381e953ac77_6 e, outcome_independent check_5381e953ac77_6 e f⟩
example : tests check_5381e953ac77_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第十六条（节选）　基本医疗保险基金遵循以收定支、收支平衡、略有结余的原则，实行收支两条线、财政专户管理，并按照相关制度分别建账、分账核算、分别计息、专款专用。
制度和政策行动的记录与成效分核
-/
def check_afcbd31cdcbd_16 : Rule :=
  ⟨"基本医疗保险基金", ["遵循"], "以收定支、收支平衡、略有结余的原则，实行收支两条线、财政专户管理，并按照相关制度分别建账、分账核算、分别计息、专款专用"⟩
theorem rule_afcbd31cdcbd_16 (e : Evidence) (f : String → Fact) :
    ((review check_afcbd31cdcbd_16 e).1 = .recorded ↔
      check_afcbd31cdcbd_16.verbs ≠ [] ∧ e.scope check_afcbd31cdcbd_16.context = .yes ∧
      e.sameSubject check_afcbd31cdcbd_16.subject = .yes ∧
      ∀ v ∈ check_afcbd31cdcbd_16.verbs, e.measure v check_afcbd31cdcbd_16.subject = .yes) ∧
    review check_afcbd31cdcbd_16 {e with outcome := f} = ((review check_afcbd31cdcbd_16 e).1, f check_afcbd31cdcbd_16.subject) :=
  ⟨recorded_iff check_afcbd31cdcbd_16 e, outcome_independent check_afcbd31cdcbd_16 e f⟩
example : tests check_afcbd31cdcbd_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第八条（节选）　选区设立选举办事处。
制度和政策行动的记录与成效分核
-/
def check_187968d4aeae_8 : Rule :=
  ⟨"选区", ["设立"], "选举办事处"⟩
theorem rule_187968d4aeae_8 (e : Evidence) (f : String → Fact) :
    ((review check_187968d4aeae_8 e).1 = .recorded ↔
      check_187968d4aeae_8.verbs ≠ [] ∧ e.scope check_187968d4aeae_8.context = .yes ∧
      e.sameSubject check_187968d4aeae_8.subject = .yes ∧
      ∀ v ∈ check_187968d4aeae_8.verbs, e.measure v check_187968d4aeae_8.subject = .yes) ∧
    review check_187968d4aeae_8 {e with outcome := f} = ((review check_187968d4aeae_8 e).1, f check_187968d4aeae_8.subject) :=
  ⟨recorded_iff check_187968d4aeae_8 e, outcome_independent check_187968d4aeae_8 e f⟩
example : tests check_187968d4aeae_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十七条（节选）　发展乡镇企业与小城镇建设相结合，实行统一规划、合理布局，引导和促进乡镇企业逐步向小城镇和乡镇工业小区集中。
制度和政策行动的记录与成效分核
-/
def check_be3312706a53_17 : Rule :=
  ⟨"发展乡镇企业与小城镇建设相结合，", ["实行"], "统一规划、合理布局，引导和促进乡镇企业逐步向小城镇和乡镇工业小区集中"⟩
theorem rule_be3312706a53_17 (e : Evidence) (f : String → Fact) :
    ((review check_be3312706a53_17 e).1 = .recorded ↔
      check_be3312706a53_17.verbs ≠ [] ∧ e.scope check_be3312706a53_17.context = .yes ∧
      e.sameSubject check_be3312706a53_17.subject = .yes ∧
      ∀ v ∈ check_be3312706a53_17.verbs, e.measure v check_be3312706a53_17.subject = .yes) ∧
    review check_be3312706a53_17 {e with outcome := f} = ((review check_be3312706a53_17 e).1, f check_be3312706a53_17.subject) :=
  ⟨recorded_iff check_be3312706a53_17 e, outcome_independent check_be3312706a53_17 e f⟩
example : tests check_be3312706a53_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十六条（节选）　乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，开展调研等活动；
制度和政策行动的记录与成效分核
-/
def check_84ad85b43a94_36 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，", ["开展"], "调研等活动"⟩
theorem rule_84ad85b43a94_36 (e : Evidence) (f : String → Fact) :
    ((review check_84ad85b43a94_36 e).1 = .recorded ↔
      check_84ad85b43a94_36.verbs ≠ [] ∧ e.scope check_84ad85b43a94_36.context = .yes ∧
      e.sameSubject check_84ad85b43a94_36.subject = .yes ∧
      ∀ v ∈ check_84ad85b43a94_36.verbs, e.measure v check_84ad85b43a94_36.subject = .yes) ∧
    review check_84ad85b43a94_36 {e with outcome := f} = ((review check_84ad85b43a94_36 e).1, f check_84ad85b43a94_36.subject) :=
  ⟨recorded_iff check_84ad85b43a94_36 e, outcome_independent check_84ad85b43a94_36 e f⟩
example : tests check_84ad85b43a94_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第三条（节选）　城市民族工作坚持党的基本路线，认真宣传贯彻党的民族政策和国家法律、法规，巩固和发展社会主义民族关系，增强民族团结，发展社会主义市场经济，促进各民族共同繁荣。
制度和政策行动的记录与成效分核
-/
def check_ffe702c5e8ef_3 : Rule :=
  ⟨"城市民族工作", ["坚持"], "党的基本路线，认真宣传贯彻党的民族政策和国家法律、法规，巩固和发展社会主义民族关系，增强民族团结，发展社会主义市场经济，促进各民族共同繁荣"⟩
theorem rule_ffe702c5e8ef_3 (e : Evidence) (f : String → Fact) :
    ((review check_ffe702c5e8ef_3 e).1 = .recorded ↔
      check_ffe702c5e8ef_3.verbs ≠ [] ∧ e.scope check_ffe702c5e8ef_3.context = .yes ∧
      e.sameSubject check_ffe702c5e8ef_3.subject = .yes ∧
      ∀ v ∈ check_ffe702c5e8ef_3.verbs, e.measure v check_ffe702c5e8ef_3.subject = .yes) ∧
    review check_ffe702c5e8ef_3 {e with outcome := f} = ((review check_ffe702c5e8ef_3 e).1, f check_ffe702c5e8ef_3.subject) :=
  ⟨recorded_iff check_ffe702c5e8ef_3 e, outcome_independent check_ffe702c5e8ef_3 e f⟩
example : tests check_ffe702c5e8ef_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第七条（节选）　公有房产实行产权登记。
制度和政策行动的记录与成效分核
-/
def check_3cb78e362f64_7 : Rule :=
  ⟨"公有房产", ["实行"], "产权登记"⟩
theorem rule_3cb78e362f64_7 (e : Evidence) (f : String → Fact) :
    ((review check_3cb78e362f64_7 e).1 = .recorded ↔
      check_3cb78e362f64_7.verbs ≠ [] ∧ e.scope check_3cb78e362f64_7.context = .yes ∧
      e.sameSubject check_3cb78e362f64_7.subject = .yes ∧
      ∀ v ∈ check_3cb78e362f64_7.verbs, e.measure v check_3cb78e362f64_7.subject = .yes) ∧
    review check_3cb78e362f64_7 {e with outcome := f} = ((review check_3cb78e362f64_7 e).1, f check_3cb78e362f64_7.subject) :=
  ⟨recorded_iff check_3cb78e362f64_7 e, outcome_independent check_3cb78e362f64_7 e f⟩
example : tests check_3cb78e362f64_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二条（节选）　全省实行九年制义务教育。
制度和政策行动的记录与成效分核
-/
def check_32b7abce4e02_2 : Rule :=
  ⟨"全省", ["实行"], "九年制义务教育"⟩
theorem rule_32b7abce4e02_2 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_2 e).1 = .recorded ↔
      check_32b7abce4e02_2.verbs ≠ [] ∧ e.scope check_32b7abce4e02_2.context = .yes ∧
      e.sameSubject check_32b7abce4e02_2.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_2.verbs, e.measure v check_32b7abce4e02_2.subject = .yes) ∧
    review check_32b7abce4e02_2 {e with outcome := f} = ((review check_32b7abce4e02_2 e).1, f check_32b7abce4e02_2.subject) :=
  ⟨recorded_iff check_32b7abce4e02_2 e, outcome_independent check_32b7abce4e02_2 e f⟩
example : tests check_32b7abce4e02_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第六条（节选）　义务教育实行分级办学、分级管理的体制。
制度和政策行动的记录与成效分核
-/
def check_32b7abce4e02_6 : Rule :=
  ⟨"义务教育", ["实行"], "分级办学、分级管理的体制"⟩
theorem rule_32b7abce4e02_6 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_6 e).1 = .recorded ↔
      check_32b7abce4e02_6.verbs ≠ [] ∧ e.scope check_32b7abce4e02_6.context = .yes ∧
      e.sameSubject check_32b7abce4e02_6.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_6.verbs, e.measure v check_32b7abce4e02_6.subject = .yes) ∧
    review check_32b7abce4e02_6 {e with outcome := f} = ((review check_32b7abce4e02_6 e).1, f check_32b7abce4e02_6.subject) :=
  ⟨recorded_iff check_32b7abce4e02_6 e, outcome_independent check_32b7abce4e02_6 e f⟩
example : tests check_32b7abce4e02_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十一条（节选）　各级人民政府应采取切实措施，提高教师的社会地位和生活待遇，积极创造条件，优先解决教师住房、安排教师子女就业，鼓励教师长期从事教育事业。
制度和政策行动的记录与成效分核
-/
def check_32b7abce4e02_21 : Rule :=
  ⟨"各级人民政府应采取切实措施，提高教师的社会地位和生活待遇，积极创造条件，优先解决教师住房、安排教师子女就业，", ["鼓励"], "教师长期从事教育事业"⟩
theorem rule_32b7abce4e02_21 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_21 e).1 = .recorded ↔
      check_32b7abce4e02_21.verbs ≠ [] ∧ e.scope check_32b7abce4e02_21.context = .yes ∧
      e.sameSubject check_32b7abce4e02_21.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_21.verbs, e.measure v check_32b7abce4e02_21.subject = .yes) ∧
    review check_32b7abce4e02_21 {e with outcome := f} = ((review check_32b7abce4e02_21 e).1, f check_32b7abce4e02_21.subject) :=
  ⟨recorded_iff check_32b7abce4e02_21 e, outcome_independent check_32b7abce4e02_21 e f⟩
example : tests check_32b7abce4e02_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十二条（节选）　对民办教师有步骤地实行乡镇统筹工资制。
制度和政策行动的记录与成效分核
-/
def check_32b7abce4e02_22 : Rule :=
  ⟨"对民办教师有步骤地", ["实行"], "乡镇统筹工资制"⟩
theorem rule_32b7abce4e02_22 (e : Evidence) (f : String → Fact) :
    ((review check_32b7abce4e02_22 e).1 = .recorded ↔
      check_32b7abce4e02_22.verbs ≠ [] ∧ e.scope check_32b7abce4e02_22.context = .yes ∧
      e.sameSubject check_32b7abce4e02_22.subject = .yes ∧
      ∀ v ∈ check_32b7abce4e02_22.verbs, e.measure v check_32b7abce4e02_22.subject = .yes) ∧
    review check_32b7abce4e02_22 {e with outcome := f} = ((review check_32b7abce4e02_22 e).1, f check_32b7abce4e02_22.subject) :=
  ⟨recorded_iff check_32b7abce4e02_22 e, outcome_independent check_32b7abce4e02_22 e f⟩
example : tests check_32b7abce4e02_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十八条（节选）　各级人民政府及其有关部门、企事业单位和学校应重视对教师的培养和培训，制定教师培训规划，有计划地安排教师参加培训，采取措施重点培养学科带头人、教育教学骨干和中青年教师。
制度和政策行动的记录与成效分核
-/
def check_34ed1c097421_18 : Rule :=
  ⟨"各级人民政府及其有关部门、企事业单位和学校应重视对教师的培养和培训，", ["制定"], "教师培训规划，有计划地安排教师参加培训，采取措施重点培养学科带头人、教育教学骨干和中青年教师"⟩
theorem rule_34ed1c097421_18 (e : Evidence) (f : String → Fact) :
    ((review check_34ed1c097421_18 e).1 = .recorded ↔
      check_34ed1c097421_18.verbs ≠ [] ∧ e.scope check_34ed1c097421_18.context = .yes ∧
      e.sameSubject check_34ed1c097421_18.subject = .yes ∧
      ∀ v ∈ check_34ed1c097421_18.verbs, e.measure v check_34ed1c097421_18.subject = .yes) ∧
    review check_34ed1c097421_18 {e with outcome := f} = ((review check_34ed1c097421_18 e).1, f check_34ed1c097421_18.subject) :=
  ⟨recorded_iff check_34ed1c097421_18 e, outcome_independent check_34ed1c097421_18 e f⟩
example : tests check_34ed1c097421_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第四条（节选）　地方各级红十字会遵守宪法和法律，遵循国际红十字和红新月运动确立的基本原则，依照《中华人民共和国红十字会法》独立自主地开展工作。
制度和政策行动的记录与成效分核
-/
def check_bc1c7fcb64f3_4 : Rule :=
  ⟨"地方各级红十字会遵守宪法和法律，", ["遵循"], "国际红十字和红新月运动确立的基本原则，依照《中华人民共和国红十字会法》独立自主地开展工作"⟩
theorem rule_bc1c7fcb64f3_4 (e : Evidence) (f : String → Fact) :
    ((review check_bc1c7fcb64f3_4 e).1 = .recorded ↔
      check_bc1c7fcb64f3_4.verbs ≠ [] ∧ e.scope check_bc1c7fcb64f3_4.context = .yes ∧
      e.sameSubject check_bc1c7fcb64f3_4.subject = .yes ∧
      ∀ v ∈ check_bc1c7fcb64f3_4.verbs, e.measure v check_bc1c7fcb64f3_4.subject = .yes) ∧
    review check_bc1c7fcb64f3_4 {e with outcome := f} = ((review check_bc1c7fcb64f3_4 e).1, f check_bc1c7fcb64f3_4.subject) :=
  ⟨recorded_iff check_bc1c7fcb64f3_4 e, outcome_independent check_bc1c7fcb64f3_4 e f⟩
example : tests check_bc1c7fcb64f3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十七条（节选）　依法设立黑龙江省红十字基金，所筹资金全部用于发展红十字事业。
制度和政策行动的记录与成效分核
-/
def check_bc1c7fcb64f3_17 : Rule :=
  ⟨"依法", ["设立"], "黑龙江省红十字基金，所筹资金全部用于发展红十字事业"⟩
theorem rule_bc1c7fcb64f3_17 (e : Evidence) (f : String → Fact) :
    ((review check_bc1c7fcb64f3_17 e).1 = .recorded ↔
      check_bc1c7fcb64f3_17.verbs ≠ [] ∧ e.scope check_bc1c7fcb64f3_17.context = .yes ∧
      e.sameSubject check_bc1c7fcb64f3_17.subject = .yes ∧
      ∀ v ∈ check_bc1c7fcb64f3_17.verbs, e.measure v check_bc1c7fcb64f3_17.subject = .yes) ∧
    review check_bc1c7fcb64f3_17 {e with outcome := f} = ((review check_bc1c7fcb64f3_17 e).1, f check_bc1c7fcb64f3_17.subject) :=
  ⟨recorded_iff check_bc1c7fcb64f3_17 e, outcome_independent check_bc1c7fcb64f3_17 e f⟩
example : tests check_bc1c7fcb64f3_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十五条（节选）　勘察、设计发包依法实行招标发包或者直接发包。
制度和政策行动的记录与成效分核
-/
def check_c2c080fa5a85_15 : Rule :=
  ⟨"勘察、设计发包依法", ["实行"], "招标发包或者直接发包"⟩
theorem rule_c2c080fa5a85_15 (e : Evidence) (f : String → Fact) :
    ((review check_c2c080fa5a85_15 e).1 = .recorded ↔
      check_c2c080fa5a85_15.verbs ≠ [] ∧ e.scope check_c2c080fa5a85_15.context = .yes ∧
      e.sameSubject check_c2c080fa5a85_15.subject = .yes ∧
      ∀ v ∈ check_c2c080fa5a85_15.verbs, e.measure v check_c2c080fa5a85_15.subject = .yes) ∧
    review check_c2c080fa5a85_15 {e with outcome := f} = ((review check_c2c080fa5a85_15 e).1, f check_c2c080fa5a85_15.subject) :=
  ⟨recorded_iff check_c2c080fa5a85_15 e, outcome_independent check_c2c080fa5a85_15 e f⟩
example : tests check_c2c080fa5a85_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十三条（节选）　文明单位分为省、市、县三级，设立文明单位和文明单位标兵两个档次荣誉称号。
制度和政策行动的记录与成效分核
-/
def check_199f3cada03f_13 : Rule :=
  ⟨"文明单位分为省、市、县三级，", ["设立"], "文明单位和文明单位标兵两个档次荣誉称号"⟩
theorem rule_199f3cada03f_13 (e : Evidence) (f : String → Fact) :
    ((review check_199f3cada03f_13 e).1 = .recorded ↔
      check_199f3cada03f_13.verbs ≠ [] ∧ e.scope check_199f3cada03f_13.context = .yes ∧
      e.sameSubject check_199f3cada03f_13.subject = .yes ∧
      ∀ v ∈ check_199f3cada03f_13.verbs, e.measure v check_199f3cada03f_13.subject = .yes) ∧
    review check_199f3cada03f_13 {e with outcome := f} = ((review check_199f3cada03f_13 e).1, f check_199f3cada03f_13.subject) :=
  ⟨recorded_iff check_199f3cada03f_13 e, outcome_independent check_199f3cada03f_13 e f⟩
example : tests check_199f3cada03f_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第四条（节选）　深化集体林权制度改革，促进农民就业增收。
制度和政策行动的记录与成效分核
-/
def check_08e2b34a6958_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "集体林权制度改革，促进农民就业增收"⟩
theorem rule_08e2b34a6958_4 (e : Evidence) (f : String → Fact) :
    ((review check_08e2b34a6958_4 e).1 = .recorded ↔
      check_08e2b34a6958_4.verbs ≠ [] ∧ e.scope check_08e2b34a6958_4.context = .yes ∧
      e.sameSubject check_08e2b34a6958_4.subject = .yes ∧
      ∀ v ∈ check_08e2b34a6958_4.verbs, e.measure v check_08e2b34a6958_4.subject = .yes) ∧
    review check_08e2b34a6958_4 {e with outcome := f} = ((review check_08e2b34a6958_4 e).1, f check_08e2b34a6958_4.subject) :=
  ⟨recorded_iff check_08e2b34a6958_4 e, outcome_independent check_08e2b34a6958_4 e f⟩
example : tests check_08e2b34a6958_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第九条（节选）　省级副总林长协助总林长工作，指导省级林长制办事机构和有关单位开展林长制相关工作。
制度和政策行动的记录与成效分核
-/
def check_08e2b34a6958_9 : Rule :=
  ⟨"省级副总林长协助总林长工作，指导省级林长制办事机构和有关单位", ["开展"], "林长制相关工作"⟩
theorem rule_08e2b34a6958_9 (e : Evidence) (f : String → Fact) :
    ((review check_08e2b34a6958_9 e).1 = .recorded ↔
      check_08e2b34a6958_9.verbs ≠ [] ∧ e.scope check_08e2b34a6958_9.context = .yes ∧
      e.sameSubject check_08e2b34a6958_9.subject = .yes ∧
      ∀ v ∈ check_08e2b34a6958_9.verbs, e.measure v check_08e2b34a6958_9.subject = .yes) ∧
    review check_08e2b34a6958_9 {e with outcome := f} = ((review check_08e2b34a6958_9 e).1, f check_08e2b34a6958_9.subject) :=
  ⟨recorded_iff check_08e2b34a6958_9 e, outcome_independent check_08e2b34a6958_9 e f⟩
example : tests check_08e2b34a6958_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第十三条（节选）　企业林长参照对应层级林长工作职责，按照职责分工重点履行企业管护区内林草资源的经营保护职责，巩固国有林区、垦区改革成果，发展林草产业，加强林草资源资产和资金管理。
制度和政策行动的记录与成效分核
-/
def check_08e2b34a6958_13 : Rule :=
  ⟨"企业林长参照对应层级林长工作职责，按照职责分工重点履行企业管护区内林草资源的经营保护职责，巩固国有林区、垦区改革成果，发展林草产业，", ["加强"], "林草资源资产和资金管理"⟩
theorem rule_08e2b34a6958_13 (e : Evidence) (f : String → Fact) :
    ((review check_08e2b34a6958_13 e).1 = .recorded ↔
      check_08e2b34a6958_13.verbs ≠ [] ∧ e.scope check_08e2b34a6958_13.context = .yes ∧
      e.sameSubject check_08e2b34a6958_13.subject = .yes ∧
      ∀ v ∈ check_08e2b34a6958_13.verbs, e.measure v check_08e2b34a6958_13.subject = .yes) ∧
    review check_08e2b34a6958_13 {e with outcome := f} = ((review check_08e2b34a6958_13 e).1, f check_08e2b34a6958_13.subject) :=
  ⟨recorded_iff check_08e2b34a6958_13 e, outcome_independent check_08e2b34a6958_13 e f⟩
example : tests check_08e2b34a6958_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第十九条（节选）　森林防火期内，各级森林防火指挥机构实行24小时值班制度，森林消防专业队伍实行24小时执勤、备勤、靠前驻防制度。
制度和政策行动的记录与成效分核
-/
def check_ca5fde6b4452_19 : Rule :=
  ⟨"森林防火期内，各级森林防火指挥机构", ["实行"], "24小时值班制度，森林消防专业队伍实行24小时执勤、备勤、靠前驻防制度"⟩
theorem rule_ca5fde6b4452_19 (e : Evidence) (f : String → Fact) :
    ((review check_ca5fde6b4452_19 e).1 = .recorded ↔
      check_ca5fde6b4452_19.verbs ≠ [] ∧ e.scope check_ca5fde6b4452_19.context = .yes ∧
      e.sameSubject check_ca5fde6b4452_19.subject = .yes ∧
      ∀ v ∈ check_ca5fde6b4452_19.verbs, e.measure v check_ca5fde6b4452_19.subject = .yes) ∧
    review check_ca5fde6b4452_19 {e with outcome := f} = ((review check_ca5fde6b4452_19 e).1, f check_ca5fde6b4452_19.subject) :=
  ⟨recorded_iff check_ca5fde6b4452_19 e, outcome_independent check_ca5fde6b4452_19 e f⟩
example : tests check_ca5fde6b4452_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针；
制度和政策行动的记录与成效分核
-/
def check_6a7349b3b443_3 : Rule :=
  ⟨"水土保持工作", ["实行"], "预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针"⟩
theorem rule_6a7349b3b443_3 (e : Evidence) (f : String → Fact) :
    ((review check_6a7349b3b443_3 e).1 = .recorded ↔
      check_6a7349b3b443_3.verbs ≠ [] ∧ e.scope check_6a7349b3b443_3.context = .yes ∧
      e.sameSubject check_6a7349b3b443_3.subject = .yes ∧
      ∀ v ∈ check_6a7349b3b443_3.verbs, e.measure v check_6a7349b3b443_3.subject = .yes) ∧
    review check_6a7349b3b443_3 {e with outcome := f} = ((review check_6a7349b3b443_3 e).1, f check_6a7349b3b443_3.subject) :=
  ⟨recorded_iff check_6a7349b3b443_3 e, outcome_independent check_6a7349b3b443_3 e f⟩
example : tests check_6a7349b3b443_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三条（节选）　消防工作坚持中国共产党的领导。
制度和政策行动的记录与成效分核
-/
def check_b3b514684164_3 : Rule :=
  ⟨"消防工作", ["坚持"], "中国共产党的领导"⟩
theorem rule_b3b514684164_3 (e : Evidence) (f : String → Fact) :
    ((review check_b3b514684164_3 e).1 = .recorded ↔
      check_b3b514684164_3.verbs ≠ [] ∧ e.scope check_b3b514684164_3.context = .yes ∧
      e.sameSubject check_b3b514684164_3.subject = .yes ∧
      ∀ v ∈ check_b3b514684164_3.verbs, e.measure v check_b3b514684164_3.subject = .yes) ∧
    review check_b3b514684164_3 {e with outcome := f} = ((review check_b3b514684164_3 e).1, f check_b3b514684164_3.subject) :=
  ⟨recorded_iff check_b3b514684164_3 e, outcome_independent check_b3b514684164_3 e f⟩
example : tests check_b3b514684164_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十六条（节选）　县级以上人民政府消防救援机构会同有关部门将消防安全纳入社会信用体系建设，完善消防安全信用监管制度和评价标准，推动消防安全守信激励、失信惩戒。
制度和政策行动的记录与成效分核
-/
def check_b3b514684164_46 : Rule :=
  ⟨"县级以上人民政府消防救援机构会同有关部门将消防安全纳入社会信用体系建设，", ["完善"], "消防安全信用监管制度和评价标准，推动消防安全守信激励、失信惩戒"⟩
theorem rule_b3b514684164_46 (e : Evidence) (f : String → Fact) :
    ((review check_b3b514684164_46 e).1 = .recorded ↔
      check_b3b514684164_46.verbs ≠ [] ∧ e.scope check_b3b514684164_46.context = .yes ∧
      e.sameSubject check_b3b514684164_46.subject = .yes ∧
      ∀ v ∈ check_b3b514684164_46.verbs, e.measure v check_b3b514684164_46.subject = .yes) ∧
    review check_b3b514684164_46 {e with outcome := f} = ((review check_b3b514684164_46 e).1, f check_b3b514684164_46.subject) :=
  ⟨recorded_iff check_b3b514684164_46 e, outcome_independent check_b3b514684164_46 e f⟩
example : tests check_b3b514684164_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第十条（节选）　省、市、县科协由所属学会和下一级科协组成，具有社会团体法人资格，其办事机构实行独立建制。
制度和政策行动的记录与成效分核
-/
def check_c65493e8105c_10 : Rule :=
  ⟨"省、市、县科协由所属学会和下一级科协组成，具有社会团体法人资格，其办事机构", ["实行"], "独立建制"⟩
theorem rule_c65493e8105c_10 (e : Evidence) (f : String → Fact) :
    ((review check_c65493e8105c_10 e).1 = .recorded ↔
      check_c65493e8105c_10.verbs ≠ [] ∧ e.scope check_c65493e8105c_10.context = .yes ∧
      e.sameSubject check_c65493e8105c_10.subject = .yes ∧
      ∀ v ∈ check_c65493e8105c_10.verbs, e.measure v check_c65493e8105c_10.subject = .yes) ∧
    review check_c65493e8105c_10 {e with outcome := f} = ((review check_c65493e8105c_10 e).1, f check_c65493e8105c_10.subject) :=
  ⟨recorded_iff check_c65493e8105c_10 e, outcome_independent check_c65493e8105c_10 e f⟩
example : tests check_c65493e8105c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第三条（节选）　本省科学技术工作遵循自主创新、重点跨越、支撑发展、引领未来的指导方针，坚持发挥市场配置科技资源决定性作用，建立面向区域发展的产学研协同创新机制，实施科教兴省和创新驱动发展战略，构建具有本省特色的区域创新体系，建设创新型省份。
制度和政策行动的记录与成效分核
-/
def check_93e5f2919bfa_3 : Rule :=
  ⟨"本省科学技术工作", ["遵循"], "自主创新、重点跨越、支撑发展、引领未来的指导方针，坚持发挥市场配置科技资源决定性作用，建立面向区域发展的产学研协同创新机制，实施科教兴省和创新驱动发展战略，构建具有本省特色的区域创新体系，建设创新型省份"⟩
theorem rule_93e5f2919bfa_3 (e : Evidence) (f : String → Fact) :
    ((review check_93e5f2919bfa_3 e).1 = .recorded ↔
      check_93e5f2919bfa_3.verbs ≠ [] ∧ e.scope check_93e5f2919bfa_3.context = .yes ∧
      e.sameSubject check_93e5f2919bfa_3.subject = .yes ∧
      ∀ v ∈ check_93e5f2919bfa_3.verbs, e.measure v check_93e5f2919bfa_3.subject = .yes) ∧
    review check_93e5f2919bfa_3 {e with outcome := f} = ((review check_93e5f2919bfa_3 e).1, f check_93e5f2919bfa_3.subject) :=
  ⟨recorded_iff check_93e5f2919bfa_3 e, outcome_independent check_93e5f2919bfa_3 e f⟩
example : tests check_93e5f2919bfa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第三条（节选）　粮食安全工作坚持中国共产党的领导，实行粮食安全党政同责，贯彻落实总体国家安全观和国家粮食安全战略，全面落实耕地保护和粮食安全责任制，坚持藏粮于地、藏粮于技，发展现代化大农业，树立大农业观、大食物观，科学开发利用各类资源，构建多元化食物供给体系。
制度和政策行动的记录与成效分核
-/
def check_7a7488f3677f_3 : Rule :=
  ⟨"粮食安全工作", ["坚持"], "中国共产党的领导，实行粮食安全党政同责，贯彻落实总体国家安全观和国家粮食安全战略，全面落实耕地保护和粮食安全责任制，坚持藏粮于地、藏粮于技，发展现代化大农业，树立大农业观、大食物观，科学开发利用各类资源，构建多元化食物供给体系"⟩
theorem rule_7a7488f3677f_3 (e : Evidence) (f : String → Fact) :
    ((review check_7a7488f3677f_3 e).1 = .recorded ↔
      check_7a7488f3677f_3.verbs ≠ [] ∧ e.scope check_7a7488f3677f_3.context = .yes ∧
      e.sameSubject check_7a7488f3677f_3.subject = .yes ∧
      ∀ v ∈ check_7a7488f3677f_3.verbs, e.measure v check_7a7488f3677f_3.subject = .yes) ∧
    review check_7a7488f3677f_3 {e with outcome := f} = ((review check_7a7488f3677f_3 e).1, f check_7a7488f3677f_3.subject) :=
  ⟨recorded_iff check_7a7488f3677f_3 e, outcome_independent check_7a7488f3677f_3 e f⟩
example : tests check_7a7488f3677f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第三条（节选）　职业教育实行产教结合，发挥各级各类职业学校的作用，开展多层次的职业培训，培养具有一定专业技能的熟练劳动者和实用人才。
制度和政策行动的记录与成效分核
-/
def check_98b9df1fa250_3 : Rule :=
  ⟨"职业教育", ["实行"], "产教结合，发挥各级各类职业学校的作用，开展多层次的职业培训，培养具有一定专业技能的熟练劳动者和实用人才"⟩
theorem rule_98b9df1fa250_3 (e : Evidence) (f : String → Fact) :
    ((review check_98b9df1fa250_3 e).1 = .recorded ↔
      check_98b9df1fa250_3.verbs ≠ [] ∧ e.scope check_98b9df1fa250_3.context = .yes ∧
      e.sameSubject check_98b9df1fa250_3.subject = .yes ∧
      ∀ v ∈ check_98b9df1fa250_3.verbs, e.measure v check_98b9df1fa250_3.subject = .yes) ∧
    review check_98b9df1fa250_3 {e with outcome := f} = ((review check_98b9df1fa250_3 e).1, f check_98b9df1fa250_3.subject) :=
  ⟨recorded_iff check_98b9df1fa250_3 e, outcome_independent check_98b9df1fa250_3 e f⟩
example : tests check_98b9df1fa250_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第四十四条（节选）　公共机构的节能工作纳入各级机关责任制考核体系，实行目标管理。
制度和政策行动的记录与成效分核
-/
def check_bfb2189f743e_44 : Rule :=
  ⟨"公共机构的节能工作纳入各级机关责任制考核体系，", ["实行"], "目标管理"⟩
theorem rule_bfb2189f743e_44 (e : Evidence) (f : String → Fact) :
    ((review check_bfb2189f743e_44 e).1 = .recorded ↔
      check_bfb2189f743e_44.verbs ≠ [] ∧ e.scope check_bfb2189f743e_44.context = .yes ∧
      e.sameSubject check_bfb2189f743e_44.subject = .yes ∧
      ∀ v ∈ check_bfb2189f743e_44.verbs, e.measure v check_bfb2189f743e_44.subject = .yes) ∧
    review check_bfb2189f743e_44 {e with outcome := f} = ((review check_bfb2189f743e_44 e).1, f check_bfb2189f743e_44.subject) :=
  ⟨recorded_iff check_bfb2189f743e_44 e, outcome_independent check_bfb2189f743e_44 e f⟩
example : tests check_bfb2189f743e_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三条（节选）　食品安全工作实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度。
制度和政策行动的记录与成效分核
-/
def check_0060519ef94d_3 : Rule :=
  ⟨"食品安全工作", ["实行"], "预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度"⟩
theorem rule_0060519ef94d_3 (e : Evidence) (f : String → Fact) :
    ((review check_0060519ef94d_3 e).1 = .recorded ↔
      check_0060519ef94d_3.verbs ≠ [] ∧ e.scope check_0060519ef94d_3.context = .yes ∧
      e.sameSubject check_0060519ef94d_3.subject = .yes ∧
      ∀ v ∈ check_0060519ef94d_3.verbs, e.measure v check_0060519ef94d_3.subject = .yes) ∧
    review check_0060519ef94d_3 {e with outcome := f} = ((review check_0060519ef94d_3 e).1, f check_0060519ef94d_3.subject) :=
  ⟨recorded_iff check_0060519ef94d_3 e, outcome_independent check_0060519ef94d_3 e f⟩
example : tests check_0060519ef94d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第二十四条（节选）　推进食用农产品零售市场配备检验设备和检验人员，或者委托依法取得资质认定的检验机构，对进入零售市场销售的食用农产品进行检验。
制度和政策行动的记录与成效分核
-/
def check_0060519ef94d_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "食用农产品零售市场配备检验设备和检验人员，或者委托依法取得资质认定的检验机构，对进入零售市场销售的食用农产品进行检验"⟩
theorem rule_0060519ef94d_24 (e : Evidence) (f : String → Fact) :
    ((review check_0060519ef94d_24 e).1 = .recorded ↔
      check_0060519ef94d_24.verbs ≠ [] ∧ e.scope check_0060519ef94d_24.context = .yes ∧
      e.sameSubject check_0060519ef94d_24.subject = .yes ∧
      ∀ v ∈ check_0060519ef94d_24.verbs, e.measure v check_0060519ef94d_24.subject = .yes) ∧
    review check_0060519ef94d_24 {e with outcome := f} = ((review check_0060519ef94d_24 e).1, f check_0060519ef94d_24.subject) :=
  ⟨recorded_iff check_0060519ef94d_24 e, outcome_independent check_0060519ef94d_24 e f⟩
example : tests check_0060519ef94d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
