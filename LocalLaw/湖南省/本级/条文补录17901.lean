import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十五条（节选）　利用中西部地区国际性展会留购展品免征进口环节税收政策，推动会展产业与湖南优势产业融合发展，培育国际性专业展会,对参展企业给予通关、检验、运输监管和金融外汇等方面支持。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_25 : Rule :=
  ⟨"利用中西部地区国际性展会留购展品免征进口环节税收政策，", ["推动"], "会展产业与湖南优势产业融合发展，培育国际性专业展会,对参展企业给予通关、检验、运输监管和金融外汇等方面支持"⟩
theorem rule_d2f6b02d9abf_25 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_25 e).1 = .recorded ↔
      check_d2f6b02d9abf_25.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_25.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_25.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_25.verbs, e.measure v check_d2f6b02d9abf_25.subject = .yes) ∧
    review check_d2f6b02d9abf_25 {e with outcome := f} = ((review check_d2f6b02d9abf_25 e).1, f check_d2f6b02d9abf_25.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_25 e, outcome_independent check_d2f6b02d9abf_25 e f⟩
example : tests check_d2f6b02d9abf_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十九条（节选）　提高国际铁路货运联运水平，探索将铁路运输单证作为信用证议付单证。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_29 : Rule :=
  ⟨"提高国际铁路货运联运水平，", ["探索"], "将铁路运输单证作为信用证议付单证"⟩
theorem rule_d2f6b02d9abf_29 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_29 e).1 = .recorded ↔
      check_d2f6b02d9abf_29.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_29.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_29.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_29.verbs, e.measure v check_d2f6b02d9abf_29.subject = .yes) ∧
    review check_d2f6b02d9abf_29 {e with outcome := f} = ((review check_d2f6b02d9abf_29 e).1, f check_d2f6b02d9abf_29.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_29 e, outcome_independent check_d2f6b02d9abf_29 e f⟩
example : tests check_d2f6b02d9abf_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十八条（节选）　利用中国---非洲经贸博览会平台，引导对非经贸企业集聚发展，建设中非经贸深度合作先行区，培育非洲非资源性产品在华集散交易加工中心、中西部地区对非客流和物流中心。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_38 : Rule :=
  ⟨"利用中国---非洲经贸博览会平台，", ["引导"], "对非经贸企业集聚发展，建设中非经贸深度合作先行区，培育非洲非资源性产品在华集散交易加工中心、中西部地区对非客流和物流中心"⟩
theorem rule_d2f6b02d9abf_38 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_38 e).1 = .recorded ↔
      check_d2f6b02d9abf_38.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_38.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_38.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_38.verbs, e.measure v check_d2f6b02d9abf_38.subject = .yes) ∧
    review check_d2f6b02d9abf_38 {e with outcome := f} = ((review check_d2f6b02d9abf_38 e).1, f check_d2f6b02d9abf_38.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_38 e, outcome_independent check_d2f6b02d9abf_38 e f⟩
example : tests check_d2f6b02d9abf_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十条（节选）　打造湘粤非铁海联运通道，拓展长沙至非洲主要航空枢纽的客货运航线网络，发展岳阳至非洲主要港口的江海联运接力航线，支持建设对非国际智慧物流信息平台。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_40 : Rule :=
  ⟨"打造湘粤非铁海联运通道，拓展长沙至非洲主要航空枢纽的客货运航线网络，发展岳阳至非洲主要港口的江海联运接力航线，", ["支持"], "建设对非国际智慧物流信息平台"⟩
theorem rule_d2f6b02d9abf_40 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_40 e).1 = .recorded ↔
      check_d2f6b02d9abf_40.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_40.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_40.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_40.verbs, e.measure v check_d2f6b02d9abf_40.subject = .yes) ∧
    review check_d2f6b02d9abf_40 {e with outcome := f} = ((review check_d2f6b02d9abf_40 e).1, f check_d2f6b02d9abf_40.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_40 e, outcome_independent check_d2f6b02d9abf_40 e f⟩
example : tests check_d2f6b02d9abf_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十二条（节选）　探索开展中非易货贸易，创新易货贸易模式，建立具有信息发布、交易撮合、金融服务等功能的易货贸易服务体系。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "开展中非易货贸易，创新易货贸易模式，建立具有信息发布、交易撮合、金融服务等功能的易货贸易服务体系"⟩
theorem rule_d2f6b02d9abf_42 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_42 e).1 = .recorded ↔
      check_d2f6b02d9abf_42.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_42.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_42.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_42.verbs, e.measure v check_d2f6b02d9abf_42.subject = .yes) ∧
    review check_d2f6b02d9abf_42 {e with outcome := f} = ((review check_d2f6b02d9abf_42 e).1, f check_d2f6b02d9abf_42.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_42 e, outcome_independent check_d2f6b02d9abf_42 e f⟩
example : tests check_d2f6b02d9abf_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十四条（节选）　探索创新对非经贸合作金融平台和产品，支持建设中非跨境人民币中心，推进跨境人民币业务政策在对非跨境贸易、清算结算、投融资等领域落地，提升对非金融服务能力。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "创新对非经贸合作金融平台和产品，支持建设中非跨境人民币中心，推进跨境人民币业务政策在对非跨境贸易、清算结算、投融资等领域落地，提升对非金融服务能力"⟩
theorem rule_d2f6b02d9abf_44 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_44 e).1 = .recorded ↔
      check_d2f6b02d9abf_44.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_44.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_44.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_44.verbs, e.measure v check_d2f6b02d9abf_44.subject = .yes) ∧
    review check_d2f6b02d9abf_44 {e with outcome := f} = ((review check_d2f6b02d9abf_44 e).1, f check_d2f6b02d9abf_44.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_44 e, outcome_independent check_d2f6b02d9abf_44 e f⟩
example : tests check_d2f6b02d9abf_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十五条（节选）　支持自贸试验区内企业在非洲重点国家和地区进行投资，支持建设中非投资贸易驻地服务中心，为中非经贸合作提供信息搜集、对接撮合、项目落地的经贸服务。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区内企业在非洲重点国家和地区进行投资，支持建设中非投资贸易驻地服务中心，为中非经贸合作提供信息搜集、对接撮合、项目落地的经贸服务"⟩
theorem rule_d2f6b02d9abf_45 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_45 e).1 = .recorded ↔
      check_d2f6b02d9abf_45.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_45.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_45.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_45.verbs, e.measure v check_d2f6b02d9abf_45.subject = .yes) ∧
    review check_d2f6b02d9abf_45 {e with outcome := f} = ((review check_d2f6b02d9abf_45 e).1, f check_d2f6b02d9abf_45.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_45 e, outcome_independent check_d2f6b02d9abf_45 e f⟩
example : tests check_d2f6b02d9abf_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十条（节选）　加强生态环境保护工作，执行环境保护法律法规和标准，鼓励自贸试验区内企业实行国际通行的环境和能源管理体系标准认证。
制度和政策行动的记录与成效分核
-/
def check_d2f6b02d9abf_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "生态环境保护工作，执行环境保护法律法规和标准，鼓励自贸试验区内企业实行国际通行的环境和能源管理体系标准认证"⟩
theorem rule_d2f6b02d9abf_50 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_50 e).1 = .recorded ↔
      check_d2f6b02d9abf_50.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_50.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_50.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_50.verbs, e.measure v check_d2f6b02d9abf_50.subject = .yes) ∧
    review check_d2f6b02d9abf_50 {e with outcome := f} = ((review check_d2f6b02d9abf_50 e).1, f check_d2f6b02d9abf_50.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_50 e, outcome_independent check_d2f6b02d9abf_50 e f⟩
example : tests check_d2f6b02d9abf_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二条（节选）　常务委员会议事，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，根据法定的权限和程序，依照民主集中制的原则，充分发扬民主，集体行使职权。
制度和政策行动的记录与成效分核
-/
def check_6c4c3da238b9_2 : Rule :=
  ⟨"常务委员会议事，", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，根据法定的权限和程序，依照民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_6c4c3da238b9_2 (e : Evidence) (f : String → Fact) :
    ((review check_6c4c3da238b9_2 e).1 = .recorded ↔
      check_6c4c3da238b9_2.verbs ≠ [] ∧ e.scope check_6c4c3da238b9_2.context = .yes ∧
      e.sameSubject check_6c4c3da238b9_2.subject = .yes ∧
      ∀ v ∈ check_6c4c3da238b9_2.verbs, e.measure v check_6c4c3da238b9_2.subject = .yes) ∧
    review check_6c4c3da238b9_2 {e with outcome := f} = ((review check_6c4c3da238b9_2 e).1, f check_6c4c3da238b9_2.subject) :=
  ⟨recorded_iff check_6c4c3da238b9_2 e, outcome_independent check_6c4c3da238b9_2 e f⟩
example : tests check_6c4c3da238b9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二条（节选）　省人民代表大会议事，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，充分发扬民主，严格依法办事，集体行使职权，保障代表的民主权利。
制度和政策行动的记录与成效分核
-/
def check_af71b7de1f3a_2 : Rule :=
  ⟨"省人民代表大会议事，", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，充分发扬民主，严格依法办事，集体行使职权，保障代表的民主权利"⟩
theorem rule_af71b7de1f3a_2 (e : Evidence) (f : String → Fact) :
    ((review check_af71b7de1f3a_2 e).1 = .recorded ↔
      check_af71b7de1f3a_2.verbs ≠ [] ∧ e.scope check_af71b7de1f3a_2.context = .yes ∧
      e.sameSubject check_af71b7de1f3a_2.subject = .yes ∧
      ∀ v ∈ check_af71b7de1f3a_2.verbs, e.measure v check_af71b7de1f3a_2.subject = .yes) ∧
    review check_af71b7de1f3a_2 {e with outcome := f} = ((review check_af71b7de1f3a_2 e).1, f check_af71b7de1f3a_2.subject) :=
  ⟨recorded_iff check_af71b7de1f3a_2 e, outcome_independent check_af71b7de1f3a_2 e f⟩
example : tests check_af71b7de1f3a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第三条（节选）　体育后备人才培养坚持政府主导、部门协同、社会参与、体教融合的原则。
制度和政策行动的记录与成效分核
-/
def check_0014102361e9_3 : Rule :=
  ⟨"体育后备人才培养", ["坚持"], "政府主导、部门协同、社会参与、体教融合的原则"⟩
theorem rule_0014102361e9_3 (e : Evidence) (f : String → Fact) :
    ((review check_0014102361e9_3 e).1 = .recorded ↔
      check_0014102361e9_3.verbs ≠ [] ∧ e.scope check_0014102361e9_3.context = .yes ∧
      e.sameSubject check_0014102361e9_3.subject = .yes ∧
      ∀ v ∈ check_0014102361e9_3.verbs, e.measure v check_0014102361e9_3.subject = .yes) ∧
    review check_0014102361e9_3 {e with outcome := f} = ((review check_0014102361e9_3 e).1, f check_0014102361e9_3.subject) :=
  ⟨recorded_iff check_0014102361e9_3 e, outcome_independent check_0014102361e9_3 e f⟩
example : tests check_0014102361e9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三条（节选）　全民健身工作坚持政府主导、部门协同、社会支持、全民参与的原则。
制度和政策行动的记录与成效分核
-/
def check_b53a8b4113ec_3 : Rule :=
  ⟨"全民健身工作", ["坚持"], "政府主导、部门协同、社会支持、全民参与的原则"⟩
theorem rule_b53a8b4113ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_b53a8b4113ec_3 e).1 = .recorded ↔
      check_b53a8b4113ec_3.verbs ≠ [] ∧ e.scope check_b53a8b4113ec_3.context = .yes ∧
      e.sameSubject check_b53a8b4113ec_3.subject = .yes ∧
      ∀ v ∈ check_b53a8b4113ec_3.verbs, e.measure v check_b53a8b4113ec_3.subject = .yes) ∧
    review check_b53a8b4113ec_3 {e with outcome := f} = ((review check_b53a8b4113ec_3 e).1, f check_b53a8b4113ec_3.subject) :=
  ⟨recorded_iff check_b53a8b4113ec_3 e, outcome_independent check_b53a8b4113ec_3 e f⟩
