import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二条（节选）　地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_9dd5f7b353fc_2 : Rule :=
  ⟨"地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_9dd5f7b353fc_2 (e : Evidence) (f : String → Fact) :
    ((review check_9dd5f7b353fc_2 e).1 = .recorded ↔
      check_9dd5f7b353fc_2.verbs ≠ [] ∧ e.scope check_9dd5f7b353fc_2.context = .yes ∧
      e.sameSubject check_9dd5f7b353fc_2.subject = .yes ∧
      ∀ v ∈ check_9dd5f7b353fc_2.verbs, e.measure v check_9dd5f7b353fc_2.subject = .yes) ∧
    review check_9dd5f7b353fc_2 {e with outcome := f} = ((review check_9dd5f7b353fc_2 e).1, f check_9dd5f7b353fc_2.subject) :=
  ⟨recorded_iff check_9dd5f7b353fc_2 e, outcome_independent check_9dd5f7b353fc_2 e f⟩
example : tests check_9dd5f7b353fc_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十一条（节选）　村农业技术综合服务站和农民技术员在上级农业技术推广机构的指导下，宣传农业技术知识，落实农业技术推广措施，为农业劳动者和农业生产经营组织提供产前、产中、产后技术服务。
地方治理明确措施的记录
-/
def check_ad07597c7608_11 : Rule :=
  ⟨"村农业技术综合服务站和农民技术员在上级农业技术推广机构的指导下，", ["宣传"], "农业技术知识"⟩
theorem rule_ad07597c7608_11 (e : Evidence) (f : String → Fact) :
    ((review check_ad07597c7608_11 e).1 = .recorded ↔
      check_ad07597c7608_11.verbs ≠ [] ∧ e.scope check_ad07597c7608_11.context = .yes ∧
      e.sameSubject check_ad07597c7608_11.subject = .yes ∧
      ∀ v ∈ check_ad07597c7608_11.verbs, e.measure v check_ad07597c7608_11.subject = .yes) ∧
    review check_ad07597c7608_11 {e with outcome := f} = ((review check_ad07597c7608_11 e).1, f check_ad07597c7608_11.subject) :=
  ⟨recorded_iff check_ad07597c7608_11 e, outcome_independent check_ad07597c7608_11 e f⟩
example : tests check_ad07597c7608_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十六条（节选）　发挥市场主体在农业技术推广中的作用，采取政府购买服务等方式，支持引导社会力量参与农业技术推广服务。
地方治理明确措施的记录
-/
def check_ad07597c7608_16 : Rule :=
  ⟨"发挥市场主体在农业技术推广中的作用，", ["采取"], "政府购买服务等方式"⟩
theorem rule_ad07597c7608_16 (e : Evidence) (f : String → Fact) :
    ((review check_ad07597c7608_16 e).1 = .recorded ↔
      check_ad07597c7608_16.verbs ≠ [] ∧ e.scope check_ad07597c7608_16.context = .yes ∧
      e.sameSubject check_ad07597c7608_16.subject = .yes ∧
      ∀ v ∈ check_ad07597c7608_16.verbs, e.measure v check_ad07597c7608_16.subject = .yes) ∧
    review check_ad07597c7608_16 {e with outcome := f} = ((review check_ad07597c7608_16 e).1, f check_ad07597c7608_16.subject) :=
  ⟨recorded_iff check_ad07597c7608_16 e, outcome_independent check_ad07597c7608_16 e f⟩
example : tests check_ad07597c7608_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十五条（节选）　常务委员会运用现代信息技术开展联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。
地方治理明确措施的记录
-/
def check_c8f68368cb0a_45 : Rule :=
  ⟨"常务委员会运用现代信息技术开展联网监督，", ["建立"], "健全信息共享和工作贯通协调机制"⟩
theorem rule_c8f68368cb0a_45 (e : Evidence) (f : String → Fact) :
    ((review check_c8f68368cb0a_45 e).1 = .recorded ↔
      check_c8f68368cb0a_45.verbs ≠ [] ∧ e.scope check_c8f68368cb0a_45.context = .yes ∧
      e.sameSubject check_c8f68368cb0a_45.subject = .yes ∧
      ∀ v ∈ check_c8f68368cb0a_45.verbs, e.measure v check_c8f68368cb0a_45.subject = .yes) ∧
    review check_c8f68368cb0a_45 {e with outcome := f} = ((review check_c8f68368cb0a_45 e).1, f check_c8f68368cb0a_45.subject) :=
  ⟨recorded_iff check_c8f68368cb0a_45 e, outcome_independent check_c8f68368cb0a_45 e f⟩
example : tests check_c8f68368cb0a_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四条（节选）　协助人民政府开展工作，维护工人阶级领导的、以工农联盟为基础的人民民主专政的社会主义国家政权。
地方治理明确措施的记录
-/
def check_77dc3832dd4d_4 : Rule :=
  ⟨"协助人民政府开展工作，", ["维护"], "工人阶级领导的、以工农联盟为基础的人民民主专政的社会主义国家政权"⟩
