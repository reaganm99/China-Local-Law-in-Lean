import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，旗帜鲜明讲政治，坚决维护党中央权威和集中统一领导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，自觉在思想上政治上行动上同以习近平同志为核心的党中央保持高度一致，把党的领导贯彻落实到人大工作各方面全过程，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_7e6495edd671_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，旗帜鲜明讲政治，坚决维护党中央权威和集中统一领导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，自觉在思想上政治上行动上同以习近平同志为核心的党中央保持高度一致，把党的领导贯彻落实到人大工作各方面全过程，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_7e6495edd671_2 (e : Evidence) (f : String → Fact) :
    ((review check_7e6495edd671_2 e).1 = .recorded ↔
      check_7e6495edd671_2.verbs ≠ [] ∧ e.scope check_7e6495edd671_2.context = .yes ∧
      e.sameSubject check_7e6495edd671_2.subject = .yes ∧
      ∀ v ∈ check_7e6495edd671_2.verbs, e.measure v check_7e6495edd671_2.subject = .yes) ∧
    review check_7e6495edd671_2 {e with outcome := f} = ((review check_7e6495edd671_2 e).1, f check_7e6495edd671_2.subject) :=
  ⟨recorded_iff check_7e6495edd671_2 e, outcome_independent check_7e6495edd671_2 e f⟩
example : tests check_7e6495edd671_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五条（节选）　加强对选举工作人员的培训，使之明确选举工作的法律规定、方法和步骤，树立严格依法办事的思想，做好选举工作。
地方行动与政策成效分开记录
-/
def check_187968d4aeae_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对选举工作人员的培训，使之明确选举工作的法律规定、方法和步骤，树立严格依法办事的思想，做好选举工作"⟩
theorem rule_187968d4aeae_5 (e : Evidence) (f : String → Fact) :
    ((review check_187968d4aeae_5 e).1 = .recorded ↔
      check_187968d4aeae_5.verbs ≠ [] ∧ e.scope check_187968d4aeae_5.context = .yes ∧
      e.sameSubject check_187968d4aeae_5.subject = .yes ∧
      ∀ v ∈ check_187968d4aeae_5.verbs, e.measure v check_187968d4aeae_5.subject = .yes) ∧
    review check_187968d4aeae_5 {e with outcome := f} = ((review check_187968d4aeae_5 e).1, f check_187968d4aeae_5.subject) :=
  ⟨recorded_iff check_187968d4aeae_5 e, outcome_independent check_187968d4aeae_5 e f⟩
example : tests check_187968d4aeae_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十二条（节选）　本省推行危险废物全过程数字化管控，推进危险废物源头管理。
地方行动与政策成效分开记录
-/
def check_9e85cf7fb87a_22 : Rule :=
  ⟨"本省", ["推行"], "危险废物全过程数字化管控，推进危险废物源头管理"⟩
theorem rule_9e85cf7fb87a_22 (e : Evidence) (f : String → Fact) :
    ((review check_9e85cf7fb87a_22 e).1 = .recorded ↔
      check_9e85cf7fb87a_22.verbs ≠ [] ∧ e.scope check_9e85cf7fb87a_22.context = .yes ∧
      e.sameSubject check_9e85cf7fb87a_22.subject = .yes ∧
      ∀ v ∈ check_9e85cf7fb87a_22.verbs, e.measure v check_9e85cf7fb87a_22.subject = .yes) ∧
    review check_9e85cf7fb87a_22 {e with outcome := f} = ((review check_9e85cf7fb87a_22 e).1, f check_9e85cf7fb87a_22.subject) :=
  ⟨recorded_iff check_9e85cf7fb87a_22 e, outcome_independent check_9e85cf7fb87a_22 e f⟩
example : tests check_9e85cf7fb87a_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十二条（节选）　县级以上的地方各级人民代表大会常务委员会设立代表工作委员会，作为常务委员会的工作机构。
地方行动与政策成效分开记录
-/
def check_84ad85b43a94_12 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["设立"], "代表工作委员会，作为常务委员会的工作机构"⟩
theorem rule_84ad85b43a94_12 (e : Evidence) (f : String → Fact) :
    ((review check_84ad85b43a94_12 e).1 = .recorded ↔
      check_84ad85b43a94_12.verbs ≠ [] ∧ e.scope check_84ad85b43a94_12.context = .yes ∧
      e.sameSubject check_84ad85b43a94_12.subject = .yes ∧
      ∀ v ∈ check_84ad85b43a94_12.verbs, e.measure v check_84ad85b43a94_12.subject = .yes) ∧
    review check_84ad85b43a94_12 {e with outcome := f} = ((review check_84ad85b43a94_12 e).1, f check_84ad85b43a94_12.subject) :=
  ⟨recorded_iff check_84ad85b43a94_12 e, outcome_independent check_84ad85b43a94_12 e f⟩