example : tests check_b53a8b4113ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十八条（节选）　鼓励居民家庭自配必要的消防器材。
制度和政策行动的记录与成效分核
-/
def check_043552042f00_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "居民家庭自配必要的消防器材"⟩
theorem rule_043552042f00_18 (e : Evidence) (f : String → Fact) :
    ((review check_043552042f00_18 e).1 = .recorded ↔
      check_043552042f00_18.verbs ≠ [] ∧ e.scope check_043552042f00_18.context = .yes ∧
      e.sameSubject check_043552042f00_18.subject = .yes ∧
      ∀ v ∈ check_043552042f00_18.verbs, e.measure v check_043552042f00_18.subject = .yes) ∧
    review check_043552042f00_18 {e with outcome := f} = ((review check_043552042f00_18 e).1, f check_043552042f00_18.subject) :=
  ⟨recorded_iff check_043552042f00_18 e, outcome_independent check_043552042f00_18 e f⟩
example : tests check_043552042f00_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第十七条（节选）　引导开发区内的创新主体加大研发经费投入，建立健全知识产权创造、运用、保护和服务体系，加强知识产权的转化运用，促进科技成果转化。
制度和政策行动的记录与成效分核
-/
def check_119c4f63454a_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "开发区内的创新主体加大研发经费投入，建立健全知识产权创造、运用、保护和服务体系，加强知识产权的转化运用，促进科技成果转化"⟩
theorem rule_119c4f63454a_17 (e : Evidence) (f : String → Fact) :
    ((review check_119c4f63454a_17 e).1 = .recorded ↔
      check_119c4f63454a_17.verbs ≠ [] ∧ e.scope check_119c4f63454a_17.context = .yes ∧
      e.sameSubject check_119c4f63454a_17.subject = .yes ∧
      ∀ v ∈ check_119c4f63454a_17.verbs, e.measure v check_119c4f63454a_17.subject = .yes) ∧
    review check_119c4f63454a_17 {e with outcome := f} = ((review check_119c4f63454a_17 e).1, f check_119c4f63454a_17.subject) :=
  ⟨recorded_iff check_119c4f63454a_17 e, outcome_independent check_119c4f63454a_17 e f⟩
