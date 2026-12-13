import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五条（节选）　建立自贸试验区各片区联动合作机制，相互借鉴，优势互补，互相促进，共同发展。
制度和政策行动的记录与成效分核
-/
def check_15853e7aa7af_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "自贸试验区各片区联动合作机制，相互借鉴，优势互补，互相促进，共同发展"⟩
theorem rule_15853e7aa7af_5 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_5 e).1 = .recorded ↔
      check_15853e7aa7af_5.verbs ≠ [] ∧ e.scope check_15853e7aa7af_5.context = .yes ∧
      e.sameSubject check_15853e7aa7af_5.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_5.verbs, e.measure v check_15853e7aa7af_5.subject = .yes) ∧
    review check_15853e7aa7af_5 {e with outcome := f} = ((review check_15853e7aa7af_5 e).1, f check_15853e7aa7af_5.subject) :=
  ⟨recorded_iff check_15853e7aa7af_5 e, outcome_independent check_15853e7aa7af_5 e f⟩
example : tests check_15853e7aa7af_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十八条（节选）　建立自贸试验区对外投资综合服务平台，为境外投资风险咨询、投融资方案设计、项目风险保障、银行贷款配套等提供服务。
制度和政策行动的记录与成效分核
-/
def check_15853e7aa7af_58 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "自贸试验区对外投资综合服务平台，为境外投资风险咨询、投融资方案设计、项目风险保障、银行贷款配套等提供服务"⟩
theorem rule_15853e7aa7af_58 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_58 e).1 = .recorded ↔
      check_15853e7aa7af_58.verbs ≠ [] ∧ e.scope check_15853e7aa7af_58.context = .yes ∧
      e.sameSubject check_15853e7aa7af_58.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_58.verbs, e.measure v check_15853e7aa7af_58.subject = .yes) ∧
    review check_15853e7aa7af_58 {e with outcome := f} = ((review check_15853e7aa7af_58 e).1, f check_15853e7aa7af_58.subject) :=
  ⟨recorded_iff check_15853e7aa7af_58 e, outcome_independent check_15853e7aa7af_58 e f⟩
example : tests check_15853e7aa7af_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十四条（节选）　坚持运用法治思维、法治方式，在自贸试验区开展行政体制、管理机制、投资、贸易、金融等各领域的改革创新，为自贸试验区各项建设提供优质、高效的法律服务和法律保障。
制度和政策行动的记录与成效分核
-/
def check_15853e7aa7af_74 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "运用法治思维、法治方式，在自贸试验区开展行政体制、管理机制、投资、贸易、金融等各领域的改革创新，为自贸试验区各项建设提供优质、高效的法律服务和法律保障"⟩
theorem rule_15853e7aa7af_74 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_74 e).1 = .recorded ↔
      check_15853e7aa7af_74.verbs ≠ [] ∧ e.scope check_15853e7aa7af_74.context = .yes ∧
      e.sameSubject check_15853e7aa7af_74.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_74.verbs, e.measure v check_15853e7aa7af_74.subject = .yes) ∧
    review check_15853e7aa7af_74 {e with outcome := f} = ((review check_15853e7aa7af_74 e).1, f check_15853e7aa7af_74.subject) :=
  ⟨recorded_iff check_15853e7aa7af_74 e, outcome_independent check_15853e7aa7af_74 e f⟩
example : tests check_15853e7aa7af_74 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三条（节选）　坚持“精明增长、精致城区、岭南特色、田园风格、中国气派”的规划理念，高水平编制南沙发展规划和国土空间规划，建设高质量城市发展标杆。
制度和政策行动的记录与成效分核
-/
def check_c761efce7b55_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "“精明增长、精致城区、岭南特色、田园风格、中国气派”的规划理念，高水平编制南沙发展规划和国土空间规划，建设高质量城市发展标杆"⟩
theorem rule_c761efce7b55_3 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_3 e).1 = .recorded ↔
      check_c761efce7b55_3.verbs ≠ [] ∧ e.scope check_c761efce7b55_3.context = .yes ∧
      e.sameSubject check_c761efce7b55_3.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_3.verbs, e.measure v check_c761efce7b55_3.subject = .yes) ∧
    review check_c761efce7b55_3 {e with outcome := f} = ((review check_c761efce7b55_3 e).1, f check_c761efce7b55_3.subject) :=
  ⟨recorded_iff check_c761efce7b55_3 e, outcome_independent check_c761efce7b55_3 e f⟩
example : tests check_c761efce7b55_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第十四条（节选）　省人民政府科技、财政等有关部门支持南沙实施财政科研资金跨境使用便利化措施，按照国家有关规定将财政科研资金直接拨付至香港、澳门地区牵头或者参与科研项目的科研单位。
制度和政策行动的记录与成效分核
-/
def check_c761efce7b55_14 : Rule :=
  ⟨"省人民政府科技、财政等有关部门", ["支持"], "南沙实施财政科研资金跨境使用便利化措施，按照国家有关规定将财政科研资金直接拨付至香港、澳门地区牵头或者参与科研项目的科研单位"⟩