theorem rule_77dc3832dd4d_4 (e : Evidence) (f : String → Fact) :
    ((review check_77dc3832dd4d_4 e).1 = .recorded ↔
      check_77dc3832dd4d_4.verbs ≠ [] ∧ e.scope check_77dc3832dd4d_4.context = .yes ∧
      e.sameSubject check_77dc3832dd4d_4.subject = .yes ∧
      ∀ v ∈ check_77dc3832dd4d_4.verbs, e.measure v check_77dc3832dd4d_4.subject = .yes) ∧
    review check_77dc3832dd4d_4 {e with outcome := f} = ((review check_77dc3832dd4d_4 e).1, f check_77dc3832dd4d_4.subject) :=
  ⟨recorded_iff check_77dc3832dd4d_4 e, outcome_independent check_77dc3832dd4d_4 e f⟩
example : tests check_77dc3832dd4d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十三条（节选）　女职工不足二十五人的设女职工委员，依法保护女职工的合法权益。
地方治理明确措施的记录
-/
def check_77dc3832dd4d_13 : Rule :=
  ⟨"女职工不足二十五人的设女职工委员，依法", ["保护"], "女职工的合法权益"⟩
theorem rule_77dc3832dd4d_13 (e : Evidence) (f : String → Fact) :
    ((review check_77dc3832dd4d_13 e).1 = .recorded ↔
      check_77dc3832dd4d_13.verbs ≠ [] ∧ e.scope check_77dc3832dd4d_13.context = .yes ∧
      e.sameSubject check_77dc3832dd4d_13.subject = .yes ∧
      ∀ v ∈ check_77dc3832dd4d_13.verbs, e.measure v check_77dc3832dd4d_13.subject = .yes) ∧
    review check_77dc3832dd4d_13 {e with outcome := f} = ((review check_77dc3832dd4d_13 e).1, f check_77dc3832dd4d_13.subject) :=
  ⟨recorded_iff check_77dc3832dd4d_13 e, outcome_independent check_77dc3832dd4d_13 e f⟩
example : tests check_77dc3832dd4d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十一条（节选）　机关工会参与机关内部事务民主管理、民主监督，反映职工的意见和要求，维护职工的合法权益。
地方治理明确措施的记录
-/
def check_77dc3832dd4d_41 : Rule :=
  ⟨"机关工会参与机关内部事务民主管理、民主监督，反映职工的意见和要求，", ["维护"], "职工的合法权益"⟩
theorem rule_77dc3832dd4d_41 (e : Evidence) (f : String → Fact) :
    ((review check_77dc3832dd4d_41 e).1 = .recorded ↔
      check_77dc3832dd4d_41.verbs ≠ [] ∧ e.scope check_77dc3832dd4d_41.context = .yes ∧
      e.sameSubject check_77dc3832dd4d_41.subject = .yes ∧
      ∀ v ∈ check_77dc3832dd4d_41.verbs, e.measure v check_77dc3832dd4d_41.subject = .yes) ∧
    review check_77dc3832dd4d_41 {e with outcome := f} = ((review check_77dc3832dd4d_41 e).1, f check_77dc3832dd4d_41.subject) :=
  ⟨recorded_iff check_77dc3832dd4d_41 e, outcome_independent check_77dc3832dd4d_41 e f⟩
example : tests check_77dc3832dd4d_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_ccd1be703674_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_ccd1be703674_3 (e : Evidence) (f : String → Fact) :
    ((review check_ccd1be703674_3 e).1 = .recorded ↔
      check_ccd1be703674_3.verbs ≠ [] ∧ e.scope check_ccd1be703674_3.context = .yes ∧
      e.sameSubject check_ccd1be703674_3.subject = .yes ∧
      ∀ v ∈ check_ccd1be703674_3.verbs, e.measure v check_ccd1be703674_3.subject = .yes) ∧
    review check_ccd1be703674_3 {e with outcome := f} = ((review check_ccd1be703674_3 e).1, f check_ccd1be703674_3.subject) :=
  ⟨recorded_iff check_ccd1be703674_3 e, outcome_independent check_ccd1be703674_3 e f⟩
example : tests check_ccd1be703674_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十四条（节选）　职工价格监督组织、消费者协会、居民（村民）委员会等，在物价部门指导下开展价格社会监督活动。
地方治理明确措施的记录
-/
def check_b18bf3acba7a_34 : Rule :=
  ⟨"职工价格监督组织、消费者协会、居民（村民）委员会等，在物价部门", ["指导"], "下开展价格社会监督活动"⟩
theorem rule_b18bf3acba7a_34 (e : Evidence) (f : String → Fact) :
    ((review check_b18bf3acba7a_34 e).1 = .recorded ↔
      check_b18bf3acba7a_34.verbs ≠ [] ∧ e.scope check_b18bf3acba7a_34.context = .yes ∧
      e.sameSubject check_b18bf3acba7a_34.subject = .yes ∧
      ∀ v ∈ check_b18bf3acba7a_34.verbs, e.measure v check_b18bf3acba7a_34.subject = .yes) ∧
    review check_b18bf3acba7a_34 {e with outcome := f} = ((review check_b18bf3acba7a_34 e).1, f check_b18bf3acba7a_34.subject) :=
  ⟨recorded_iff check_b18bf3acba7a_34 e, outcome_independent check_b18bf3acba7a_34 e f⟩