example : tests check_84ad85b43a94_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十八条（节选）　鼓励企业与大专院校、科研单位及奶业协会联合，开展技术创新，提高研制新产品能力，引进先进的生产工艺，开发高附加值优质乳制品，适应不同消费群体的需求。
地方行动与政策成效分开记录
-/
def check_0256bb63654b_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业与大专院校、科研单位及奶业协会联合，开展技术创新，提高研制新产品能力，引进先进的生产工艺，开发高附加值优质乳制品，适应不同消费群体的需求"⟩
theorem rule_0256bb63654b_38 (e : Evidence) (f : String → Fact) :
    ((review check_0256bb63654b_38 e).1 = .recorded ↔
      check_0256bb63654b_38.verbs ≠ [] ∧ e.scope check_0256bb63654b_38.context = .yes ∧
      e.sameSubject check_0256bb63654b_38.subject = .yes ∧
      ∀ v ∈ check_0256bb63654b_38.verbs, e.measure v check_0256bb63654b_38.subject = .yes) ∧
    review check_0256bb63654b_38 {e with outcome := f} = ((review check_0256bb63654b_38 e).1, f check_0256bb63654b_38.subject) :=
  ⟨recorded_iff check_0256bb63654b_38 e, outcome_independent check_0256bb63654b_38 e f⟩
example : tests check_0256bb63654b_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十二条（节选）　支持执业医师到居家和社区养老服务组织内设置的医疗机构开展多机构执业活动。
地方行动与政策成效分开记录
-/
def check_fce799a30c2e_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "执业医师到居家和社区养老服务组织内设置的医疗机构开展多机构执业活动"⟩
theorem rule_fce799a30c2e_22 (e : Evidence) (f : String → Fact) :
    ((review check_fce799a30c2e_22 e).1 = .recorded ↔
      check_fce799a30c2e_22.verbs ≠ [] ∧ e.scope check_fce799a30c2e_22.context = .yes ∧
      e.sameSubject check_fce799a30c2e_22.subject = .yes ∧
      ∀ v ∈ check_fce799a30c2e_22.verbs, e.measure v check_fce799a30c2e_22.subject = .yes) ∧
    review check_fce799a30c2e_22 {e with outcome := f} = ((review check_fce799a30c2e_22 e).1, f check_fce799a30c2e_22.subject) :=
  ⟨recorded_iff check_fce799a30c2e_22 e, outcome_independent check_fce799a30c2e_22 e f⟩
example : tests check_fce799a30c2e_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第五条（节选）　本省设立省、市、县、乡、村五级林长组织体系。
地方行动与政策成效分开记录
-/
def check_08e2b34a6958_5 : Rule :=
  ⟨"本省", ["设立"], "省、市、县、乡、村五级林长组织体系"⟩
theorem rule_08e2b34a6958_5 (e : Evidence) (f : String → Fact) :
    ((review check_08e2b34a6958_5 e).1 = .recorded ↔
      check_08e2b34a6958_5.verbs ≠ [] ∧ e.scope check_08e2b34a6958_5.context = .yes ∧
      e.sameSubject check_08e2b34a6958_5.subject = .yes ∧
      ∀ v ∈ check_08e2b34a6958_5.verbs, e.measure v check_08e2b34a6958_5.subject = .yes) ∧
    review check_08e2b34a6958_5 {e with outcome := f} = ((review check_08e2b34a6958_5 e).1, f check_08e2b34a6958_5.subject) :=
  ⟨recorded_iff check_08e2b34a6958_5 e, outcome_independent check_08e2b34a6958_5 e f⟩
example : tests check_08e2b34a6958_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五条（节选）　鼓励和支持档案科学研究和技术创新，促进科技成果在档案收集、整理、保护、利用、信息化建设、安全风险防范等方面的转化和应用，推动档案科技进步。
同一事项的两项地方行动记录
-/
def check_ed81c7c294a7_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "档案科学研究和技术创新，促进科技成果在档案收集、整理、保护、利用、信息化建设、安全风险防范等方面的转化和应用，推动档案科技进步"⟩
theorem rule_ed81c7c294a7_5 (e : Evidence) (f : String → Fact) :
    ((review check_ed81c7c294a7_5 e).1 = .recorded ↔
      check_ed81c7c294a7_5.verbs ≠ [] ∧ e.scope check_ed81c7c294a7_5.context = .yes ∧
      e.sameSubject check_ed81c7c294a7_5.subject = .yes ∧
      ∀ v ∈ check_ed81c7c294a7_5.verbs, e.measure v check_ed81c7c294a7_5.subject = .yes) ∧
    review check_ed81c7c294a7_5 {e with outcome := f} = ((review check_ed81c7c294a7_5 e).1, f check_ed81c7c294a7_5.subject) :=
  ⟨recorded_iff check_ed81c7c294a7_5 e, outcome_independent check_ed81c7c294a7_5 e f⟩