theorem rule_c761efce7b55_14 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_14 e).1 = .recorded ↔
      check_c761efce7b55_14.verbs ≠ [] ∧ e.scope check_c761efce7b55_14.context = .yes ∧
      e.sameSubject check_c761efce7b55_14.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_14.verbs, e.measure v check_c761efce7b55_14.subject = .yes) ∧
    review check_c761efce7b55_14 {e with outcome := f} = ((review check_c761efce7b55_14 e).1, f check_c761efce7b55_14.subject) :=
  ⟨recorded_iff check_c761efce7b55_14 e, outcome_independent check_c761efce7b55_14 e f⟩
example : tests check_c761efce7b55_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十一条（节选）　探索采取法定机构或者聘任制等方式，引进港澳专业人士、国际化人才参与南沙建设和管理。
制度和政策行动的记录与成效分核
-/
def check_c761efce7b55_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "采取法定机构或者聘任制等方式，引进港澳专业人士、国际化人才参与南沙建设和管理"⟩
theorem rule_c761efce7b55_31 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_31 e).1 = .recorded ↔
      check_c761efce7b55_31.verbs ≠ [] ∧ e.scope check_c761efce7b55_31.context = .yes ∧
      e.sameSubject check_c761efce7b55_31.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_31.verbs, e.measure v check_c761efce7b55_31.subject = .yes) ∧
    review check_c761efce7b55_31 {e with outcome := f} = ((review check_c761efce7b55_31 e).1, f check_c761efce7b55_31.subject) :=
  ⟨recorded_iff check_c761efce7b55_31 e, outcome_independent check_c761efce7b55_31 e f⟩
example : tests check_c761efce7b55_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第三条（节选）　流域水资源实行流域管理与行政区域管理相结合的管理体制。
制度和政策行动的记录与成效分核
-/
def check_7ddfa9096da2_3 : Rule :=
  ⟨"流域水资源", ["实行"], "流域管理与行政区域管理相结合的管理体制"⟩
theorem rule_7ddfa9096da2_3 (e : Evidence) (f : String → Fact) :
    ((review check_7ddfa9096da2_3 e).1 = .recorded ↔
      check_7ddfa9096da2_3.verbs ≠ [] ∧ e.scope check_7ddfa9096da2_3.context = .yes ∧
      e.sameSubject check_7ddfa9096da2_3.subject = .yes ∧
      ∀ v ∈ check_7ddfa9096da2_3.verbs, e.measure v check_7ddfa9096da2_3.subject = .yes) ∧
    review check_7ddfa9096da2_3 {e with outcome := f} = ((review check_7ddfa9096da2_3 e).1, f check_7ddfa9096da2_3.subject) :=
  ⟨recorded_iff check_7ddfa9096da2_3 e, outcome_independent check_7ddfa9096da2_3 e f⟩
example : tests check_7ddfa9096da2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十七条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_b244498400a5_17 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_b244498400a5_17 (e : Evidence) (f : String → Fact) :
    ((review check_b244498400a5_17 e).1 = .recorded ↔
      check_b244498400a5_17.verbs ≠ [] ∧ e.scope check_b244498400a5_17.context = .yes ∧
      e.sameSubject check_b244498400a5_17.subject = .yes ∧
      ∀ v ∈ check_b244498400a5_17.verbs, e.measure v check_b244498400a5_17.subject = .yes) ∧
    review check_b244498400a5_17 {e with outcome := f} = ((review check_b244498400a5_17 e).1, f check_b244498400a5_17.subject) :=
  ⟨recorded_iff check_b244498400a5_17 e, outcome_independent check_b244498400a5_17 e f⟩
example : tests check_b244498400a5_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第六条（节选）　保税区管理委员会（以下简称管委会）是保税区所在地市人民政府的派出机构，代表市人民政府对保税区的行政、经济事务实行统一管理。
制度和政策行动的记录与成效分核
-/
def check_10d60a1ac5a5_6 : Rule :=
  ⟨"保税区管理委员会（以下简称管委会）是保税区所在地市人民政府的派出机构，代表市人民政府对保税区的行政、经济事务", ["实行"], "统一管理"⟩
theorem rule_10d60a1ac5a5_6 (e : Evidence) (f : String → Fact) :
    ((review check_10d60a1ac5a5_6 e).1 = .recorded ↔
      check_10d60a1ac5a5_6.verbs ≠ [] ∧ e.scope check_10d60a1ac5a5_6.context = .yes ∧
      e.sameSubject check_10d60a1ac5a5_6.subject = .yes ∧
      ∀ v ∈ check_10d60a1ac5a5_6.verbs, e.measure v check_10d60a1ac5a5_6.subject = .yes) ∧
    review check_10d60a1ac5a5_6 {e with outcome := f} = ((review check_10d60a1ac5a5_6 e).1, f check_10d60a1ac5a5_6.subject) :=
  ⟨recorded_iff check_10d60a1ac5a5_6 e, outcome_independent check_10d60a1ac5a5_6 e f⟩
example : tests check_10d60a1ac5a5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第三条（节选）　养老服务发展坚持以人为本、共建共享，建立健全以居家为基础、以社区为依托、机构充分发展、医养相结合的多层次养老服务体系。
制度和政策行动的记录与成效分核
-/
def check_5097f06455cc_3 : Rule :=
  ⟨"养老服务发展", ["坚持"], "以人为本、共建共享，建立健全以居家为基础、以社区为依托、机构充分发展、医养相结合的多层次养老服务体系"⟩