example : tests check_b18bf3acba7a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第七十三条（节选）　县级以上地方人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，加强本行政区域内优化营商环境工作监督。
地方治理明确措施的记录
-/
def check_09cb5b8524e2_73 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，", ["加强"], "本行政区域内优化营商环境工作监督"⟩
theorem rule_09cb5b8524e2_73 (e : Evidence) (f : String → Fact) :
    ((review check_09cb5b8524e2_73 e).1 = .recorded ↔
      check_09cb5b8524e2_73.verbs ≠ [] ∧ e.scope check_09cb5b8524e2_73.context = .yes ∧
      e.sameSubject check_09cb5b8524e2_73.subject = .yes ∧
      ∀ v ∈ check_09cb5b8524e2_73.verbs, e.measure v check_09cb5b8524e2_73.subject = .yes) ∧
    review check_09cb5b8524e2_73 {e with outcome := f} = ((review check_09cb5b8524e2_73 e).1, f check_09cb5b8524e2_73.subject) :=
  ⟨recorded_iff check_09cb5b8524e2_73 e, outcome_independent check_09cb5b8524e2_73 e f⟩
example : tests check_09cb5b8524e2_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十条（节选）　县级以上地方各级人民政府通过举办综合性运动会、城市社区运动会、农民运动会、少数民族运动会、老年人运动会和残疾人运动会等体育比赛，推动全民健身活动的广泛开展。
地方治理明确措施的记录
-/
def check_b9927828a38e_10 : Rule :=
  ⟨"县级以上地方各级人民政府通过举办综合性运动会、城市社区运动会、农民运动会、少数民族运动会、老年人运动会和残疾人运动会等体育比赛，", ["推动"], "全民健身活动的广泛开展"⟩
theorem rule_b9927828a38e_10 (e : Evidence) (f : String → Fact) :
    ((review check_b9927828a38e_10 e).1 = .recorded ↔
      check_b9927828a38e_10.verbs ≠ [] ∧ e.scope check_b9927828a38e_10.context = .yes ∧
      e.sameSubject check_b9927828a38e_10.subject = .yes ∧
      ∀ v ∈ check_b9927828a38e_10.verbs, e.measure v check_b9927828a38e_10.subject = .yes) ∧
    review check_b9927828a38e_10 {e with outcome := f} = ((review check_b9927828a38e_10 e).1, f check_b9927828a38e_10.subject) :=
  ⟨recorded_iff check_b9927828a38e_10 e, outcome_independent check_b9927828a38e_10 e f⟩
example : tests check_b9927828a38e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十条（节选）　按照国家规定，根据以非营利性医疗机构为主体、营利性医疗机构为补充的原则，对医疗机构实行分类管理。
地方治理明确措施的记录
-/
def check_c250768a7f1e_10 : Rule :=
  ⟨"按照国家规定，根据以非营利性医疗机构为主体、营利性医疗机构为补充的原则，对医疗机构", ["实行"], "分类管理"⟩
theorem rule_c250768a7f1e_10 (e : Evidence) (f : String → Fact) :
    ((review check_c250768a7f1e_10 e).1 = .recorded ↔
      check_c250768a7f1e_10.verbs ≠ [] ∧ e.scope check_c250768a7f1e_10.context = .yes ∧
      e.sameSubject check_c250768a7f1e_10.subject = .yes ∧
      ∀ v ∈ check_c250768a7f1e_10.verbs, e.measure v check_c250768a7f1e_10.subject = .yes) ∧
    review check_c250768a7f1e_10 {e with outcome := f} = ((review check_c250768a7f1e_10 e).1, f check_c250768a7f1e_10.subject) :=
  ⟨recorded_iff check_c250768a7f1e_10 e, outcome_independent check_c250768a7f1e_10 e f⟩
example : tests check_c250768a7f1e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十五条（节选）　县级以上地方人民政府卫生健康主管部门及其委托的卫生健康监督机构，依法开展本行政区域医疗机构行政执法工作。
地方治理明确措施的记录
-/
def check_c250768a7f1e_65 : Rule :=
  ⟨"县级以上地方人民政府卫生健康主管部门及其委托的卫生健康监督机构，依法", ["开展"], "本行政区域医疗机构行政执法工作"⟩
theorem rule_c250768a7f1e_65 (e : Evidence) (f : String → Fact) :
    ((review check_c250768a7f1e_65 e).1 = .recorded ↔
      check_c250768a7f1e_65.verbs ≠ [] ∧ e.scope check_c250768a7f1e_65.context = .yes ∧
      e.sameSubject check_c250768a7f1e_65.subject = .yes ∧
      ∀ v ∈ check_c250768a7f1e_65.verbs, e.measure v check_c250768a7f1e_65.subject = .yes) ∧
    review check_c250768a7f1e_65 {e with outcome := f} = ((review check_c250768a7f1e_65 e).1, f check_c250768a7f1e_65.subject) :=
  ⟨recorded_iff check_c250768a7f1e_65 e, outcome_independent check_c250768a7f1e_65 e f⟩
example : tests check_c250768a7f1e_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第十四条（节选）　县级以上人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对反不正当竞争工作的监督。
地方治理明确措施的记录
-/
def check_4b3d5bda42de_14 : Rule :=
  ⟨"县级以上人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，", ["加强"], "对反不正当竞争工作的监督"⟩
