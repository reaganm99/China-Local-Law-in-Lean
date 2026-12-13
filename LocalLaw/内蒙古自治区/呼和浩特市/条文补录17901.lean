import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五条（节选）　常务委员会践行以人民为中心的发展思想，坚持全过程人民民主，密切联系人民群众，听取和反映各族人民的意见和建议，加强同人大代表的联系，接受人大代表和人民群众的监督。
制度和政策行动的记录与成效分核
-/
def check_1e6d29cf4ee6_5 : Rule :=
  ⟨"常务委员会践行以人民为中心的发展思想，", ["坚持"], "全过程人民民主，密切联系人民群众，听取和反映各族人民的意见和建议，加强同人大代表的联系，接受人大代表和人民群众的监督"⟩
theorem rule_1e6d29cf4ee6_5 (e : Evidence) (f : String → Fact) :
    ((review check_1e6d29cf4ee6_5 e).1 = .recorded ↔
      check_1e6d29cf4ee6_5.verbs ≠ [] ∧ e.scope check_1e6d29cf4ee6_5.context = .yes ∧
      e.sameSubject check_1e6d29cf4ee6_5.subject = .yes ∧
      ∀ v ∈ check_1e6d29cf4ee6_5.verbs, e.measure v check_1e6d29cf4ee6_5.subject = .yes) ∧
    review check_1e6d29cf4ee6_5 {e with outcome := f} = ((review check_1e6d29cf4ee6_5 e).1, f check_1e6d29cf4ee6_5.subject) :=
  ⟨recorded_iff check_1e6d29cf4ee6_5 e, outcome_independent check_1e6d29cf4ee6_5 e f⟩
example : tests check_1e6d29cf4ee6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十四条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_225dcff0277c_14 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_225dcff0277c_14 (e : Evidence) (f : String → Fact) :
    ((review check_225dcff0277c_14 e).1 = .recorded ↔
      check_225dcff0277c_14.verbs ≠ [] ∧ e.scope check_225dcff0277c_14.context = .yes ∧
      e.sameSubject check_225dcff0277c_14.subject = .yes ∧
      ∀ v ∈ check_225dcff0277c_14.verbs, e.measure v check_225dcff0277c_14.subject = .yes) ∧
    review check_225dcff0277c_14 {e with outcome := f} = ((review check_225dcff0277c_14 e).1, f check_225dcff0277c_14.subject) :=
  ⟨recorded_iff check_225dcff0277c_14 e, outcome_independent check_225dcff0277c_14 e f⟩
example : tests check_225dcff0277c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第三条（节选）　中医药管理坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循中医药发展规律，促进中医药理论和实践的发展。
制度和政策行动的记录与成效分核
-/
def check_12f800b63261_3 : Rule :=
  ⟨"中医药管理", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循中医药发展规律，促进中医药理论和实践的发展"⟩
theorem rule_12f800b63261_3 (e : Evidence) (f : String → Fact) :
    ((review check_12f800b63261_3 e).1 = .recorded ↔
      check_12f800b63261_3.verbs ≠ [] ∧ e.scope check_12f800b63261_3.context = .yes ∧
      e.sameSubject check_12f800b63261_3.subject = .yes ∧
      ∀ v ∈ check_12f800b63261_3.verbs, e.measure v check_12f800b63261_3.subject = .yes) ∧
    review check_12f800b63261_3 {e with outcome := f} = ((review check_12f800b63261_3 e).1, f check_12f800b63261_3.subject) :=
  ⟨recorded_iff check_12f800b63261_3 e, outcome_independent check_12f800b63261_3 e f⟩
example : tests check_12f800b63261_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第七条（节选）　地名管理坚持尊重历史和现状，对历史悠久、具有纪念意义的地名予以保护。
制度和政策行动的记录与成效分核
-/
def check_9eac690d36ba_7 : Rule :=
  ⟨"地名管理", ["坚持"], "尊重历史和现状，对历史悠久、具有纪念意义的地名予以保护"⟩