theorem rule_5097f06455cc_3 (e : Evidence) (f : String → Fact) :
    ((review check_5097f06455cc_3 e).1 = .recorded ↔
      check_5097f06455cc_3.verbs ≠ [] ∧ e.scope check_5097f06455cc_3.context = .yes ∧
      e.sameSubject check_5097f06455cc_3.subject = .yes ∧
      ∀ v ∈ check_5097f06455cc_3.verbs, e.measure v check_5097f06455cc_3.subject = .yes) ∧
    review check_5097f06455cc_3 {e with outcome := f} = ((review check_5097f06455cc_3 e).1, f check_5097f06455cc_3.subject) :=
  ⟨recorded_iff check_5097f06455cc_3 e, outcome_independent check_5097f06455cc_3 e f⟩
example : tests check_5097f06455cc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第六十二条（节选）　鼓励境外投资者在本省行政区域内依法设立公益性养老机构，其设立的公益性养老机构与境内投资者设立的公益性养老机构享受同等优惠政策。
制度和政策行动的记录与成效分核
-/
def check_5097f06455cc_62 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "境外投资者在本省行政区域内依法设立公益性养老机构，其设立的公益性养老机构与境内投资者设立的公益性养老机构享受同等优惠政策"⟩
theorem rule_5097f06455cc_62 (e : Evidence) (f : String → Fact) :
    ((review check_5097f06455cc_62 e).1 = .recorded ↔
      check_5097f06455cc_62.verbs ≠ [] ∧ e.scope check_5097f06455cc_62.context = .yes ∧
      e.sameSubject check_5097f06455cc_62.subject = .yes ∧
      ∀ v ∈ check_5097f06455cc_62.verbs, e.measure v check_5097f06455cc_62.subject = .yes) ∧
    review check_5097f06455cc_62 {e with outcome := f} = ((review check_5097f06455cc_62 e).1, f check_5097f06455cc_62.subject) :=
  ⟨recorded_iff check_5097f06455cc_62 e, outcome_independent check_5097f06455cc_62 e f⟩
example : tests check_5097f06455cc_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十六条（节选）　农村公路养护坚持政府主导、社会参与、管养分离的原则，实行专业养护与群众养护、日常养护与集中养护相结合的方式，推进农村公路养护市场化。
制度和政策行动的记录与成效分核
-/
def check_03304b9e1c24_26 : Rule :=
  ⟨"农村公路养护", ["坚持"], "政府主导、社会参与、管养分离的原则，实行专业养护与群众养护、日常养护与集中养护相结合的方式，推进农村公路养护市场化"⟩
theorem rule_03304b9e1c24_26 (e : Evidence) (f : String → Fact) :
    ((review check_03304b9e1c24_26 e).1 = .recorded ↔
      check_03304b9e1c24_26.verbs ≠ [] ∧ e.scope check_03304b9e1c24_26.context = .yes ∧
      e.sameSubject check_03304b9e1c24_26.subject = .yes ∧
      ∀ v ∈ check_03304b9e1c24_26.verbs, e.measure v check_03304b9e1c24_26.subject = .yes) ∧
    review check_03304b9e1c24_26 {e with outcome := f} = ((review check_03304b9e1c24_26 e).1, f check_03304b9e1c24_26.subject) :=
  ⟨recorded_iff check_03304b9e1c24_26 e, outcome_independent check_03304b9e1c24_26 e f⟩
example : tests check_03304b9e1c24_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第二十一条（节选）　本省实行生猪定点屠宰制度，推行牛、羊定点屠宰或者集中屠宰制度，活禽经营限制区内实行活禽集中屠宰制度。
制度和政策行动的记录与成效分核
-/
def check_6697d04bee62_21 : Rule :=
  ⟨"本省", ["实行"], "生猪定点屠宰制度，推行牛、羊定点屠宰或者集中屠宰制度，活禽经营限制区内实行活禽集中屠宰制度"⟩
theorem rule_6697d04bee62_21 (e : Evidence) (f : String → Fact) :
    ((review check_6697d04bee62_21 e).1 = .recorded ↔
      check_6697d04bee62_21.verbs ≠ [] ∧ e.scope check_6697d04bee62_21.context = .yes ∧
      e.sameSubject check_6697d04bee62_21.subject = .yes ∧
      ∀ v ∈ check_6697d04bee62_21.verbs, e.measure v check_6697d04bee62_21.subject = .yes) ∧
    review check_6697d04bee62_21 {e with outcome := f} = ((review check_6697d04bee62_21 e).1, f check_6697d04bee62_21.subject) :=
  ⟨recorded_iff check_6697d04bee62_21 e, outcome_independent check_6697d04bee62_21 e f⟩
example : tests check_6697d04bee62_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_80a74871a5b7_2 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题"⟩
theorem rule_80a74871a5b7_2 (e : Evidence) (f : String → Fact) :
    ((review check_80a74871a5b7_2 e).1 = .recorded ↔
      check_80a74871a5b7_2.verbs ≠ [] ∧ e.scope check_80a74871a5b7_2.context = .yes ∧
      e.sameSubject check_80a74871a5b7_2.subject = .yes ∧
      ∀ v ∈ check_80a74871a5b7_2.verbs, e.measure v check_80a74871a5b7_2.subject = .yes) ∧
    review check_80a74871a5b7_2 {e with outcome := f} = ((review check_80a74871a5b7_2 e).1, f check_80a74871a5b7_2.subject) :=
  ⟨recorded_iff check_80a74871a5b7_2 e, outcome_independent check_80a74871a5b7_2 e f⟩