theorem rule_4b3d5bda42de_14 (e : Evidence) (f : String → Fact) :
    ((review check_4b3d5bda42de_14 e).1 = .recorded ↔
      check_4b3d5bda42de_14.verbs ≠ [] ∧ e.scope check_4b3d5bda42de_14.context = .yes ∧
      e.sameSubject check_4b3d5bda42de_14.subject = .yes ∧
      ∀ v ∈ check_4b3d5bda42de_14.verbs, e.measure v check_4b3d5bda42de_14.subject = .yes) ∧
    review check_4b3d5bda42de_14 {e with outcome := f} = ((review check_4b3d5bda42de_14 e).1, f check_4b3d5bda42de_14.subject) :=
  ⟨recorded_iff check_4b3d5bda42de_14 e, outcome_independent check_4b3d5bda42de_14 e f⟩
example : tests check_4b3d5bda42de_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第九条（节选）　支持和规范古籍价值挖掘阐释，挖掘古籍中的中华优秀传统文化、中华传统美德、中华人文精神，促进反映各民族交往交流交融历史研究，铸牢中华民族共同体意识，厚植文化自信，赓续中华文脉。
地方治理明确措施的记录
-/
def check_6e8a1f28d88d_9 : Rule :=
  ⟨"支持和规范古籍价值挖掘阐释，挖掘古籍中的中华优秀传统文化、中华传统美德、中华人文精神，", ["促进"], "反映各民族交往交流交融历史研究"⟩
theorem rule_6e8a1f28d88d_9 (e : Evidence) (f : String → Fact) :
    ((review check_6e8a1f28d88d_9 e).1 = .recorded ↔
      check_6e8a1f28d88d_9.verbs ≠ [] ∧ e.scope check_6e8a1f28d88d_9.context = .yes ∧
      e.sameSubject check_6e8a1f28d88d_9.subject = .yes ∧
      ∀ v ∈ check_6e8a1f28d88d_9.verbs, e.measure v check_6e8a1f28d88d_9.subject = .yes) ∧
    review check_6e8a1f28d88d_9 {e with outcome := f} = ((review check_6e8a1f28d88d_9 e).1, f check_6e8a1f28d88d_9.subject) :=
  ⟨recorded_iff check_6e8a1f28d88d_9 e, outcome_independent check_6e8a1f28d88d_9 e f⟩
example : tests check_6e8a1f28d88d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第十三条（节选）　设立融资担保公司，注册资本不低于人民币一亿元，且为实缴货币资本。
地方治理明确措施的记录
-/
def check_11fdf6b33132_13 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["设立"], "融资担保公司"⟩
theorem rule_11fdf6b33132_13 (e : Evidence) (f : String → Fact) :
    ((review check_11fdf6b33132_13 e).1 = .recorded ↔
      check_11fdf6b33132_13.verbs ≠ [] ∧ e.scope check_11fdf6b33132_13.context = .yes ∧
      e.sameSubject check_11fdf6b33132_13.subject = .yes ∧
      ∀ v ∈ check_11fdf6b33132_13.verbs, e.measure v check_11fdf6b33132_13.subject = .yes) ∧
    review check_11fdf6b33132_13 {e with outcome := f} = ((review check_11fdf6b33132_13 e).1, f check_11fdf6b33132_13.subject) :=
  ⟨recorded_iff check_11fdf6b33132_13 e, outcome_independent check_11fdf6b33132_13 e f⟩
example : tests check_11fdf6b33132_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第三条（节选）　基层法律服务所和基层法律服务工作者通过开展法律服务，宣传宪法和法律法规，维护当事人合法权益，维护法律正确实施，维护社会公平正义，促进社会稳定、经济发展和法治建设。
地方治理明确措施的记录
-/
def check_fa60f12b1b44_3 : Rule :=
  ⟨"基层法律服务所和基层法律服务工作者通过开展法律服务，", ["宣传"], "宪法和法律法规"⟩
theorem rule_fa60f12b1b44_3 (e : Evidence) (f : String → Fact) :
    ((review check_fa60f12b1b44_3 e).1 = .recorded ↔
      check_fa60f12b1b44_3.verbs ≠ [] ∧ e.scope check_fa60f12b1b44_3.context = .yes ∧
      e.sameSubject check_fa60f12b1b44_3.subject = .yes ∧
      ∀ v ∈ check_fa60f12b1b44_3.verbs, e.measure v check_fa60f12b1b44_3.subject = .yes) ∧
    review check_fa60f12b1b44_3 {e with outcome := f} = ((review check_fa60f12b1b44_3 e).1, f check_fa60f12b1b44_3.subject) :=
  ⟨recorded_iff check_fa60f12b1b44_3 e, outcome_independent check_fa60f12b1b44_3 e f⟩
example : tests check_fa60f12b1b44_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第六十条（节选）　加强与陕西省、甘肃省相关领域的科研合作，构建多层次科研合作平台，确定重大科研课题，开展共同研究，加强学术交流，共享科研成果。
地方治理明确措施的记录
-/
def check_a918762fe453_60 : Rule :=
  ⟨"加强与陕西省、甘肃省相关领域的科研合作，构建多层次科研合作平台，确定重大科研课题，", ["开展"], "共同研究"⟩
