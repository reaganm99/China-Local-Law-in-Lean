import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第四十一条（节选）　企业出口的技术、设备、货物等，具备进口方所在国家或者地区专利申请条件的，鼓励先行或者同时申请专利。
鼓励和支持措施的记录
-/
def check_a8fc664d59d5_41 : Rule :=
  ⟨"企业出口的技术、设备、货物等，具备进口方所在国家或者地区专利申请条件的，", ["鼓励"], "先行或者同时申请专利"⟩
theorem rule_a8fc664d59d5_41 (e : Evidence) (f : String → Fact) :
    ((review check_a8fc664d59d5_41 e).1 = .recorded ↔
      check_a8fc664d59d5_41.verbs ≠ [] ∧ e.scope check_a8fc664d59d5_41.context = .yes ∧
      e.sameSubject check_a8fc664d59d5_41.subject = .yes ∧
      ∀ v ∈ check_a8fc664d59d5_41.verbs, e.measure v check_a8fc664d59d5_41.subject = .yes) ∧
    review check_a8fc664d59d5_41 {e with outcome := f} = ((review check_a8fc664d59d5_41 e).1, f check_a8fc664d59d5_41.subject) :=
  ⟨recorded_iff check_a8fc664d59d5_41 e, outcome_independent check_a8fc664d59d5_41 e f⟩
example : tests check_a8fc664d59d5_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益，为人民服务，对人民负责，受人民监督。
地方治理明确措施的记录
-/
def check_98e040e8498d_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_98e040e8498d_3 (e : Evidence) (f : String → Fact) :
    ((review check_98e040e8498d_3 e).1 = .recorded ↔
      check_98e040e8498d_3.verbs ≠ [] ∧ e.scope check_98e040e8498d_3.context = .yes ∧
      e.sameSubject check_98e040e8498d_3.subject = .yes ∧
      ∀ v ∈ check_98e040e8498d_3.verbs, e.measure v check_98e040e8498d_3.subject = .yes) ∧
    review check_98e040e8498d_3 {e with outcome := f} = ((review check_98e040e8498d_3 e).1, f check_98e040e8498d_3.subject) :=
  ⟨recorded_iff check_98e040e8498d_3 e, outcome_independent check_98e040e8498d_3 e f⟩
example : tests check_98e040e8498d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十六条（节选）　省级人才引进相关项目优先支持兰白自创区发展，国务院特殊津贴以及省高级人才等津（补）贴享受人员评选优先向兰白自创区倾斜。
鼓励和支持措施的记录
-/
def check_32685eeb93e6_36 : Rule :=
  ⟨"省级人才引进相关项目优先", ["支持"], "兰白自创区发展"⟩
theorem rule_32685eeb93e6_36 (e : Evidence) (f : String → Fact) :
    ((review check_32685eeb93e6_36 e).1 = .recorded ↔
      check_32685eeb93e6_36.verbs ≠ [] ∧ e.scope check_32685eeb93e6_36.context = .yes ∧
      e.sameSubject check_32685eeb93e6_36.subject = .yes ∧
      ∀ v ∈ check_32685eeb93e6_36.verbs, e.measure v check_32685eeb93e6_36.subject = .yes) ∧
    review check_32685eeb93e6_36 {e with outcome := f} = ((review check_32685eeb93e6_36 e).1, f check_32685eeb93e6_36.subject) :=
  ⟨recorded_iff check_32685eeb93e6_36 e, outcome_independent check_32685eeb93e6_36 e f⟩
example : tests check_32685eeb93e6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十一条（节选）　省人民代表大会及其常务委员会通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，促进科学立法、民主立法。
地方治理明确措施的记录
-/
def check_32091514bb1a_11 : Rule :=
  ⟨"省人民代表大会及其常务委员会通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，", ["促进"], "科学立法、民主立法"⟩
theorem rule_32091514bb1a_11 (e : Evidence) (f : String → Fact) :
    ((review check_32091514bb1a_11 e).1 = .recorded ↔
      check_32091514bb1a_11.verbs ≠ [] ∧ e.scope check_32091514bb1a_11.context = .yes ∧
      e.sameSubject check_32091514bb1a_11.subject = .yes ∧
      ∀ v ∈ check_32091514bb1a_11.verbs, e.measure v check_32091514bb1a_11.subject = .yes) ∧
    review check_32091514bb1a_11 {e with outcome := f} = ((review check_32091514bb1a_11 e).1, f check_32091514bb1a_11.subject) :=
  ⟨recorded_iff check_32091514bb1a_11 e, outcome_independent check_32091514bb1a_11 e f⟩