example : tests check_80a74871a5b7_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十二条（节选）　公司注册资本实行认缴登记制。
制度和政策行动的记录与成效分核
-/
def check_9722add26f57_22 : Rule :=
  ⟨"公司注册资本", ["实行"], "认缴登记制"⟩
theorem rule_9722add26f57_22 (e : Evidence) (f : String → Fact) :
    ((review check_9722add26f57_22 e).1 = .recorded ↔
      check_9722add26f57_22.verbs ≠ [] ∧ e.scope check_9722add26f57_22.context = .yes ∧
      e.sameSubject check_9722add26f57_22.subject = .yes ∧
      ∀ v ∈ check_9722add26f57_22.verbs, e.measure v check_9722add26f57_22.subject = .yes) ∧
    review check_9722add26f57_22 {e with outcome := f} = ((review check_9722add26f57_22 e).1, f check_9722add26f57_22.subject) :=
  ⟨recorded_iff check_9722add26f57_22 e, outcome_independent check_9722add26f57_22 e f⟩
example : tests check_9722add26f57_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三十七条（节选）　危险废物的收集、贮存、转移、利用、处置实行集中就近原则。
制度和政策行动的记录与成效分核
-/
def check_1a1749b365d1_37 : Rule :=
  ⟨"危险废物的收集、贮存、转移、利用、处置", ["实行"], "集中就近原则"⟩
theorem rule_1a1749b365d1_37 (e : Evidence) (f : String → Fact) :
    ((review check_1a1749b365d1_37 e).1 = .recorded ↔
      check_1a1749b365d1_37.verbs ≠ [] ∧ e.scope check_1a1749b365d1_37.context = .yes ∧
      e.sameSubject check_1a1749b365d1_37.subject = .yes ∧
      ∀ v ∈ check_1a1749b365d1_37.verbs, e.measure v check_1a1749b365d1_37.subject = .yes) ∧
    review check_1a1749b365d1_37 {e with outcome := f} = ((review check_1a1749b365d1_37 e).1, f check_1a1749b365d1_37.subject) :=
  ⟨recorded_iff check_1a1749b365d1_37 e, outcome_independent check_1a1749b365d1_37 e f⟩
example : tests check_1a1749b365d1_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十三条（节选）　房地产评估实行房地综合计价的原则，以基准地价、标定地价和各类房屋的重置价格为基础，参照当地的市场价格进行评估。
制度和政策行动的记录与成效分核
-/
def check_975a2db0da3d_13 : Rule :=
  ⟨"房地产评估", ["实行"], "房地综合计价的原则，以基准地价、标定地价和各类房屋的重置价格为基础，参照当地的市场价格进行评估"⟩
theorem rule_975a2db0da3d_13 (e : Evidence) (f : String → Fact) :
    ((review check_975a2db0da3d_13 e).1 = .recorded ↔
      check_975a2db0da3d_13.verbs ≠ [] ∧ e.scope check_975a2db0da3d_13.context = .yes ∧
      e.sameSubject check_975a2db0da3d_13.subject = .yes ∧
      ∀ v ∈ check_975a2db0da3d_13.verbs, e.measure v check_975a2db0da3d_13.subject = .yes) ∧
    review check_975a2db0da3d_13 {e with outcome := f} = ((review check_975a2db0da3d_13 e).1, f check_975a2db0da3d_13.subject) :=
  ⟨recorded_iff check_975a2db0da3d_13 e, outcome_independent check_975a2db0da3d_13 e f⟩
example : tests check_975a2db0da3d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第四条（节选）　文化设施建设坚持鼓励发展，统一规划，分级分类管理的原则。
制度和政策行动的记录与成效分核
-/
def check_296539ecca20_4 : Rule :=
  ⟨"文化设施建设", ["坚持"], "鼓励发展，统一规划，分级分类管理的原则"⟩
theorem rule_296539ecca20_4 (e : Evidence) (f : String → Fact) :
    ((review check_296539ecca20_4 e).1 = .recorded ↔
      check_296539ecca20_4.verbs ≠ [] ∧ e.scope check_296539ecca20_4.context = .yes ∧
      e.sameSubject check_296539ecca20_4.subject = .yes ∧
      ∀ v ∈ check_296539ecca20_4.verbs, e.measure v check_296539ecca20_4.subject = .yes) ∧
    review check_296539ecca20_4 {e with outcome := f} = ((review check_296539ecca20_4 e).1, f check_296539ecca20_4.subject) :=
  ⟨recorded_iff check_296539ecca20_4 e, outcome_independent check_296539ecca20_4 e f⟩
example : tests check_296539ecca20_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五十六条（节选）　在保护优先的前提下，鼓励合理利用古树名木资源开展科学研究、宣传教育和文化旅游等活动。
制度和政策行动的记录与成效分核
-/
def check_3dc273cf44ae_56 : Rule :=
  ⟨"在保护优先的前提下，", ["鼓励"], "合理利用古树名木资源开展科学研究、宣传教育和文化旅游等活动"⟩