theorem rule_a918762fe453_60 (e : Evidence) (f : String → Fact) :
    ((review check_a918762fe453_60 e).1 = .recorded ↔
      check_a918762fe453_60.verbs ≠ [] ∧ e.scope check_a918762fe453_60.context = .yes ∧
      e.sameSubject check_a918762fe453_60.subject = .yes ∧
      ∀ v ∈ check_a918762fe453_60.verbs, e.measure v check_a918762fe453_60.subject = .yes) ∧
    review check_a918762fe453_60 {e with outcome := f} = ((review check_a918762fe453_60 e).1, f check_a918762fe453_60.subject) :=
  ⟨recorded_iff check_a918762fe453_60 e, outcome_independent check_a918762fe453_60 e f⟩
example : tests check_a918762fe453_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三条（节选）　安全生产工作依靠科学管理和技术进步，坚持安全第一、预防为主、综合治理的方针，建立政府统一领导、部门依法监管、单位全面负责、群众参与监督、社会广泛支持的安全生产监督管理体制。
方针原则的适用记录
-/
def check_57de30009e03_3 : Rule :=
  ⟨"安全生产工作依靠科学管理和技术进步，", ["坚持"], "安全第一、预防为主、综合治理的方针"⟩
theorem rule_57de30009e03_3 (e : Evidence) (f : String → Fact) :
    ((review check_57de30009e03_3 e).1 = .recorded ↔
      check_57de30009e03_3.verbs ≠ [] ∧ e.scope check_57de30009e03_3.context = .yes ∧
      e.sameSubject check_57de30009e03_3.subject = .yes ∧
      ∀ v ∈ check_57de30009e03_3.verbs, e.measure v check_57de30009e03_3.subject = .yes) ∧
    review check_57de30009e03_3 {e with outcome := f} = ((review check_57de30009e03_3 e).1, f check_57de30009e03_3.subject) :=
  ⟨recorded_iff check_57de30009e03_3 e, outcome_independent check_57de30009e03_3 e f⟩
example : tests check_57de30009e03_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第三条（节选）　家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，弘扬中华民族优秀传统文化、革命文化、社会主义先进文化，促进未成年人健康成长、全面发展。
地方治理明确措施的记录
-/
def check_d190300b76ac_3 : Rule :=
  ⟨"家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，", ["弘扬"], "中华民族优秀传统文化、革命文化、社会主义先进文化"⟩
theorem rule_d190300b76ac_3 (e : Evidence) (f : String → Fact) :
    ((review check_d190300b76ac_3 e).1 = .recorded ↔
      check_d190300b76ac_3.verbs ≠ [] ∧ e.scope check_d190300b76ac_3.context = .yes ∧
      e.sameSubject check_d190300b76ac_3.subject = .yes ∧
      ∀ v ∈ check_d190300b76ac_3.verbs, e.measure v check_d190300b76ac_3.subject = .yes) ∧
    review check_d190300b76ac_3 {e with outcome := f} = ((review check_d190300b76ac_3 e).1, f check_d190300b76ac_3.subject) :=
  ⟨recorded_iff check_d190300b76ac_3 e, outcome_independent check_d190300b76ac_3 e f⟩
example : tests check_d190300b76ac_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十条（节选）　经济和信息化、应急管理等有关部门按照职责分工，依法落实射钉器材生产单位规范化管理，负责本行政区域内射钉器材生产安全的监督管理，指导督促生产经营单位落实主体责任。
地方治理明确措施的记录
-/
def check_2ec83db58aa3_10 : Rule :=
  ⟨"经济和信息化、应急管理等有关部门按照职责分工，依法", ["落实"], "射钉器材生产单位规范化管理"⟩
theorem rule_2ec83db58aa3_10 (e : Evidence) (f : String → Fact) :
    ((review check_2ec83db58aa3_10 e).1 = .recorded ↔
      check_2ec83db58aa3_10.verbs ≠ [] ∧ e.scope check_2ec83db58aa3_10.context = .yes ∧
      e.sameSubject check_2ec83db58aa3_10.subject = .yes ∧
      ∀ v ∈ check_2ec83db58aa3_10.verbs, e.measure v check_2ec83db58aa3_10.subject = .yes) ∧
    review check_2ec83db58aa3_10 {e with outcome := f} = ((review check_2ec83db58aa3_10 e).1, f check_2ec83db58aa3_10.subject) :=
  ⟨recorded_iff check_2ec83db58aa3_10 e, outcome_independent check_2ec83db58aa3_10 e f⟩
example : tests check_2ec83db58aa3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十条（节选）　各级人民政府应加强农村广播电视传输覆盖网的建设，乡（镇）广播电视站实行县（市、区）乡共管，以县（市、区）为主的管理体制，逐步实现广播和电视、有线和无线共同覆盖。
地方治理明确措施的记录
-/
def check_e334d9eded5e_20 : Rule :=
  ⟨"各级人民政府应", ["加强"], "农村广播电视传输覆盖网的建设"⟩
theorem rule_e334d9eded5e_20 (e : Evidence) (f : String → Fact) :
    ((review check_e334d9eded5e_20 e).1 = .recorded ↔
      check_e334d9eded5e_20.verbs ≠ [] ∧ e.scope check_e334d9eded5e_20.context = .yes ∧
      e.sameSubject check_e334d9eded5e_20.subject = .yes ∧
      ∀ v ∈ check_e334d9eded5e_20.verbs, e.measure v check_e334d9eded5e_20.subject = .yes) ∧
    review check_e334d9eded5e_20 {e with outcome := f} = ((review check_e334d9eded5e_20 e).1, f check_e334d9eded5e_20.subject) :=
  ⟨recorded_iff check_e334d9eded5e_20 e, outcome_independent check_e334d9eded5e_20 e f⟩