example : tests check_119c4f63454a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第四条（节选）　服务价格依据服务项目的性质和重要程度，分别实行市场调节价、政府指导价或者政府定价。
制度和政策行动的记录与成效分核
-/
def check_5b96e9738f0e_4 : Rule :=
  ⟨"服务价格依据服务项目的性质和重要程度，分别", ["实行"], "市场调节价、政府指导价或者政府定价"⟩
theorem rule_5b96e9738f0e_4 (e : Evidence) (f : String → Fact) :
    ((review check_5b96e9738f0e_4 e).1 = .recorded ↔
      check_5b96e9738f0e_4.verbs ≠ [] ∧ e.scope check_5b96e9738f0e_4.context = .yes ∧
      e.sameSubject check_5b96e9738f0e_4.subject = .yes ∧
      ∀ v ∈ check_5b96e9738f0e_4.verbs, e.measure v check_5b96e9738f0e_4.subject = .yes) ∧
    review check_5b96e9738f0e_4 {e with outcome := f} = ((review check_5b96e9738f0e_4 e).1, f check_5b96e9738f0e_4.subject) :=
  ⟨recorded_iff check_5b96e9738f0e_4 e, outcome_independent check_5b96e9738f0e_4 e f⟩
example : tests check_5b96e9738f0e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第十六条（节选）　森林防火期内，县级以上人民政府森林防火指挥机构，森林防火区的乡镇人民政府、街道办事处和国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理单位实行二十四小时值班制度，严密监测火情动态，做好预防和扑救的各项准备工作。
制度和政策行动的记录与成效分核
-/
def check_fed5621a1f4d_16 : Rule :=
  ⟨"森林防火期内，县级以上人民政府森林防火指挥机构，森林防火区的乡镇人民政府、街道办事处和国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理单位", ["实行"], "二十四小时值班制度，严密监测火情动态，做好预防和扑救的各项准备工作"⟩