theorem rule_3dc273cf44ae_56 (e : Evidence) (f : String → Fact) :
    ((review check_3dc273cf44ae_56 e).1 = .recorded ↔
      check_3dc273cf44ae_56.verbs ≠ [] ∧ e.scope check_3dc273cf44ae_56.context = .yes ∧
      e.sameSubject check_3dc273cf44ae_56.subject = .yes ∧
      ∀ v ∈ check_3dc273cf44ae_56.verbs, e.measure v check_3dc273cf44ae_56.subject = .yes) ∧
    review check_3dc273cf44ae_56 {e with outcome := f} = ((review check_3dc273cf44ae_56 e).1, f check_3dc273cf44ae_56.subject) :=
  ⟨recorded_iff check_3dc273cf44ae_56 e, outcome_independent check_3dc273cf44ae_56 e f⟩
example : tests check_3dc273cf44ae_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十二条（节选）　医疗卫生机构实行孕产妇妊娠风险筛查与评估、高危专案管理、危急重症救治和死亡个案报告制度。
制度和政策行动的记录与成效分核
-/
def check_fadcd7aa31ed_12 : Rule :=
  ⟨"医疗卫生机构", ["实行"], "孕产妇妊娠风险筛查与评估、高危专案管理、危急重症救治和死亡个案报告制度"⟩
theorem rule_fadcd7aa31ed_12 (e : Evidence) (f : String → Fact) :
    ((review check_fadcd7aa31ed_12 e).1 = .recorded ↔
      check_fadcd7aa31ed_12.verbs ≠ [] ∧ e.scope check_fadcd7aa31ed_12.context = .yes ∧
      e.sameSubject check_fadcd7aa31ed_12.subject = .yes ∧
      ∀ v ∈ check_fadcd7aa31ed_12.verbs, e.measure v check_fadcd7aa31ed_12.subject = .yes) ∧
    review check_fadcd7aa31ed_12 {e with outcome := f} = ((review check_fadcd7aa31ed_12 e).1, f check_fadcd7aa31ed_12.subject) :=
  ⟨recorded_iff check_fadcd7aa31ed_12 e, outcome_independent check_fadcd7aa31ed_12 e f⟩
example : tests check_fadcd7aa31ed_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十六条（节选）　重要地理信息数据实行统一审核与公布制度。
制度和政策行动的记录与成效分核
-/
def check_ba3a17fc959b_36 : Rule :=
  ⟨"重要地理信息数据", ["实行"], "统一审核与公布制度"⟩
theorem rule_ba3a17fc959b_36 (e : Evidence) (f : String → Fact) :
    ((review check_ba3a17fc959b_36 e).1 = .recorded ↔
      check_ba3a17fc959b_36.verbs ≠ [] ∧ e.scope check_ba3a17fc959b_36.context = .yes ∧
      e.sameSubject check_ba3a17fc959b_36.subject = .yes ∧
      ∀ v ∈ check_ba3a17fc959b_36.verbs, e.measure v check_ba3a17fc959b_36.subject = .yes) ∧
    review check_ba3a17fc959b_36 {e with outcome := f} = ((review check_ba3a17fc959b_36 e).1, f check_ba3a17fc959b_36.subject) :=
  ⟨recorded_iff check_ba3a17fc959b_36 e, outcome_independent check_ba3a17fc959b_36 e f⟩
example : tests check_ba3a17fc959b_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十九条（节选）　湿地修复实行自然恢复为主，与人工修复相结合的方式，恢复湿地生态功能，维护湿地生态系统健康稳定。
制度和政策行动的记录与成效分核
-/
def check_282842e0aa2d_29 : Rule :=
  ⟨"湿地修复", ["实行"], "自然恢复为主，与人工修复相结合的方式，恢复湿地生态功能，维护湿地生态系统健康稳定"⟩
theorem rule_282842e0aa2d_29 (e : Evidence) (f : String → Fact) :
    ((review check_282842e0aa2d_29 e).1 = .recorded ↔
      check_282842e0aa2d_29.verbs ≠ [] ∧ e.scope check_282842e0aa2d_29.context = .yes ∧
      e.sameSubject check_282842e0aa2d_29.subject = .yes ∧
      ∀ v ∈ check_282842e0aa2d_29.verbs, e.measure v check_282842e0aa2d_29.subject = .yes) ∧
    review check_282842e0aa2d_29 {e with outcome := f} = ((review check_282842e0aa2d_29 e).1, f check_282842e0aa2d_29.subject) :=
  ⟨recorded_iff check_282842e0aa2d_29 e, outcome_independent check_282842e0aa2d_29 e f⟩
example : tests check_282842e0aa2d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第三条（节选）　爱国卫生工作实行以人民健康为中心，政府主导、部门协作、全民参与、社会监督、科学治理的原则。
制度和政策行动的记录与成效分核
-/
def check_27e71cb82a11_3 : Rule :=
  ⟨"爱国卫生工作", ["实行"], "以人民健康为中心，政府主导、部门协作、全民参与、社会监督、科学治理的原则"⟩