theorem rule_9eac690d36ba_7 (e : Evidence) (f : String → Fact) :
    ((review check_9eac690d36ba_7 e).1 = .recorded ↔
      check_9eac690d36ba_7.verbs ≠ [] ∧ e.scope check_9eac690d36ba_7.context = .yes ∧
      e.sameSubject check_9eac690d36ba_7.subject = .yes ∧
      ∀ v ∈ check_9eac690d36ba_7.verbs, e.measure v check_9eac690d36ba_7.subject = .yes) ∧
    review check_9eac690d36ba_7 {e with outcome := f} = ((review check_9eac690d36ba_7 e).1, f check_9eac690d36ba_7.subject) :=
  ⟨recorded_iff check_9eac690d36ba_7 e, outcome_independent check_9eac690d36ba_7 e f⟩
example : tests check_9eac690d36ba_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三条（节选）　防治大气污染坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持政府主导、区域联动，规划先行、预防为主，源头治理、综合施治，社会参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_27e40f54ab2c_3 : Rule :=
  ⟨"防治大气污染", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持政府主导、区域联动，规划先行、预防为主，源头治理、综合施治，社会参与、损害担责的原则"⟩
theorem rule_27e40f54ab2c_3 (e : Evidence) (f : String → Fact) :
    ((review check_27e40f54ab2c_3 e).1 = .recorded ↔
      check_27e40f54ab2c_3.verbs ≠ [] ∧ e.scope check_27e40f54ab2c_3.context = .yes ∧
      e.sameSubject check_27e40f54ab2c_3.subject = .yes ∧
      ∀ v ∈ check_27e40f54ab2c_3.verbs, e.measure v check_27e40f54ab2c_3.subject = .yes) ∧
    review check_27e40f54ab2c_3 {e with outcome := f} = ((review check_27e40f54ab2c_3 e).1, f check_27e40f54ab2c_3.subject) :=
  ⟨recorded_iff check_27e40f54ab2c_3 e, outcome_independent check_27e40f54ab2c_3 e f⟩
example : tests check_27e40f54ab2c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三十七条（节选）　本市与包头市、鄂尔多斯市、乌兰察布市共同建立呼包鄂乌大气环境质量信息共享平台，实现大气污染源、环境空气质量监测与预报、气象观测、机动车排气污染检测、企业环境征信等信息的区域共享。
制度和政策行动的记录与成效分核
-/
def check_27e40f54ab2c_37 : Rule :=
  ⟨"本市与包头市、鄂尔多斯市、乌兰察布市共同", ["建立"], "呼包鄂乌大气环境质量信息共享平台，实现大气污染源、环境空气质量监测与预报、气象观测、机动车排气污染检测、企业环境征信等信息的区域共享"⟩
theorem rule_27e40f54ab2c_37 (e : Evidence) (f : String → Fact) :
    ((review check_27e40f54ab2c_37 e).1 = .recorded ↔
      check_27e40f54ab2c_37.verbs ≠ [] ∧ e.scope check_27e40f54ab2c_37.context = .yes ∧
      e.sameSubject check_27e40f54ab2c_37.subject = .yes ∧
      ∀ v ∈ check_27e40f54ab2c_37.verbs, e.measure v check_27e40f54ab2c_37.subject = .yes) ∧
    review check_27e40f54ab2c_37 {e with outcome := f} = ((review check_27e40f54ab2c_37 e).1, f check_27e40f54ab2c_37.subject) :=
  ⟨recorded_iff check_27e40f54ab2c_37 e, outcome_independent check_27e40f54ab2c_37 e f⟩
example : tests check_27e40f54ab2c_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三条（节选）　就业促进工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，践行社会主义核心价值观，实施就业优先战略，坚持劳动者自主择业、市场调节就业、政府促进就业和鼓励创业的方针，完善就业政策，拓宽就业渠道，优化就业结构，扩大就业规模，提升就业质量。
制度和政策行动的记录与成效分核
-/
def check_b867e2a67988_3 : Rule :=
  ⟨"就业促进工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，践行社会主义核心价值观，实施就业优先战略，坚持劳动者自主择业、市场调节就业、政府促进就业和鼓励创业的方针，完善就业政策，拓宽就业渠道，优化就业结构，扩大就业规模，提升就业质量"⟩