theorem rule_fed5621a1f4d_16 (e : Evidence) (f : String → Fact) :
    ((review check_fed5621a1f4d_16 e).1 = .recorded ↔
      check_fed5621a1f4d_16.verbs ≠ [] ∧ e.scope check_fed5621a1f4d_16.context = .yes ∧
      e.sameSubject check_fed5621a1f4d_16.subject = .yes ∧
      ∀ v ∈ check_fed5621a1f4d_16.verbs, e.measure v check_fed5621a1f4d_16.subject = .yes) ∧
    review check_fed5621a1f4d_16 {e with outcome := f} = ((review check_fed5621a1f4d_16 e).1, f check_fed5621a1f4d_16.subject) :=
  ⟨recorded_iff check_fed5621a1f4d_16 e, outcome_independent check_fed5621a1f4d_16 e f⟩
example : tests check_fed5621a1f4d_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第三条（节选）　植物保护遵循预防为主、综合治理的方针，坚持农业生物灾害治理与保护农业生态环境、保障农产品质量安全并重的原则。
制度和政策行动的记录与成效分核
-/
def check_3b05063f65c1_3 : Rule :=
  ⟨"植物保护", ["遵循"], "预防为主、综合治理的方针，坚持农业生物灾害治理与保护农业生态环境、保障农产品质量安全并重的原则"⟩