theorem rule_27e71cb82a11_3 (e : Evidence) (f : String → Fact) :
    ((review check_27e71cb82a11_3 e).1 = .recorded ↔
      check_27e71cb82a11_3.verbs ≠ [] ∧ e.scope check_27e71cb82a11_3.context = .yes ∧
      e.sameSubject check_27e71cb82a11_3.subject = .yes ∧
      ∀ v ∈ check_27e71cb82a11_3.verbs, e.measure v check_27e71cb82a11_3.subject = .yes) ∧
    review check_27e71cb82a11_3 {e with outcome := f} = ((review check_27e71cb82a11_3 e).1, f check_27e71cb82a11_3.subject) :=
  ⟨recorded_iff check_27e71cb82a11_3 e, outcome_independent check_27e71cb82a11_3 e f⟩
example : tests check_27e71cb82a11_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第四十八条（节选）　鼓励病媒生物预防控制服务机构为单位和个人提供符合质量安全要求、收费合理的病媒生物预防控制服务。
制度和政策行动的记录与成效分核
-/
def check_27e71cb82a11_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "病媒生物预防控制服务机构为单位和个人提供符合质量安全要求、收费合理的病媒生物预防控制服务"⟩
theorem rule_27e71cb82a11_48 (e : Evidence) (f : String → Fact) :
    ((review check_27e71cb82a11_48 e).1 = .recorded ↔
      check_27e71cb82a11_48.verbs ≠ [] ∧ e.scope check_27e71cb82a11_48.context = .yes ∧
      e.sameSubject check_27e71cb82a11_48.subject = .yes ∧
      ∀ v ∈ check_27e71cb82a11_48.verbs, e.measure v check_27e71cb82a11_48.subject = .yes) ∧
    review check_27e71cb82a11_48 {e with outcome := f} = ((review check_27e71cb82a11_48 e).1, f check_27e71cb82a11_48.subject) :=
  ⟨recorded_iff check_27e71cb82a11_48 e, outcome_independent check_27e71cb82a11_48 e f⟩
example : tests check_27e71cb82a11_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十八条（节选）　培育和弘扬企业家精神，引导企业家树立正确义利观，增强爱国情怀、主人翁意识，勇于创新、诚信守法、承担社会责任，拓宽国际视野，敢闯敢干，不断激发创新活力和创造潜能。
制度和政策行动的记录与成效分核
-/
def check_ddb64f830ec8_28 : Rule :=
  ⟨"培育和弘扬企业家精神，", ["引导"], "企业家树立正确义利观，增强爱国情怀、主人翁意识，勇于创新、诚信守法、承担社会责任，拓宽国际视野，敢闯敢干，不断激发创新活力和创造潜能"⟩
theorem rule_ddb64f830ec8_28 (e : Evidence) (f : String → Fact) :
    ((review check_ddb64f830ec8_28 e).1 = .recorded ↔
      check_ddb64f830ec8_28.verbs ≠ [] ∧ e.scope check_ddb64f830ec8_28.context = .yes ∧
      e.sameSubject check_ddb64f830ec8_28.subject = .yes ∧
      ∀ v ∈ check_ddb64f830ec8_28.verbs, e.measure v check_ddb64f830ec8_28.subject = .yes) ∧
    review check_ddb64f830ec8_28 {e with outcome := f} = ((review check_ddb64f830ec8_28 e).1, f check_ddb64f830ec8_28.subject) :=
  ⟨recorded_iff check_ddb64f830ec8_28 e, outcome_independent check_ddb64f830ec8_28 e f⟩
example : tests check_ddb64f830ec8_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第十五条（节选）　省人民政府人力资源社会保障部门依托社会保障卡，建立人力资源社会保障电子文件库，记录持卡人就业失业、职业技能培训及评价、专业技术人员职称及职业资格、电子劳动合同等信息，并为持卡人提供查询服务。
制度和政策行动的记录与成效分核
-/
def check_c0f52610da60_15 : Rule :=
  ⟨"省人民政府人力资源社会保障部门依托社会保障卡，", ["建立"], "人力资源社会保障电子文件库，记录持卡人就业失业、职业技能培训及评价、专业技术人员职称及职业资格、电子劳动合同等信息，并为持卡人提供查询服务"⟩
theorem rule_c0f52610da60_15 (e : Evidence) (f : String → Fact) :
    ((review check_c0f52610da60_15 e).1 = .recorded ↔
      check_c0f52610da60_15.verbs ≠ [] ∧ e.scope check_c0f52610da60_15.context = .yes ∧
      e.sameSubject check_c0f52610da60_15.subject = .yes ∧
      ∀ v ∈ check_c0f52610da60_15.verbs, e.measure v check_c0f52610da60_15.subject = .yes) ∧
    review check_c0f52610da60_15 {e with outcome := f} = ((review check_c0f52610da60_15 e).1, f check_c0f52610da60_15.subject) :=
  ⟨recorded_iff check_c0f52610da60_15 e, outcome_independent check_c0f52610da60_15 e f⟩
example : tests check_c0f52610da60_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第五条（节选）　社会养老保险实行社会统筹和个人账户相结合方式，养老保险费用由国家、单位和个人三方合理负担。
制度和政策行动的记录与成效分核
-/
def check_dbc68c29efae_5 : Rule :=
  ⟨"社会养老保险", ["实行"], "社会统筹和个人账户相结合方式，养老保险费用由国家、单位和个人三方合理负担"⟩