theorem rule_b867e2a67988_3 (e : Evidence) (f : String → Fact) :
    ((review check_b867e2a67988_3 e).1 = .recorded ↔
      check_b867e2a67988_3.verbs ≠ [] ∧ e.scope check_b867e2a67988_3.context = .yes ∧
      e.sameSubject check_b867e2a67988_3.subject = .yes ∧
      ∀ v ∈ check_b867e2a67988_3.verbs, e.measure v check_b867e2a67988_3.subject = .yes) ∧
    review check_b867e2a67988_3 {e with outcome := f} = ((review check_b867e2a67988_3 e).1, f check_b867e2a67988_3.subject) :=
  ⟨recorded_iff check_b867e2a67988_3 e, outcome_independent check_b867e2a67988_3 e f⟩
example : tests check_b867e2a67988_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十四条（节选）　市、旗县区人民政府大力发展现代职业教育，根据经济和产业发展需求，优化职业院校（含技工院校）专业设置，推进职普融通、产教融合，加强高素质技术技能人才培养。
制度和政策行动的记录与成效分核
-/
def check_b867e2a67988_34 : Rule :=
  ⟨"市、旗县区人民政府大力发展现代职业教育，根据经济和产业发展需求，", ["优化"], "职业院校（含技工院校）专业设置，推进职普融通、产教融合，加强高素质技术技能人才培养"⟩
theorem rule_b867e2a67988_34 (e : Evidence) (f : String → Fact) :
    ((review check_b867e2a67988_34 e).1 = .recorded ↔
      check_b867e2a67988_34.verbs ≠ [] ∧ e.scope check_b867e2a67988_34.context = .yes ∧
      e.sameSubject check_b867e2a67988_34.subject = .yes ∧
      ∀ v ∈ check_b867e2a67988_34.verbs, e.measure v check_b867e2a67988_34.subject = .yes) ∧
    review check_b867e2a67988_34 {e with outcome := f} = ((review check_b867e2a67988_34 e).1, f check_b867e2a67988_34.subject) :=
  ⟨recorded_iff check_b867e2a67988_34 e, outcome_independent check_b867e2a67988_34 e f⟩
example : tests check_b867e2a67988_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三条（节选）　接诉即办工作坚持以人民为中心的发展思想。
制度和政策行动的记录与成效分核
-/
def check_31938b23826a_3 : Rule :=
  ⟨"接诉即办工作", ["坚持"], "以人民为中心的发展思想"⟩
theorem rule_31938b23826a_3 (e : Evidence) (f : String → Fact) :
    ((review check_31938b23826a_3 e).1 = .recorded ↔
      check_31938b23826a_3.verbs ≠ [] ∧ e.scope check_31938b23826a_3.context = .yes ∧
      e.sameSubject check_31938b23826a_3.subject = .yes ∧
      ∀ v ∈ check_31938b23826a_3.verbs, e.measure v check_31938b23826a_3.subject = .yes) ∧
    review check_31938b23826a_3 {e with outcome := f} = ((review check_31938b23826a_3 e).1, f check_31938b23826a_3.subject) :=
  ⟨recorded_iff check_31938b23826a_3 e, outcome_independent check_31938b23826a_3 e f⟩
example : tests check_31938b23826a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第五条（节选）　村庄、集镇的规划建设，要结合当地特点和民族特色，鼓励采用新工艺、新材料、新技术。
制度和政策行动的记录与成效分核
-/
def check_5da3b8f500b4_5 : Rule :=
  ⟨"村庄、集镇的规划建设，要结合当地特点和民族特色，", ["鼓励"], "采用新工艺、新材料、新技术"⟩
theorem rule_5da3b8f500b4_5 (e : Evidence) (f : String → Fact) :
    ((review check_5da3b8f500b4_5 e).1 = .recorded ↔
      check_5da3b8f500b4_5.verbs ≠ [] ∧ e.scope check_5da3b8f500b4_5.context = .yes ∧
      e.sameSubject check_5da3b8f500b4_5.subject = .yes ∧
      ∀ v ∈ check_5da3b8f500b4_5.verbs, e.measure v check_5da3b8f500b4_5.subject = .yes) ∧
    review check_5da3b8f500b4_5 {e with outcome := f} = ((review check_5da3b8f500b4_5 e).1, f check_5da3b8f500b4_5.subject) :=
  ⟨recorded_iff check_5da3b8f500b4_5 e, outcome_independent check_5da3b8f500b4_5 e f⟩