theorem rule_3b05063f65c1_3 (e : Evidence) (f : String → Fact) :
    ((review check_3b05063f65c1_3 e).1 = .recorded ↔
      check_3b05063f65c1_3.verbs ≠ [] ∧ e.scope check_3b05063f65c1_3.context = .yes ∧
      e.sameSubject check_3b05063f65c1_3.subject = .yes ∧
      ∀ v ∈ check_3b05063f65c1_3.verbs, e.measure v check_3b05063f65c1_3.subject = .yes) ∧
    review check_3b05063f65c1_3 {e with outcome := f} = ((review check_3b05063f65c1_3 e).1, f check_3b05063f65c1_3.subject) :=
  ⟨recorded_iff check_3b05063f65c1_3 e, outcome_independent check_3b05063f65c1_3 e f⟩
example : tests check_3b05063f65c1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第五条（节选）　洞庭湖保护实行河湖长制。
制度和政策行动的记录与成效分核
-/
def check_d5d34d1941fb_5 : Rule :=
  ⟨"洞庭湖保护", ["实行"], "河湖长制"⟩
theorem rule_d5d34d1941fb_5 (e : Evidence) (f : String → Fact) :
    ((review check_d5d34d1941fb_5 e).1 = .recorded ↔
      check_d5d34d1941fb_5.verbs ≠ [] ∧ e.scope check_d5d34d1941fb_5.context = .yes ∧
      e.sameSubject check_d5d34d1941fb_5.subject = .yes ∧
      ∀ v ∈ check_d5d34d1941fb_5.verbs, e.measure v check_d5d34d1941fb_5.subject = .yes) ∧
    review check_d5d34d1941fb_5 {e with outcome := f} = ((review check_d5d34d1941fb_5 e).1, f check_d5d34d1941fb_5.subject) :=
  ⟨recorded_iff check_d5d34d1941fb_5 e, outcome_independent check_d5d34d1941fb_5 e f⟩