example : tests check_e334d9eded5e_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十六条（节选）　本省按照成渝地区双城经济圈建设等国家战略要求，与重庆市共同开展川渝地区数据标准化体系建设，共同建立数据基础性标准和规范，促进数据资源跨区域共享和利用。
地方治理明确措施的记录
-/
def check_183c35c39f87_66 : Rule :=
  ⟨"本省按照成渝地区双城经济圈建设等国家战略要求，与重庆市共同", ["开展"], "川渝地区数据标准化体系建设"⟩
theorem rule_183c35c39f87_66 (e : Evidence) (f : String → Fact) :
    ((review check_183c35c39f87_66 e).1 = .recorded ↔
      check_183c35c39f87_66.verbs ≠ [] ∧ e.scope check_183c35c39f87_66.context = .yes ∧
      e.sameSubject check_183c35c39f87_66.subject = .yes ∧
      ∀ v ∈ check_183c35c39f87_66.verbs, e.measure v check_183c35c39f87_66.subject = .yes) ∧
    review check_183c35c39f87_66 {e with outcome := f} = ((review check_183c35c39f87_66 e).1, f check_183c35c39f87_66.subject) :=
  ⟨recorded_iff check_183c35c39f87_66 e, outcome_independent check_183c35c39f87_66 e f⟩
example : tests check_183c35c39f87_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第三条（节选）　民族团结进步事业坚持以习近平新时代中国特色社会主义思想为指导，以习近平总书记关于加强和改进民族工作的重要思想为根本遵循，坚定不移走中国特色解决民族问题的正确道路，推动各民族坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的高度认同，牢固树立中华民族多元一体格局观念，促进各民族共同团结奋斗、共同繁荣发展，全力推动各民族共同走向社会主义现代化。
地方治理明确措施的记录
-/
def check_3442ad3a94db_3 : Rule :=
  ⟨"民族团结进步事业坚持以习近平新时代中国特色社会主义思想为指导，以习近平总书记关于加强和改进民族工作的重要思想为根本遵循，坚定不移走中国特色解决民族问题的正确道路，", ["推动"], "各民族坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的高度认同"⟩
theorem rule_3442ad3a94db_3 (e : Evidence) (f : String → Fact) :
    ((review check_3442ad3a94db_3 e).1 = .recorded ↔
      check_3442ad3a94db_3.verbs ≠ [] ∧ e.scope check_3442ad3a94db_3.context = .yes ∧
      e.sameSubject check_3442ad3a94db_3.subject = .yes ∧
      ∀ v ∈ check_3442ad3a94db_3.verbs, e.measure v check_3442ad3a94db_3.subject = .yes) ∧
    review check_3442ad3a94db_3 {e with outcome := f} = ((review check_3442ad3a94db_3 e).1, f check_3442ad3a94db_3.subject) :=
  ⟨recorded_iff check_3442ad3a94db_3 e, outcome_independent check_3442ad3a94db_3 e f⟩
example : tests check_3442ad3a94db_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十三条（节选）　盆地丘陵区、秦巴山区、乌蒙山区、干热干旱河谷半山区等水资源紧缺的地区，按照谁建设谁受益谁管理的原则，鼓励和扶持农村集体经济组织和农民兴建山坪塘、水池、水窖、泵站等蓄引提工程设施，加大雨水集蓄利用。
地方治理明确措施的记录
-/
def check_f870708159c4_23 : Rule :=
  ⟨"盆地丘陵区、秦巴山区、乌蒙山区、干热干旱河谷半山区等水资源紧缺的地区，按照谁建设谁受益谁管理的原则，鼓励和扶持农村集体经济组织和农民兴建山坪塘、水池、水窖、泵站等蓄引提工程设施，", ["加大"], "雨水集蓄利用"⟩
theorem rule_f870708159c4_23 (e : Evidence) (f : String → Fact) :
    ((review check_f870708159c4_23 e).1 = .recorded ↔
      check_f870708159c4_23.verbs ≠ [] ∧ e.scope check_f870708159c4_23.context = .yes ∧
      e.sameSubject check_f870708159c4_23.subject = .yes ∧
      ∀ v ∈ check_f870708159c4_23.verbs, e.measure v check_f870708159c4_23.subject = .yes) ∧
    review check_f870708159c4_23 {e with outcome := f} = ((review check_f870708159c4_23 e).1, f check_f870708159c4_23.subject) :=
  ⟨recorded_iff check_f870708159c4_23 e, outcome_independent check_f870708159c4_23 e f⟩
example : tests check_f870708159c4_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十八条（节选）　全省水资源工作协调机制统筹协调有关行业主管部门和取用水户，在已建立的台站和监测项目基础上，建立健全水文、气象、取用水计量、河湖水量水质控制断面、地下水、土壤墒情和用水对象等水资源监测体系，建设监测信息共享平台。
地方治理明确措施的记录
-/
def check_f870708159c4_48 : Rule :=
  ⟨"全省水资源工作协调机制统筹协调有关行业主管部门和取用水户，在已建立的台站和监测项目基础上，", ["建立"], "健全水文、气象、取用水计量、河湖水量水质控制断面、地下水、土壤墒情和用水对象等水资源监测体系"⟩