example : tests check_5da3b8f500b4_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三条（节选）　本市殡葬管理工作以铸牢中华民族共同体意识为工作主线，坚持绿色生态、公益惠民、实行火葬、改革土葬的原则，节约资源，保护环境，革除丧葬陋俗，提倡文明节俭办丧事。
制度和政策行动的记录与成效分核
-/
def check_8804e5c6d0ff_3 : Rule :=
  ⟨"本市殡葬管理工作以铸牢中华民族共同体意识为工作主线，", ["坚持"], "绿色生态、公益惠民、实行火葬、改革土葬的原则，节约资源，保护环境，革除丧葬陋俗，提倡文明节俭办丧事"⟩
theorem rule_8804e5c6d0ff_3 (e : Evidence) (f : String → Fact) :
    ((review check_8804e5c6d0ff_3 e).1 = .recorded ↔
      check_8804e5c6d0ff_3.verbs ≠ [] ∧ e.scope check_8804e5c6d0ff_3.context = .yes ∧
      e.sameSubject check_8804e5c6d0ff_3.subject = .yes ∧
      ∀ v ∈ check_8804e5c6d0ff_3.verbs, e.measure v check_8804e5c6d0ff_3.subject = .yes) ∧
    review check_8804e5c6d0ff_3 {e with outcome := f} = ((review check_8804e5c6d0ff_3 e).1, f check_8804e5c6d0ff_3.subject) :=
  ⟨recorded_iff check_8804e5c6d0ff_3 e, outcome_independent check_8804e5c6d0ff_3 e f⟩
example : tests check_8804e5c6d0ff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二十条（节选）　水土流失的治理坚持水土资源开发利用和生态环境改善相结合，自然修复与人工治理相结合，工程措施、生物措施与耕作措施相结合，兼顾生态、社会、经济效益。
制度和政策行动的记录与成效分核
-/
def check_15edd20c3e19_20 : Rule :=
  ⟨"水土流失的治理", ["坚持"], "水土资源开发利用和生态环境改善相结合，自然修复与人工治理相结合，工程措施、生物措施与耕作措施相结合，兼顾生态、社会、经济效益"⟩
theorem rule_15edd20c3e19_20 (e : Evidence) (f : String → Fact) :
    ((review check_15edd20c3e19_20 e).1 = .recorded ↔
      check_15edd20c3e19_20.verbs ≠ [] ∧ e.scope check_15edd20c3e19_20.context = .yes ∧
      e.sameSubject check_15edd20c3e19_20.subject = .yes ∧
      ∀ v ∈ check_15edd20c3e19_20.verbs, e.measure v check_15edd20c3e19_20.subject = .yes) ∧
    review check_15edd20c3e19_20 {e with outcome := f} = ((review check_15edd20c3e19_20 e).1, f check_15edd20c3e19_20.subject) :=
  ⟨recorded_iff check_15edd20c3e19_20 e, outcome_independent check_15edd20c3e19_20 e f⟩
example : tests check_15edd20c3e19_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第三条（节选）　湿地保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一。
制度和政策行动的记录与成效分核
-/
def check_73999f8dd6fe_3 : Rule :=
  ⟨"湿地保护工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一"⟩
theorem rule_73999f8dd6fe_3 (e : Evidence) (f : String → Fact) :
    ((review check_73999f8dd6fe_3 e).1 = .recorded ↔
      check_73999f8dd6fe_3.verbs ≠ [] ∧ e.scope check_73999f8dd6fe_3.context = .yes ∧
      e.sameSubject check_73999f8dd6fe_3.subject = .yes ∧
      ∀ v ∈ check_73999f8dd6fe_3.verbs, e.measure v check_73999f8dd6fe_3.subject = .yes) ∧
    review check_73999f8dd6fe_3 {e with outcome := f} = ((review check_73999f8dd6fe_3 e).1, f check_73999f8dd6fe_3.subject) :=
  ⟨recorded_iff check_73999f8dd6fe_3 e, outcome_independent check_73999f8dd6fe_3 e f⟩