example : tests check_d5d34d1941fb_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十条（节选）　科协组织学会与企业合作研究开发新产品、新技术、新工艺、新材料，推进企业科学技术进步。
制度和政策行动的记录与成效分核
-/
def check_fd3023166bb4_10 : Rule :=
  ⟨"科协组织学会与企业合作研究开发新产品、新技术、新工艺、新材料，", ["推进"], "企业科学技术进步"⟩
theorem rule_fd3023166bb4_10 (e : Evidence) (f : String → Fact) :
    ((review check_fd3023166bb4_10 e).1 = .recorded ↔
      check_fd3023166bb4_10.verbs ≠ [] ∧ e.scope check_fd3023166bb4_10.context = .yes ∧
      e.sameSubject check_fd3023166bb4_10.subject = .yes ∧
      ∀ v ∈ check_fd3023166bb4_10.verbs, e.measure v check_fd3023166bb4_10.subject = .yes) ∧
    review check_fd3023166bb4_10 {e with outcome := f} = ((review check_fd3023166bb4_10 e).1, f check_fd3023166bb4_10.subject) :=
  ⟨recorded_iff check_fd3023166bb4_10 e, outcome_independent check_fd3023166bb4_10 e f⟩
example : tests check_fd3023166bb4_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二条（节选）　坚持科技创新在现代化建设全局中的核心地位，实施科教兴省战略、人才强省战略和创新驱动发展战略，发挥创建长沙全球研发中心城市、长株潭国家自主创新示范区的示范引领作用；
制度和政策行动的记录与成效分核
-/
def check_93489db5f353_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "科技创新在现代化建设全局中的核心地位，实施科教兴省战略、人才强省战略和创新驱动发展战略，发挥创建长沙全球研发中心城市、长株潭国家自主创新示范区的示范引领作用"⟩
theorem rule_93489db5f353_2 (e : Evidence) (f : String → Fact) :
    ((review check_93489db5f353_2 e).1 = .recorded ↔
      check_93489db5f353_2.verbs ≠ [] ∧ e.scope check_93489db5f353_2.context = .yes ∧
      e.sameSubject check_93489db5f353_2.subject = .yes ∧
      ∀ v ∈ check_93489db5f353_2.verbs, e.measure v check_93489db5f353_2.subject = .yes) ∧
    review check_93489db5f353_2 {e with outcome := f} = ((review check_93489db5f353_2 e).1, f check_93489db5f353_2.subject) :=
  ⟨recorded_iff check_93489db5f353_2 e, outcome_independent check_93489db5f353_2 e f⟩
example : tests check_93489db5f353_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第七条（节选）　红色资源保护和利用联席会议设立专家咨询委员会，对红色资源保护和利用等事项提供咨询、论证、评审等意见。
制度和政策行动的记录与成效分核
-/
def check_01b09441d620_7 : Rule :=
  ⟨"红色资源保护和利用联席会议", ["设立"], "专家咨询委员会，对红色资源保护和利用等事项提供咨询、论证、评审等意见"⟩
theorem rule_01b09441d620_7 (e : Evidence) (f : String → Fact) :
    ((review check_01b09441d620_7 e).1 = .recorded ↔
      check_01b09441d620_7.verbs ≠ [] ∧ e.scope check_01b09441d620_7.context = .yes ∧
      e.sameSubject check_01b09441d620_7.subject = .yes ∧
      ∀ v ∈ check_01b09441d620_7.verbs, e.measure v check_01b09441d620_7.subject = .yes) ∧
    review check_01b09441d620_7 {e with outcome := f} = ((review check_01b09441d620_7 e).1, f check_01b09441d620_7.subject) :=
  ⟨recorded_iff check_01b09441d620_7 e, outcome_independent check_01b09441d620_7 e f⟩
example : tests check_01b09441d620_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