example : tests check_ed81c7c294a7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二十五条（节选）　本省实行新生儿疾病筛查制度。
地方行动与政策成效分开记录
-/
def check_2faecfb8e650_25 : Rule :=
  ⟨"本省", ["实行"], "新生儿疾病筛查制度"⟩
theorem rule_2faecfb8e650_25 (e : Evidence) (f : String → Fact) :
    ((review check_2faecfb8e650_25 e).1 = .recorded ↔
      check_2faecfb8e650_25.verbs ≠ [] ∧ e.scope check_2faecfb8e650_25.context = .yes ∧
      e.sameSubject check_2faecfb8e650_25.subject = .yes ∧
      ∀ v ∈ check_2faecfb8e650_25.verbs, e.measure v check_2faecfb8e650_25.subject = .yes) ∧
    review check_2faecfb8e650_25 {e with outcome := f} = ((review check_2faecfb8e650_25 e).1, f check_2faecfb8e650_25.subject) :=
  ⟨recorded_iff check_2faecfb8e650_25 e, outcome_independent check_2faecfb8e650_25 e f⟩
example : tests check_2faecfb8e650_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四十三条（节选）　县级以上卫生和计划生育行政部门设立母婴保健监督员。
地方行动与政策成效分开记录
-/
def check_2faecfb8e650_43 : Rule :=
  ⟨"县级以上卫生和计划生育行政部门", ["设立"], "母婴保健监督员"⟩
theorem rule_2faecfb8e650_43 (e : Evidence) (f : String → Fact) :
    ((review check_2faecfb8e650_43 e).1 = .recorded ↔
      check_2faecfb8e650_43.verbs ≠ [] ∧ e.scope check_2faecfb8e650_43.context = .yes ∧
      e.sameSubject check_2faecfb8e650_43.subject = .yes ∧
      ∀ v ∈ check_2faecfb8e650_43.verbs, e.measure v check_2faecfb8e650_43.subject = .yes) ∧
    review check_2faecfb8e650_43 {e with outcome := f} = ((review check_2faecfb8e650_43 e).1, f check_2faecfb8e650_43.subject) :=
  ⟨recorded_iff check_2faecfb8e650_43 e, outcome_independent check_2faecfb8e650_43 e f⟩
example : tests check_2faecfb8e650_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二十三条（节选）　提倡民办学校参加学校责任保险，受教育者参加意外伤害保险。
地方行动与政策成效分开记录
-/
def check_22f965fc617c_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "民办学校参加学校责任保险，受教育者参加意外伤害保险"⟩
theorem rule_22f965fc617c_23 (e : Evidence) (f : String → Fact) :
    ((review check_22f965fc617c_23 e).1 = .recorded ↔
      check_22f965fc617c_23.verbs ≠ [] ∧ e.scope check_22f965fc617c_23.context = .yes ∧
      e.sameSubject check_22f965fc617c_23.subject = .yes ∧
      ∀ v ∈ check_22f965fc617c_23.verbs, e.measure v check_22f965fc617c_23.subject = .yes) ∧
    review check_22f965fc617c_23 {e with outcome := f} = ((review check_22f965fc617c_23 e).1, f check_22f965fc617c_23.subject) :=
  ⟨recorded_iff check_22f965fc617c_23 e, outcome_independent check_22f965fc617c_23 e f⟩
example : tests check_22f965fc617c_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十四条（节选）　鼓励国家工作人员、现役军人和大专院校学生率先献血，发挥表率作用。
地方行动与政策成效分开记录
-/
def check_0bad8bc0616e_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "国家工作人员、现役军人和大专院校学生率先献血，发挥表率作用"⟩
theorem rule_0bad8bc0616e_14 (e : Evidence) (f : String → Fact) :
    ((review check_0bad8bc0616e_14 e).1 = .recorded ↔
      check_0bad8bc0616e_14.verbs ≠ [] ∧ e.scope check_0bad8bc0616e_14.context = .yes ∧
      e.sameSubject check_0bad8bc0616e_14.subject = .yes ∧
      ∀ v ∈ check_0bad8bc0616e_14.verbs, e.measure v check_0bad8bc0616e_14.subject = .yes) ∧
    review check_0bad8bc0616e_14 {e with outcome := f} = ((review check_0bad8bc0616e_14 e).1, f check_0bad8bc0616e_14.subject) :=
  ⟨recorded_iff check_0bad8bc0616e_14 e, outcome_independent check_0bad8bc0616e_14 e f⟩