example : tests check_73999f8dd6fe_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第三条（节选）　生物制造产业创新发展促进工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，统筹发展和安全，遵循科学规划、生态保护，创新驱动、集群发展，自主培育、开放合作的原则，推动构建科技创新与产业创新深度融合的生物制造现代化产业体系。
制度和政策行动的记录与成效分核
-/
def check_e636eba15350_3 : Rule :=
  ⟨"生物制造产业创新发展促进工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，统筹发展和安全，遵循科学规划、生态保护，创新驱动、集群发展，自主培育、开放合作的原则，推动构建科技创新与产业创新深度融合的生物制造现代化产业体系"⟩
theorem rule_e636eba15350_3 (e : Evidence) (f : String → Fact) :
    ((review check_e636eba15350_3 e).1 = .recorded ↔
      check_e636eba15350_3.verbs ≠ [] ∧ e.scope check_e636eba15350_3.context = .yes ∧
      e.sameSubject check_e636eba15350_3.subject = .yes ∧
      ∀ v ∈ check_e636eba15350_3.verbs, e.measure v check_e636eba15350_3.subject = .yes) ∧
    review check_e636eba15350_3 {e with outcome := f} = ((review check_e636eba15350_3 e).1, f check_e636eba15350_3.subject) :=
  ⟨recorded_iff check_e636eba15350_3 e, outcome_independent check_e636eba15350_3 e f⟩
example : tests check_e636eba15350_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第六条（节选）　鼓励行业协会、产业联盟搭建生物制造产业交流合作平台，组织供需对接、技术路演、投融资对接等活动，促进产业链上下游协同创新。
制度和政策行动的记录与成效分核
-/
def check_e636eba15350_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "行业协会、产业联盟搭建生物制造产业交流合作平台，组织供需对接、技术路演、投融资对接等活动，促进产业链上下游协同创新"⟩
theorem rule_e636eba15350_6 (e : Evidence) (f : String → Fact) :
    ((review check_e636eba15350_6 e).1 = .recorded ↔
      check_e636eba15350_6.verbs ≠ [] ∧ e.scope check_e636eba15350_6.context = .yes ∧
      e.sameSubject check_e636eba15350_6.subject = .yes ∧
      ∀ v ∈ check_e636eba15350_6.verbs, e.measure v check_e636eba15350_6.subject = .yes) ∧
    review check_e636eba15350_6 {e with outcome := f} = ((review check_e636eba15350_6 e).1, f check_e636eba15350_6.subject) :=
  ⟨recorded_iff check_e636eba15350_6 e, outcome_independent check_e636eba15350_6 e f⟩
example : tests check_e636eba15350_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第三条（节选）　电动自行车消防安全管理工作坚持预防为主、防消结合、属地管理、源头管控、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_fd4f3347fa18_3 : Rule :=
  ⟨"电动自行车消防安全管理工作", ["坚持"], "预防为主、防消结合、属地管理、源头管控、公众参与的原则"⟩
theorem rule_fd4f3347fa18_3 (e : Evidence) (f : String → Fact) :
    ((review check_fd4f3347fa18_3 e).1 = .recorded ↔
      check_fd4f3347fa18_3.verbs ≠ [] ∧ e.scope check_fd4f3347fa18_3.context = .yes ∧
      e.sameSubject check_fd4f3347fa18_3.subject = .yes ∧
      ∀ v ∈ check_fd4f3347fa18_3.verbs, e.measure v check_fd4f3347fa18_3.subject = .yes) ∧
    review check_fd4f3347fa18_3 {e with outcome := f} = ((review check_fd4f3347fa18_3 e).1, f check_fd4f3347fa18_3.subject) :=
  ⟨recorded_iff check_fd4f3347fa18_3 e, outcome_independent check_fd4f3347fa18_3 e f⟩
example : tests check_fd4f3347fa18_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第十八条（节选）　公安、道路交通管理部门，要按照各自的职责范围，加强道路交通、车辆和行人的管理，预防交通事故的发生。
制度和政策行动的记录与成效分核
-/
def check_6763d18b9d4d_18 : Rule :=
  ⟨"公安、道路交通管理部门，要按照各自的职责范围，", ["加强"], "道路交通、车辆和行人的管理，预防交通事故的发生"⟩