theorem rule_dbc68c29efae_5 (e : Evidence) (f : String → Fact) :
    ((review check_dbc68c29efae_5 e).1 = .recorded ↔
      check_dbc68c29efae_5.verbs ≠ [] ∧ e.scope check_dbc68c29efae_5.context = .yes ∧
      e.sameSubject check_dbc68c29efae_5.subject = .yes ∧
      ∀ v ∈ check_dbc68c29efae_5.verbs, e.measure v check_dbc68c29efae_5.subject = .yes) ∧
    review check_dbc68c29efae_5 {e with outcome := f} = ((review check_dbc68c29efae_5 e).1, f check_dbc68c29efae_5.subject) :=
  ⟨recorded_iff check_dbc68c29efae_5 e, outcome_independent check_dbc68c29efae_5 e f⟩
example : tests check_dbc68c29efae_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十五条（节选）　养老保险基金实行全省统一核算。
制度和政策行动的记录与成效分核
-/
def check_dbc68c29efae_25 : Rule :=
  ⟨"养老保险基金", ["实行"], "全省统一核算"⟩
theorem rule_dbc68c29efae_25 (e : Evidence) (f : String → Fact) :
    ((review check_dbc68c29efae_25 e).1 = .recorded ↔
      check_dbc68c29efae_25.verbs ≠ [] ∧ e.scope check_dbc68c29efae_25.context = .yes ∧
      e.sameSubject check_dbc68c29efae_25.subject = .yes ∧
      ∀ v ∈ check_dbc68c29efae_25.verbs, e.measure v check_dbc68c29efae_25.subject = .yes) ∧
    review check_dbc68c29efae_25 {e with outcome := f} = ((review check_dbc68c29efae_25 e).1, f check_dbc68c29efae_25.subject) :=
  ⟨recorded_iff check_dbc68c29efae_25 e, outcome_independent check_dbc68c29efae_25 e f⟩
example : tests check_dbc68c29efae_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十二条（节选）　省城乡低保标准和城乡低保补差水平最低标准公布一个月内，各地级以上市人民政府制定并公布本行政区域城乡低保标准和城乡低保补差水平最低标准。
制度和政策行动的记录与成效分核
-/
def check_8df9b92c80c1_12 : Rule :=
  ⟨"省城乡低保标准和城乡低保补差水平最低标准公布一个月内，各地级以上市人民政府", ["制定"], "并公布本行政区域城乡低保标准和城乡低保补差水平最低标准"⟩
theorem rule_8df9b92c80c1_12 (e : Evidence) (f : String → Fact) :
    ((review check_8df9b92c80c1_12 e).1 = .recorded ↔
      check_8df9b92c80c1_12.verbs ≠ [] ∧ e.scope check_8df9b92c80c1_12.context = .yes ∧
      e.sameSubject check_8df9b92c80c1_12.subject = .yes ∧
      ∀ v ∈ check_8df9b92c80c1_12.verbs, e.measure v check_8df9b92c80c1_12.subject = .yes) ∧
    review check_8df9b92c80c1_12 {e with outcome := f} = ((review check_8df9b92c80c1_12 e).1, f check_8df9b92c80c1_12.subject) :=
  ⟨recorded_iff check_8df9b92c80c1_12 e, outcome_independent check_8df9b92c80c1_12 e f⟩
example : tests check_8df9b92c80c1_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第三十四条（节选）　省和地级以上市人民政府支持建设概念验证中心、中试基地和检验检测认证机构，为科技成果的技术概念验证、检验检测认证、商业化开发、投产前试验或者试生产等提供服务。
制度和政策行动的记录与成效分核
-/
def check_85cd4dd0c58e_34 : Rule :=
  ⟨"省和地级以上市人民政府", ["支持"], "建设概念验证中心、中试基地和检验检测认证机构，为科技成果的技术概念验证、检验检测认证、商业化开发、投产前试验或者试生产等提供服务"⟩