example : tests check_0bad8bc0616e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十条（节选）　鼓励公民参加成分献血。
地方行动与政策成效分开记录
-/
def check_0bad8bc0616e_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民参加成分献血"⟩
theorem rule_0bad8bc0616e_20 (e : Evidence) (f : String → Fact) :
    ((review check_0bad8bc0616e_20 e).1 = .recorded ↔
      check_0bad8bc0616e_20.verbs ≠ [] ∧ e.scope check_0bad8bc0616e_20.context = .yes ∧
      e.sameSubject check_0bad8bc0616e_20.subject = .yes ∧
      ∀ v ∈ check_0bad8bc0616e_20.verbs, e.measure v check_0bad8bc0616e_20.subject = .yes) ∧
    review check_0bad8bc0616e_20 {e with outcome := f} = ((review check_0bad8bc0616e_20 e).1, f check_0bad8bc0616e_20.subject) :=
  ⟨recorded_iff check_0bad8bc0616e_20 e, outcome_independent check_0bad8bc0616e_20 e f⟩
example : tests check_0bad8bc0616e_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第七条（节选）　推动电梯生产、使用、维护保养等单位投保电梯责任保险，提高事故赔付能力。
地方行动与政策成效分开记录
-/
def check_d706d33accc0_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "电梯生产、使用、维护保养等单位投保电梯责任保险，提高事故赔付能力"⟩
theorem rule_d706d33accc0_7 (e : Evidence) (f : String → Fact) :
    ((review check_d706d33accc0_7 e).1 = .recorded ↔
      check_d706d33accc0_7.verbs ≠ [] ∧ e.scope check_d706d33accc0_7.context = .yes ∧
      e.sameSubject check_d706d33accc0_7.subject = .yes ∧
      ∀ v ∈ check_d706d33accc0_7.verbs, e.measure v check_d706d33accc0_7.subject = .yes) ∧
    review check_d706d33accc0_7 {e with outcome := f} = ((review check_d706d33accc0_7 e).1, f check_d706d33accc0_7.subject) :=
  ⟨recorded_iff check_d706d33accc0_7 e, outcome_independent check_d706d33accc0_7 e f⟩
example : tests check_d706d33accc0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四条（节选）　建立完善以初中后为重点的不同阶段的教育分流，初等、中等、高等职业教育相互衔接，职业学校教育和职业培训并举，与其他教育协调发展的职业教育体系和制度。
地方行动与政策成效分开记录
-/
def check_98b9df1fa250_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善以初中后为重点的不同阶段的教育分流，初等、中等、高等职业教育相互衔接，职业学校教育和职业培训并举，与其他教育协调发展的职业教育体系和制度"⟩
theorem rule_98b9df1fa250_4 (e : Evidence) (f : String → Fact) :
    ((review check_98b9df1fa250_4 e).1 = .recorded ↔
      check_98b9df1fa250_4.verbs ≠ [] ∧ e.scope check_98b9df1fa250_4.context = .yes ∧
      e.sameSubject check_98b9df1fa250_4.subject = .yes ∧
      ∀ v ∈ check_98b9df1fa250_4.verbs, e.measure v check_98b9df1fa250_4.subject = .yes) ∧
    review check_98b9df1fa250_4 {e with outcome := f} = ((review check_98b9df1fa250_4 e).1, f check_98b9df1fa250_4.subject) :=
  ⟨recorded_iff check_98b9df1fa250_4 e, outcome_independent check_98b9df1fa250_4 e f⟩
example : tests check_98b9df1fa250_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十条（节选）　推进煤矿瓦斯等共伴生矿产资源综合利用。
地方行动与政策成效分开记录
-/
def check_bfb2189f743e_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "煤矿瓦斯等共伴生矿产资源综合利用"⟩
theorem rule_bfb2189f743e_20 (e : Evidence) (f : String → Fact) :
    ((review check_bfb2189f743e_20 e).1 = .recorded ↔
      check_bfb2189f743e_20.verbs ≠ [] ∧ e.scope check_bfb2189f743e_20.context = .yes ∧
      e.sameSubject check_bfb2189f743e_20.subject = .yes ∧
      ∀ v ∈ check_bfb2189f743e_20.verbs, e.measure v check_bfb2189f743e_20.subject = .yes) ∧
    review check_bfb2189f743e_20 {e with outcome := f} = ((review check_bfb2189f743e_20 e).1, f check_bfb2189f743e_20.subject) :=
  ⟨recorded_iff check_bfb2189f743e_20 e, outcome_independent check_bfb2189f743e_20 e f⟩
example : tests check_bfb2189f743e_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