theorem rule_6763d18b9d4d_18 (e : Evidence) (f : String → Fact) :
    ((review check_6763d18b9d4d_18 e).1 = .recorded ↔
      check_6763d18b9d4d_18.verbs ≠ [] ∧ e.scope check_6763d18b9d4d_18.context = .yes ∧
      e.sameSubject check_6763d18b9d4d_18.subject = .yes ∧
      ∀ v ∈ check_6763d18b9d4d_18.verbs, e.measure v check_6763d18b9d4d_18.subject = .yes) ∧
    review check_6763d18b9d4d_18 {e with outcome := f} = ((review check_6763d18b9d4d_18 e).1, f check_6763d18b9d4d_18.subject) :=
  ⟨recorded_iff check_6763d18b9d4d_18 e, outcome_independent check_6763d18b9d4d_18 e f⟩
example : tests check_6763d18b9d4d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第六条（节选）　市、旗县区设立社会治安综合治理中心，加强规范化、实体化建设，承担矛盾纠纷调处、网格化服务管理、社会稳定形势研判、指导协调调度、信息化应用等职能。
制度和政策行动的记录与成效分核
-/
def check_926fa9078f70_6 : Rule :=
  ⟨"市、旗县区", ["设立"], "社会治安综合治理中心，加强规范化、实体化建设，承担矛盾纠纷调处、网格化服务管理、社会稳定形势研判、指导协调调度、信息化应用等职能"⟩
theorem rule_926fa9078f70_6 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_6 e).1 = .recorded ↔
      check_926fa9078f70_6.verbs ≠ [] ∧ e.scope check_926fa9078f70_6.context = .yes ∧
      e.sameSubject check_926fa9078f70_6.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_6.verbs, e.measure v check_926fa9078f70_6.subject = .yes) ∧
    review check_926fa9078f70_6 {e with outcome := f} = ((review check_926fa9078f70_6 e).1, f check_926fa9078f70_6.subject) :=
  ⟨recorded_iff check_926fa9078f70_6 e, outcome_independent check_926fa9078f70_6 e f⟩
example : tests check_926fa9078f70_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十三条（节选）　坚持中国共产党的全面领导，坚持和完善中国特色社会主义制度，坚持总体国家安全观，落实意识形态工作责任制，加强意识形态阵地建设和管理，加强爱国主义、集体主义和社会主义教育，培育和弘扬社会主义核心价值观。
制度和政策行动的记录与成效分核
-/
def check_926fa9078f70_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党的全面领导，坚持和完善中国特色社会主义制度，坚持总体国家安全观，落实意识形态工作责任制，加强意识形态阵地建设和管理，加强爱国主义、集体主义和社会主义教育，培育和弘扬社会主义核心价值观"⟩
theorem rule_926fa9078f70_13 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_13 e).1 = .recorded ↔
      check_926fa9078f70_13.verbs ≠ [] ∧ e.scope check_926fa9078f70_13.context = .yes ∧
      e.sameSubject check_926fa9078f70_13.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_13.verbs, e.measure v check_926fa9078f70_13.subject = .yes) ∧
    review check_926fa9078f70_13 {e with outcome := f} = ((review check_926fa9078f70_13 e).1, f check_926fa9078f70_13.subject) :=
  ⟨recorded_iff check_926fa9078f70_13 e, outcome_independent check_926fa9078f70_13 e f⟩
example : tests check_926fa9078f70_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十六条（节选）　加强国家安全人民防线建设，做好国家安全风险研判、防控协同、防范化解工作，推动基层人民防线工作融入网格化服务管理。
制度和政策行动的记录与成效分核
-/
def check_926fa9078f70_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "国家安全人民防线建设，做好国家安全风险研判、防控协同、防范化解工作，推动基层人民防线工作融入网格化服务管理"⟩
theorem rule_926fa9078f70_16 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_16 e).1 = .recorded ↔
      check_926fa9078f70_16.verbs ≠ [] ∧ e.scope check_926fa9078f70_16.context = .yes ∧
      e.sameSubject check_926fa9078f70_16.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_16.verbs, e.measure v check_926fa9078f70_16.subject = .yes) ∧
    review check_926fa9078f70_16 {e with outcome := f} = ((review check_926fa9078f70_16 e).1, f check_926fa9078f70_16.subject) :=
  ⟨recorded_iff check_926fa9078f70_16 e, outcome_independent check_926fa9078f70_16 e f⟩