theorem rule_85cd4dd0c58e_34 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_34 e).1 = .recorded ↔
      check_85cd4dd0c58e_34.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_34.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_34.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_34.verbs, e.measure v check_85cd4dd0c58e_34.subject = .yes) ∧
    review check_85cd4dd0c58e_34 {e with outcome := f} = ((review check_85cd4dd0c58e_34 e).1, f check_85cd4dd0c58e_34.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_34 e, outcome_independent check_85cd4dd0c58e_34 e f⟩
example : tests check_85cd4dd0c58e_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三条（节选）　见义勇为人员的奖励和保障，实行政府主导与社会参与相结合，精神鼓励、物质奖励和社会保障相结合，坚持公正、公开、及时的原则。
制度和政策行动的记录与成效分核
-/
def check_7bee37c14c0c_3 : Rule :=
  ⟨"见义勇为人员的奖励和保障，", ["实行"], "政府主导与社会参与相结合，精神鼓励、物质奖励和社会保障相结合，坚持公正、公开、及时的原则"⟩
theorem rule_7bee37c14c0c_3 (e : Evidence) (f : String → Fact) :
    ((review check_7bee37c14c0c_3 e).1 = .recorded ↔
      check_7bee37c14c0c_3.verbs ≠ [] ∧ e.scope check_7bee37c14c0c_3.context = .yes ∧
      e.sameSubject check_7bee37c14c0c_3.subject = .yes ∧
      ∀ v ∈ check_7bee37c14c0c_3.verbs, e.measure v check_7bee37c14c0c_3.subject = .yes) ∧
    review check_7bee37c14c0c_3 {e with outcome := f} = ((review check_7bee37c14c0c_3 e).1, f check_7bee37c14c0c_3.subject) :=
  ⟨recorded_iff check_7bee37c14c0c_3 e, outcome_independent check_7bee37c14c0c_3 e f⟩
example : tests check_7bee37c14c0c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第五十五条（节选）　东莞市和中山市人民代表大会及其常务委员会开展预算审批监督，比照适用本条例有关设区的市行使预算审批监督权的规定。
制度和政策行动的记录与成效分核
-/
def check_591612901918_55 : Rule :=
  ⟨"东莞市和中山市人民代表大会及其常务委员会", ["开展"], "预算审批监督，比照适用本条例有关设区的市行使预算审批监督权的规定"⟩
theorem rule_591612901918_55 (e : Evidence) (f : String → Fact) :
    ((review check_591612901918_55 e).1 = .recorded ↔
      check_591612901918_55.verbs ≠ [] ∧ e.scope check_591612901918_55.context = .yes ∧
      e.sameSubject check_591612901918_55.subject = .yes ∧
      ∀ v ∈ check_591612901918_55.verbs, e.measure v check_591612901918_55.subject = .yes) ∧
    review check_591612901918_55 {e with outcome := f} = ((review check_591612901918_55 e).1, f check_591612901918_55.subject) :=
  ⟨recorded_iff check_591612901918_55 e, outcome_independent check_591612901918_55 e f⟩
example : tests check_591612901918_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三条（节选）　学生实习坚持学校组织、政府扶持、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_ba9d2c273243_3 : Rule :=
  ⟨"学生实习", ["坚持"], "学校组织、政府扶持、社会参与的原则"⟩
theorem rule_ba9d2c273243_3 (e : Evidence) (f : String → Fact) :
    ((review check_ba9d2c273243_3 e).1 = .recorded ↔
      check_ba9d2c273243_3.verbs ≠ [] ∧ e.scope check_ba9d2c273243_3.context = .yes ∧
      e.sameSubject check_ba9d2c273243_3.subject = .yes ∧
      ∀ v ∈ check_ba9d2c273243_3.verbs, e.measure v check_ba9d2c273243_3.subject = .yes) ∧
    review check_ba9d2c273243_3 {e with outcome := f} = ((review check_ba9d2c273243_3 e).1, f check_ba9d2c273243_3.subject) :=
  ⟨recorded_iff check_ba9d2c273243_3 e, outcome_independent check_ba9d2c273243_3 e f⟩
example : tests check_ba9d2c273243_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二条（节选）　开发区是在湛江市人民政府（以下简称市政府）领导下实行国家优惠政策的经济技术区域。
制度和政策行动的记录与成效分核
-/
def check_9c7d64412b9d_2 : Rule :=
  ⟨"开发区是在湛江市人民政府（以下简称市政府）领导下", ["实行"], "国家优惠政策的经济技术区域"⟩
theorem rule_9c7d64412b9d_2 (e : Evidence) (f : String → Fact) :
    ((review check_9c7d64412b9d_2 e).1 = .recorded ↔
      check_9c7d64412b9d_2.verbs ≠ [] ∧ e.scope check_9c7d64412b9d_2.context = .yes ∧
      e.sameSubject check_9c7d64412b9d_2.subject = .yes ∧
      ∀ v ∈ check_9c7d64412b9d_2.verbs, e.measure v check_9c7d64412b9d_2.subject = .yes) ∧
    review check_9c7d64412b9d_2 {e with outcome := f} = ((review check_9c7d64412b9d_2 e).1, f check_9c7d64412b9d_2.subject) :=
  ⟨recorded_iff check_9c7d64412b9d_2 e, outcome_independent check_9c7d64412b9d_2 e f⟩
example : tests check_9c7d64412b9d_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三条（节选）　开发区设立管理委员会（以下简称管委会），代表市政府对开发区实行统一领导和管理，协调开发区内各部门和各单位（含中央、省属单位）有关开发区的工作。
制度和政策行动的记录与成效分核
-/
def check_9c7d64412b9d_3 : Rule :=
  ⟨"开发区", ["设立"], "管理委员会（以下简称管委会），代表市政府对开发区实行统一领导和管理，协调开发区内各部门和各单位（含中央、省属单位）有关开发区的工作"⟩
theorem rule_9c7d64412b9d_3 (e : Evidence) (f : String → Fact) :
    ((review check_9c7d64412b9d_3 e).1 = .recorded ↔
      check_9c7d64412b9d_3.verbs ≠ [] ∧ e.scope check_9c7d64412b9d_3.context = .yes ∧
      e.sameSubject check_9c7d64412b9d_3.subject = .yes ∧
      ∀ v ∈ check_9c7d64412b9d_3.verbs, e.measure v check_9c7d64412b9d_3.subject = .yes) ∧
    review check_9c7d64412b9d_3 {e with outcome := f} = ((review check_9c7d64412b9d_3 e).1, f check_9c7d64412b9d_3.subject) :=
  ⟨recorded_iff check_9c7d64412b9d_3 e, outcome_independent check_9c7d64412b9d_3 e f⟩
example : tests check_9c7d64412b9d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