example : tests check_32091514bb1a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二条（节选）　义务教育分为初等义务教育和初级中等义务教育（含初级职业技术教育，下同）两个阶段，执行国家规定的义务教育基本学制。
地方治理明确措施的记录
-/
def check_8ea3a0226edc_2 : Rule :=
  ⟨"义务教育分为初等义务教育和初级中等义务教育（含初级职业技术教育，下同）两个阶段，", ["执行"], "国家规定的义务教育基本学制"⟩
theorem rule_8ea3a0226edc_2 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_2 e).1 = .recorded ↔
      check_8ea3a0226edc_2.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_2.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_2.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_2.verbs, e.measure v check_8ea3a0226edc_2.subject = .yes) ∧
    review check_8ea3a0226edc_2 {e with outcome := f} = ((review check_8ea3a0226edc_2 e).1, f check_8ea3a0226edc_2.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_2 e, outcome_independent check_8ea3a0226edc_2 e f⟩
example : tests check_8ea3a0226edc_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第七条（节选）　各级人民政府的教育行政主管部门为实施本办法的主管部门，负责实施九年制义务教育的具体规划。
地方治理明确措施的记录
-/
def check_8ea3a0226edc_7 : Rule :=
  ⟨"各级人民政府的教育行政主管部门为实施本办法的主管部门，负责", ["实施"], "九年制义务教育的具体规划"⟩
theorem rule_8ea3a0226edc_7 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_7 e).1 = .recorded ↔
      check_8ea3a0226edc_7.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_7.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_7.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_7.verbs, e.measure v check_8ea3a0226edc_7.subject = .yes) ∧
    review check_8ea3a0226edc_7 {e with outcome := f} = ((review check_8ea3a0226edc_7 e).1, f check_8ea3a0226edc_7.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_7 e, outcome_independent check_8ea3a0226edc_7 e f⟩
example : tests check_8ea3a0226edc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十二条（节选）　各级教育行政主管部门和学校要加强学籍管理，建立健全学生流失报告制度。
地方治理明确措施的记录
-/
def check_8ea3a0226edc_12 : Rule :=
  ⟨"各级教育行政主管部门和学校要加强学籍管理，", ["建立"], "健全学生流失报告制度"⟩
theorem rule_8ea3a0226edc_12 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_12 e).1 = .recorded ↔
      check_8ea3a0226edc_12.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_12.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_12.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_12.verbs, e.measure v check_8ea3a0226edc_12.subject = .yes) ∧
    review check_8ea3a0226edc_12 {e with outcome := f} = ((review check_8ea3a0226edc_12 e).1, f check_8ea3a0226edc_12.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_12 e, outcome_independent check_8ea3a0226edc_12 e f⟩
example : tests check_8ea3a0226edc_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二条（节选）　全省各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_c41837ddbaee_2 : Rule :=
  ⟨"全省各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_c41837ddbaee_2 (e : Evidence) (f : String → Fact) :
    ((review check_c41837ddbaee_2 e).1 = .recorded ↔
      check_c41837ddbaee_2.verbs ≠ [] ∧ e.scope check_c41837ddbaee_2.context = .yes ∧
      e.sameSubject check_c41837ddbaee_2.subject = .yes ∧
      ∀ v ∈ check_c41837ddbaee_2.verbs, e.measure v check_c41837ddbaee_2.subject = .yes) ∧
    review check_c41837ddbaee_2 {e with outcome := f} = ((review check_c41837ddbaee_2 e).1, f check_c41837ddbaee_2.subject) :=
  ⟨recorded_iff check_c41837ddbaee_2 e, outcome_independent check_c41837ddbaee_2 e f⟩
example : tests check_c41837ddbaee_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十条（节选）　常务委员会运用现代信息技术开展联网监督，依法建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。
地方治理明确措施的记录
-/
def check_e774851a4655_40 : Rule :=
  ⟨"常务委员会运用现代信息技术开展联网监督，依法", ["建立"], "健全信息共享和工作贯通协调机制"⟩
theorem rule_e774851a4655_40 (e : Evidence) (f : String → Fact) :
    ((review check_e774851a4655_40 e).1 = .recorded ↔
      check_e774851a4655_40.verbs ≠ [] ∧ e.scope check_e774851a4655_40.context = .yes ∧
      e.sameSubject check_e774851a4655_40.subject = .yes ∧
      ∀ v ∈ check_e774851a4655_40.verbs, e.measure v check_e774851a4655_40.subject = .yes) ∧
    review check_e774851a4655_40 {e with outcome := f} = ((review check_e774851a4655_40 e).1, f check_e774851a4655_40.subject) :=
  ⟨recorded_iff check_e774851a4655_40 e, outcome_independent check_e774851a4655_40 e f⟩
example : tests check_e774851a4655_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第五条（节选）　各级归国华侨联合会代表归侨、侨眷利益，维护归侨、侨眷的合法权益。
地方治理明确措施的记录
-/
def check_0bada2df6129_5 : Rule :=
  ⟨"各级归国华侨联合会代表归侨、侨眷利益，", ["维护"], "归侨、侨眷的合法权益"⟩
theorem rule_0bada2df6129_5 (e : Evidence) (f : String → Fact) :
    ((review check_0bada2df6129_5 e).1 = .recorded ↔
      check_0bada2df6129_5.verbs ≠ [] ∧ e.scope check_0bada2df6129_5.context = .yes ∧
      e.sameSubject check_0bada2df6129_5.subject = .yes ∧
      ∀ v ∈ check_0bada2df6129_5.verbs, e.measure v check_0bada2df6129_5.subject = .yes) ∧
    review check_0bada2df6129_5 {e with outcome := f} = ((review check_0bada2df6129_5 e).1, f check_0bada2df6129_5.subject) :=
  ⟨recorded_iff check_0bada2df6129_5 e, outcome_independent check_0bada2df6129_5 e f⟩
example : tests check_0bada2df6129_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十四条（节选）　各级人民政府要设立教师培训专项经费，各级教育行政主管部门、学校主管部门和学校，要制定教师培训计划，采取多种形式开展教师学历达标培训，保障教师进修和培训的权利。
地方治理明确措施的记录
-/
def check_3ffcf0a7a46a_14 : Rule :=
  ⟨"各级人民政府要设立教师培训专项经费，各级教育行政主管部门、学校主管部门和学校，要制定教师培训计划，", ["采取"], "多种形式开展教师学历达标培训"⟩
theorem rule_3ffcf0a7a46a_14 (e : Evidence) (f : String → Fact) :
    ((review check_3ffcf0a7a46a_14 e).1 = .recorded ↔
      check_3ffcf0a7a46a_14.verbs ≠ [] ∧ e.scope check_3ffcf0a7a46a_14.context = .yes ∧
      e.sameSubject check_3ffcf0a7a46a_14.subject = .yes ∧
      ∀ v ∈ check_3ffcf0a7a46a_14.verbs, e.measure v check_3ffcf0a7a46a_14.subject = .yes) ∧
    review check_3ffcf0a7a46a_14 {e with outcome := f} = ((review check_3ffcf0a7a46a_14 e).1, f check_3ffcf0a7a46a_14.subject) :=
  ⟨recorded_iff check_3ffcf0a7a46a_14 e, outcome_independent check_3ffcf0a7a46a_14 e f⟩
example : tests check_3ffcf0a7a46a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门应当加强数据法律法规和相关知识的宣传普及，报刊、广播、电视、互联网等媒体应当开展相关公益宣传，推动形成全社会共同促进数字化发展和维护数据安全的良好氛围。
地方治理明确措施的记录
-/
def check_178da1c14f8d_53 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当加强数据法律法规和相关知识的宣传普及，报刊、广播、电视、互联网等媒体应当", ["开展"], "相关公益宣传"⟩
theorem rule_178da1c14f8d_53 (e : Evidence) (f : String → Fact) :
    ((review check_178da1c14f8d_53 e).1 = .recorded ↔
      check_178da1c14f8d_53.verbs ≠ [] ∧ e.scope check_178da1c14f8d_53.context = .yes ∧
      e.sameSubject check_178da1c14f8d_53.subject = .yes ∧
      ∀ v ∈ check_178da1c14f8d_53.verbs, e.measure v check_178da1c14f8d_53.subject = .yes) ∧
    review check_178da1c14f8d_53 {e with outcome := f} = ((review check_178da1c14f8d_53 e).1, f check_178da1c14f8d_53.subject) :=
  ⟨recorded_iff check_178da1c14f8d_53 e, outcome_independent check_178da1c14f8d_53 e f⟩
example : tests check_178da1c14f8d_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第十条（节选）　加强与毗邻省份在气候资源保护和开发利用领域的沟通协作，健全信息共享机制，优化气象探测设施布局，加强云水资源等合作开发利用，推动气候资源保护和开发利用区域协同发展。
地方治理明确措施的记录
-/
def check_b51748c5ba90_10 : Rule :=
  ⟨"加强与毗邻省份在气候资源保护和开发利用领域的沟通协作，", ["健全"], "信息共享机制"⟩
theorem rule_b51748c5ba90_10 (e : Evidence) (f : String → Fact) :
    ((review check_b51748c5ba90_10 e).1 = .recorded ↔
      check_b51748c5ba90_10.verbs ≠ [] ∧ e.scope check_b51748c5ba90_10.context = .yes ∧
      e.sameSubject check_b51748c5ba90_10.subject = .yes ∧
      ∀ v ∈ check_b51748c5ba90_10.verbs, e.measure v check_b51748c5ba90_10.subject = .yes) ∧
    review check_b51748c5ba90_10 {e with outcome := f} = ((review check_b51748c5ba90_10 e).1, f check_b51748c5ba90_10.subject) :=
  ⟨recorded_iff check_b51748c5ba90_10 e, outcome_independent check_b51748c5ba90_10 e f⟩
example : tests check_b51748c5ba90_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第二条（节选）　法治宣传教育坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，弘扬社会主义核心价值观和社会主义法治精神，坚持以人民为中心、服务大局，守正创新、普治并举，因地制宜、精准施策，推动法治宣传教育提质增效、全面发展。
方针原则的适用记录
-/
def check_6c35e2814077_2 : Rule :=
  ⟨"法治宣传教育坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", ["贯彻"], "习近平法治思想"⟩
theorem rule_6c35e2814077_2 (e : Evidence) (f : String → Fact) :
    ((review check_6c35e2814077_2 e).1 = .recorded ↔
      check_6c35e2814077_2.verbs ≠ [] ∧ e.scope check_6c35e2814077_2.context = .yes ∧
      e.sameSubject check_6c35e2814077_2.subject = .yes ∧
      ∀ v ∈ check_6c35e2814077_2.verbs, e.measure v check_6c35e2814077_2.subject = .yes) ∧
    review check_6c35e2814077_2 {e with outcome := f} = ((review check_6c35e2814077_2 e).1, f check_6c35e2814077_2.subject) :=
  ⟨recorded_iff check_6c35e2814077_2 e, outcome_independent check_6c35e2814077_2 e f⟩
example : tests check_6c35e2814077_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第三条（节选）　科协依照法律、法规独立负责地开展工作，坚持科学技术是第一生产力的思想，贯彻国家科技工作基本方针，团结和组织广大科技工作者，促进科学技术的繁荣与发展、普及与推广，促进科技人才的成长与提高，科学技术与经济建设的紧密结合，为提高全省各民族的科学文化素质服务。
方针原则的适用记录
-/
def check_084502eb7457_3 : Rule :=
  ⟨"科协依照法律、法规独立负责地开展工作，坚持科学技术是第一生产力的思想，", ["贯彻"], "国家科技工作基本方针"⟩
theorem rule_084502eb7457_3 (e : Evidence) (f : String → Fact) :
    ((review check_084502eb7457_3 e).1 = .recorded ↔
      check_084502eb7457_3.verbs ≠ [] ∧ e.scope check_084502eb7457_3.context = .yes ∧
      e.sameSubject check_084502eb7457_3.subject = .yes ∧
      ∀ v ∈ check_084502eb7457_3.verbs, e.measure v check_084502eb7457_3.subject = .yes) ∧
    review check_084502eb7457_3 {e with outcome := f} = ((review check_084502eb7457_3 e).1, f check_084502eb7457_3.subject) :=
  ⟨recorded_iff check_084502eb7457_3 e, outcome_independent check_084502eb7457_3 e f⟩
example : tests check_084502eb7457_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十二条（节选）　科协开展学术活动，加强学术交流，活跃学术思想，提高学术水平，推进学科发展。
地方治理明确措施的记录
-/
def check_084502eb7457_12 : Rule :=
  ⟨"科协开展学术活动，", ["加强"], "学术交流"⟩
theorem rule_084502eb7457_12 (e : Evidence) (f : String → Fact) :
    ((review check_084502eb7457_12 e).1 = .recorded ↔
      check_084502eb7457_12.verbs ≠ [] ∧ e.scope check_084502eb7457_12.context = .yes ∧
      e.sameSubject check_084502eb7457_12.subject = .yes ∧
      ∀ v ∈ check_084502eb7457_12.verbs, e.measure v check_084502eb7457_12.subject = .yes) ∧
    review check_084502eb7457_12 {e with outcome := f} = ((review check_084502eb7457_12 e).1, f check_084502eb7457_12.subject) :=
  ⟨recorded_iff check_084502eb7457_12 e, outcome_independent check_084502eb7457_12 e f⟩
example : tests check_084502eb7457_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第二十条（节选）　各级人民政府应鼓励和支持科协兴办各种科技实体，开展合法的技术贸易和技术中介活动，并给予有关优惠政策和经费支持，增强科协发展能力。
地方治理明确措施的记录
-/
def check_084502eb7457_20 : Rule :=
  ⟨"各级人民政府应鼓励和支持科协兴办各种科技实体，", ["开展"], "合法的技术贸易和技术中介活动"⟩
theorem rule_084502eb7457_20 (e : Evidence) (f : String → Fact) :
    ((review check_084502eb7457_20 e).1 = .recorded ↔
      check_084502eb7457_20.verbs ≠ [] ∧ e.scope check_084502eb7457_20.context = .yes ∧
      e.sameSubject check_084502eb7457_20.subject = .yes ∧
      ∀ v ∈ check_084502eb7457_20.verbs, e.measure v check_084502eb7457_20.subject = .yes) ∧
    review check_084502eb7457_20 {e with outcome := f} = ((review check_084502eb7457_20 e).1, f check_084502eb7457_20.subject) :=
  ⟨recorded_iff check_084502eb7457_20 e, outcome_independent check_084502eb7457_20 e f⟩
example : tests check_084502eb7457_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十条（节选）　本省加强与其他省区市在红色资源保护传承方面的联动合作，推动红色资源保护与传承工作交流，增进区域合作和协同发展。
地方治理明确措施的记录
-/
def check_746700117999_10 : Rule :=
  ⟨"本省加强与其他省区市在红色资源保护传承方面的联动合作，", ["推动"], "红色资源保护与传承工作交流"⟩
theorem rule_746700117999_10 (e : Evidence) (f : String → Fact) :
    ((review check_746700117999_10 e).1 = .recorded ↔
      check_746700117999_10.verbs ≠ [] ∧ e.scope check_746700117999_10.context = .yes ∧
      e.sameSubject check_746700117999_10.subject = .yes ∧
      ∀ v ∈ check_746700117999_10.verbs, e.measure v check_746700117999_10.subject = .yes) ∧
    review check_746700117999_10 {e with outcome := f} = ((review check_746700117999_10 e).1, f check_746700117999_10.subject) :=
  ⟨recorded_iff check_746700117999_10 e, outcome_independent check_746700117999_10 e f⟩
example : tests check_746700117999_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第三条（节选）　黄河流域生态保护和高质量发展，坚持党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则。
地方治理明确措施的记录
-/
def check_480693c61ae8_3 : Rule :=
  ⟨"黄河流域生态保护和高质量发展，坚持党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，", ["统筹"], "谋划、协同推进的原则"⟩
theorem rule_480693c61ae8_3 (e : Evidence) (f : String → Fact) :
    ((review check_480693c61ae8_3 e).1 = .recorded ↔
      check_480693c61ae8_3.verbs ≠ [] ∧ e.scope check_480693c61ae8_3.context = .yes ∧
      e.sameSubject check_480693c61ae8_3.subject = .yes ∧
      ∀ v ∈ check_480693c61ae8_3.verbs, e.measure v check_480693c61ae8_3.subject = .yes) ∧
    review check_480693c61ae8_3 {e with outcome := f} = ((review check_480693c61ae8_3 e).1, f check_480693c61ae8_3.subject) :=
  ⟨recorded_iff check_480693c61ae8_3 e, outcome_independent check_480693c61ae8_3 e f⟩
example : tests check_480693c61ae8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第七十条（节选）　本省开展与“一带一路”沿线国家、区域、城市等的对外交流和经贸合作，建立对外开放平台，依托兰州新区建设，培育建设内陆自贸区、保税区，推进国际物流中转枢纽和国际贸易集散中心建设，提升对外开放层次和空间，打造沿黄开放高地。
地方治理明确措施的记录
-/
def check_480693c61ae8_70 : Rule :=
  ⟨"本省开展与“一带一路”沿线国家、区域、城市等的对外交流和经贸合作，", ["建立"], "对外开放平台"⟩
theorem rule_480693c61ae8_70 (e : Evidence) (f : String → Fact) :
    ((review check_480693c61ae8_70 e).1 = .recorded ↔
      check_480693c61ae8_70.verbs ≠ [] ∧ e.scope check_480693c61ae8_70.context = .yes ∧
      e.sameSubject check_480693c61ae8_70.subject = .yes ∧
      ∀ v ∈ check_480693c61ae8_70.verbs, e.measure v check_480693c61ae8_70.subject = .yes) ∧
    review check_480693c61ae8_70 {e with outcome := f} = ((review check_480693c61ae8_70 e).1, f check_480693c61ae8_70.subject) :=
  ⟨recorded_iff check_480693c61ae8_70 e, outcome_independent check_480693c61ae8_70 e f⟩
example : tests check_480693c61ae8_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