example : tests check_926fa9078f70_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十条（节选）　坚持多方参与、联合调解的工作原则，加强矛盾易发多发领域行业性、专业性调解委员会建设，优化完善消费纠纷、医患纠纷、家事纠纷、劳动人事纠纷、物业服务纠纷、交通事故损害赔偿纠纷等调解工作机制。
制度和政策行动的记录与成效分核
-/
def check_926fa9078f70_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "多方参与、联合调解的工作原则，加强矛盾易发多发领域行业性、专业性调解委员会建设，优化完善消费纠纷、医患纠纷、家事纠纷、劳动人事纠纷、物业服务纠纷、交通事故损害赔偿纠纷等调解工作机制"⟩
theorem rule_926fa9078f70_40 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_40 e).1 = .recorded ↔
      check_926fa9078f70_40.verbs ≠ [] ∧ e.scope check_926fa9078f70_40.context = .yes ∧
      e.sameSubject check_926fa9078f70_40.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_40.verbs, e.measure v check_926fa9078f70_40.subject = .yes) ∧
    review check_926fa9078f70_40 {e with outcome := f} = ((review check_926fa9078f70_40 e).1, f check_926fa9078f70_40.subject) :=
  ⟨recorded_iff check_926fa9078f70_40 e, outcome_independent check_926fa9078f70_40 e f⟩
example : tests check_926fa9078f70_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十五条（节选）　基层社会治理坚持党建引领，健全党组织领导下的自治、法治、德治相结合的城乡基层社会治理体系，完善基层民主协商制度，建设人人有责、人人尽责、人人享有的社会治理共同体。
制度和政策行动的记录与成效分核
-/
def check_926fa9078f70_45 : Rule :=
  ⟨"基层社会治理", ["坚持"], "党建引领，健全党组织领导下的自治、法治、德治相结合的城乡基层社会治理体系，完善基层民主协商制度，建设人人有责、人人尽责、人人享有的社会治理共同体"⟩
theorem rule_926fa9078f70_45 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_45 e).1 = .recorded ↔
      check_926fa9078f70_45.verbs ≠ [] ∧ e.scope check_926fa9078f70_45.context = .yes ∧
      e.sameSubject check_926fa9078f70_45.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_45.verbs, e.measure v check_926fa9078f70_45.subject = .yes) ∧
    review check_926fa9078f70_45 {e with outcome := f} = ((review check_926fa9078f70_45 e).1, f check_926fa9078f70_45.subject) :=
  ⟨recorded_iff check_926fa9078f70_45 e, outcome_independent check_926fa9078f70_45 e f⟩
example : tests check_926fa9078f70_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十八条（节选）　科学划分基础网格和专属网格，实行扁平化治理，实现多网融合、一网统筹的基层治理体系。
制度和政策行动的记录与成效分核
-/
def check_926fa9078f70_48 : Rule :=
  ⟨"科学划分基础网格和专属网格，", ["实行"], "扁平化治理，实现多网融合、一网统筹的基层治理体系"⟩
theorem rule_926fa9078f70_48 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_48 e).1 = .recorded ↔
      check_926fa9078f70_48.verbs ≠ [] ∧ e.scope check_926fa9078f70_48.context = .yes ∧
      e.sameSubject check_926fa9078f70_48.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_48.verbs, e.measure v check_926fa9078f70_48.subject = .yes) ∧
    review check_926fa9078f70_48 {e with outcome := f} = ((review check_926fa9078f70_48 e).1, f check_926fa9078f70_48.subject) :=
  ⟨recorded_iff check_926fa9078f70_48 e, outcome_independent check_926fa9078f70_48 e f⟩
example : tests check_926fa9078f70_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