theorem rule_f870708159c4_48 (e : Evidence) (f : String → Fact) :
    ((review check_f870708159c4_48 e).1 = .recorded ↔
      check_f870708159c4_48.verbs ≠ [] ∧ e.scope check_f870708159c4_48.context = .yes ∧
      e.sameSubject check_f870708159c4_48.subject = .yes ∧
      ∀ v ∈ check_f870708159c4_48.verbs, e.measure v check_f870708159c4_48.subject = .yes) ∧
    review check_f870708159c4_48 {e with outcome := f} = ((review check_f870708159c4_48 e).1, f check_f870708159c4_48.subject) :=
  ⟨recorded_iff check_f870708159c4_48 e, outcome_independent check_f870708159c4_48 e f⟩
example : tests check_f870708159c4_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十三条（节选）　各级总河长是本行政区域内河湖长制工作的第一责任人，对本行政区域内的河湖管理和保护负总责，负责贯彻落实上级总河长决策事项，组织领导本行政区域河湖长制工作，统筹解决河湖长制实施和河湖管理保护重大问题。
方针原则的适用记录
-/
def check_f73a5d331b4b_13 : Rule :=
  ⟨"各级总河长是本行政区域内河湖长制工作的第一责任人，对本行政区域内的河湖管理和保护负总责，负责", ["贯彻"], "落实上级总河长决策事项"⟩
theorem rule_f73a5d331b4b_13 (e : Evidence) (f : String → Fact) :
    ((review check_f73a5d331b4b_13 e).1 = .recorded ↔
      check_f73a5d331b4b_13.verbs ≠ [] ∧ e.scope check_f73a5d331b4b_13.context = .yes ∧
      e.sameSubject check_f73a5d331b4b_13.subject = .yes ∧
      ∀ v ∈ check_f73a5d331b4b_13.verbs, e.measure v check_f73a5d331b4b_13.subject = .yes) ∧
    review check_f73a5d331b4b_13 {e with outcome := f} = ((review check_f73a5d331b4b_13 e).1, f check_f73a5d331b4b_13.subject) :=
  ⟨recorded_iff check_f73a5d331b4b_13 e, outcome_independent check_f73a5d331b4b_13 e f⟩
example : tests check_f73a5d331b4b_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第十七条（节选）　发挥湿地、森林步道、水利工程等自然、生态、文化、旅游资源在健康促进中的优势，宣传推介自然、生态、文化、旅游资源对心理健康、身体健康等的促进作用。
地方治理明确措施的记录
-/
def check_8e0aa98900ac_17 : Rule :=
  ⟨"发挥湿地、森林步道、水利工程等自然、生态、文化、旅游资源在健康促进中的优势，", ["宣传"], "推介自然、生态、文化、旅游资源对心理健康、身体健康等的促进作用"⟩
theorem rule_8e0aa98900ac_17 (e : Evidence) (f : String → Fact) :
    ((review check_8e0aa98900ac_17 e).1 = .recorded ↔
      check_8e0aa98900ac_17.verbs ≠ [] ∧ e.scope check_8e0aa98900ac_17.context = .yes ∧
      e.sameSubject check_8e0aa98900ac_17.subject = .yes ∧
      ∀ v ∈ check_8e0aa98900ac_17.verbs, e.measure v check_8e0aa98900ac_17.subject = .yes) ∧
    review check_8e0aa98900ac_17 {e with outcome := f} = ((review check_8e0aa98900ac_17 e).1, f check_8e0aa98900ac_17.subject) :=
  ⟨recorded_iff check_8e0aa98900ac_17 e, outcome_independent check_8e0aa98900ac_17 e f⟩
example : tests check_8e0aa98900ac_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四十七条（节选）　民族自治州和自治县可根据《中华人民共和国民族区域自治法》、《中华人民共和国矿产资源法》和本条例的规定，结合本区域的实际，制定单行条例。
地方治理明确措施的记录
-/
def check_0f49f4e0d995_47 : Rule :=
  ⟨"民族自治州和自治县可根据《中华人民共和国民族区域自治法》、《中华人民共和国矿产资源法》和本条例的规定，结合本区域的实际，", ["制定"], "单行条例"⟩
theorem rule_0f49f4e0d995_47 (e : Evidence) (f : String → Fact) :
    ((review check_0f49f4e0d995_47 e).1 = .recorded ↔
      check_0f49f4e0d995_47.verbs ≠ [] ∧ e.scope check_0f49f4e0d995_47.context = .yes ∧
      e.sameSubject check_0f49f4e0d995_47.subject = .yes ∧
      ∀ v ∈ check_0f49f4e0d995_47.verbs, e.measure v check_0f49f4e0d995_47.subject = .yes) ∧
    review check_0f49f4e0d995_47 {e with outcome := f} = ((review check_0f49f4e0d995_47 e).1, f check_0f49f4e0d995_47.subject) :=
  ⟨recorded_iff check_0f49f4e0d995_47 e, outcome_independent check_0f49f4e0d995_47 e f⟩
example : tests check_0f49f4e0d995_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十七条（节选）　本省加强与其他省、自治区、直辖市的工作协作，推动社会保障卡在社会保障、医保费用结算、交通出行、旅游观光、文化体验等领域实现跨省通用。
地方治理明确措施的记录
-/
def check_8b2d32049fc0_17 : Rule :=
  ⟨"本省加强与其他省、自治区、直辖市的工作协作，", ["推动"], "社会保障卡在社会保障、医保费用结算、交通出行、旅游观光、文化体验等领域实现跨省通用"⟩
theorem rule_8b2d32049fc0_17 (e : Evidence) (f : String → Fact) :
    ((review check_8b2d32049fc0_17 e).1 = .recorded ↔
      check_8b2d32049fc0_17.verbs ≠ [] ∧ e.scope check_8b2d32049fc0_17.context = .yes ∧
      e.sameSubject check_8b2d32049fc0_17.subject = .yes ∧
      ∀ v ∈ check_8b2d32049fc0_17.verbs, e.measure v check_8b2d32049fc0_17.subject = .yes) ∧
    review check_8b2d32049fc0_17 {e with outcome := f} = ((review check_8b2d32049fc0_17 e).1, f check_8b2d32049fc0_17.subject) :=
  ⟨recorded_iff check_8b2d32049fc0_17 e, outcome_independent check_8b2d32049fc0_17 e f⟩
example : tests check_8b2d32049fc0_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第六条（节选）　省红十字会在中国红十字会总会的指导下，发展同国外红十字会和红新月会的友好合作关系，加强与香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，加强与其他省、自治区、直辖市红十字会的协作。
地方治理明确措施的记录
-/
def check_1228c84fcc44_6 : Rule :=
  ⟨"省红十字会在中国红十字会总会的指导下，", ["发展"], "同国外红十字会和红新月会的友好合作关系"⟩
theorem rule_1228c84fcc44_6 (e : Evidence) (f : String → Fact) :
    ((review check_1228c84fcc44_6 e).1 = .recorded ↔
      check_1228c84fcc44_6.verbs ≠ [] ∧ e.scope check_1228c84fcc44_6.context = .yes ∧
      e.sameSubject check_1228c84fcc44_6.subject = .yes ∧
      ∀ v ∈ check_1228c84fcc44_6.verbs, e.measure v check_1228c84fcc44_6.subject = .yes) ∧
    review check_1228c84fcc44_6 {e with outcome := f} = ((review check_1228c84fcc44_6 e).1, f check_1228c84fcc44_6.subject) :=
  ⟨recorded_iff check_1228c84fcc44_6 e, outcome_independent check_1228c84fcc44_6 e f⟩
example : tests check_1228c84fcc44_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第八条（节选）　县级以上地方依法按行政区域建立红十字会，设立独立账户，根据实际工作需要配备专职工作人员。
地方治理明确措施的记录
-/
def check_1228c84fcc44_8 : Rule :=
  ⟨"县级以上地方依法按行政区域建立红十字会，", ["设立"], "独立账户"⟩
theorem rule_1228c84fcc44_8 (e : Evidence) (f : String → Fact) :
    ((review check_1228c84fcc44_8 e).1 = .recorded ↔
      check_1228c84fcc44_8.verbs ≠ [] ∧ e.scope check_1228c84fcc44_8.context = .yes ∧
      e.sameSubject check_1228c84fcc44_8.subject = .yes ∧
      ∀ v ∈ check_1228c84fcc44_8.verbs, e.measure v check_1228c84fcc44_8.subject = .yes) ∧
    review check_1228c84fcc44_8 {e with outcome := f} = ((review check_1228c84fcc44_8 e).1, f check_1228c84fcc44_8.subject) :=
  ⟨recorded_iff check_1228c84fcc44_8 e, outcome_independent check_1228c84fcc44_8 e f⟩
example : tests check_1228c84fcc44_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第八条（节选）　成都东部新区管理委员会（以下简称东部新区管委会）是省人民政府的派出机构，委托成都市管理，统筹东部新区改革发展和体制机制创新，依法有序推进东部新区高质量发展。
地方治理明确措施的记录
-/
def check_422eb1c415b2_8 : Rule :=
  ⟨"成都东部新区管理委员会（以下简称东部新区管委会）是省人民政府的派出机构，委托成都市管理，", ["统筹"], "东部新区改革发展和体制机制创新"⟩
theorem rule_422eb1c415b2_8 (e : Evidence) (f : String → Fact) :
    ((review check_422eb1c415b2_8 e).1 = .recorded ↔
      check_422eb1c415b2_8.verbs ≠ [] ∧ e.scope check_422eb1c415b2_8.context = .yes ∧
      e.sameSubject check_422eb1c415b2_8.subject = .yes ∧
      ∀ v ∈ check_422eb1c415b2_8.verbs, e.measure v check_422eb1c415b2_8.subject = .yes) ∧
    review check_422eb1c415b2_8 {e with outcome := f} = ((review check_422eb1c415b2_8 e).1, f check_422eb1c415b2_8.subject) :=
  ⟨recorded_iff check_422eb1c415b2_8 e, outcome_independent check_422eb1c415b2_8 e f⟩
example : tests check_422eb1c415b2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
