import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第三十五条（节选）　居民委员会、村民委员会和住宅小区业主委员会、物业管理单位，协助做好养犬管理工作，开展依法养犬的宣传教育，调解因养犬引起的民事纠纷。
制度和政策行动的记录与成效分核
-/
def check_5109e43796b2_35 : Rule :=
  ⟨"居民委员会、村民委员会和住宅小区业主委员会、物业管理单位，协助做好养犬管理工作，", ["开展"], "依法养犬的宣传教育，调解因养犬引起的民事纠纷"⟩
theorem rule_5109e43796b2_35 (e : Evidence) (f : String → Fact) :
    ((review check_5109e43796b2_35 e).1 = .recorded ↔
      check_5109e43796b2_35.verbs ≠ [] ∧ e.scope check_5109e43796b2_35.context = .yes ∧
      e.sameSubject check_5109e43796b2_35.subject = .yes ∧
      ∀ v ∈ check_5109e43796b2_35.verbs, e.measure v check_5109e43796b2_35.subject = .yes) ∧
    review check_5109e43796b2_35 {e with outcome := f} = ((review check_5109e43796b2_35 e).1, f check_5109e43796b2_35.subject) :=
  ⟨recorded_iff check_5109e43796b2_35 e, outcome_independent check_5109e43796b2_35 e f⟩
example : tests check_5109e43796b2_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第四条（节选）　城市绿化工作实行政府组织、群众参与、统一规划、因地制宜、市场运作、讲究实效和建设与管理并重的原则。
制度和政策行动的记录与成效分核
-/
def check_de93a6ce8d7a_4 : Rule :=
  ⟨"城市绿化工作", ["实行"], "政府组织、群众参与、统一规划、因地制宜、市场运作、讲究实效和建设与管理并重的原则"⟩
theorem rule_de93a6ce8d7a_4 (e : Evidence) (f : String → Fact) :
    ((review check_de93a6ce8d7a_4 e).1 = .recorded ↔
      check_de93a6ce8d7a_4.verbs ≠ [] ∧ e.scope check_de93a6ce8d7a_4.context = .yes ∧
      e.sameSubject check_de93a6ce8d7a_4.subject = .yes ∧
      ∀ v ∈ check_de93a6ce8d7a_4.verbs, e.measure v check_de93a6ce8d7a_4.subject = .yes) ∧
    review check_de93a6ce8d7a_4 {e with outcome := f} = ((review check_de93a6ce8d7a_4 e).1, f check_de93a6ce8d7a_4.subject) :=
  ⟨recorded_iff check_de93a6ce8d7a_4 e, outcome_independent check_de93a6ce8d7a_4 e f⟩
example : tests check_de93a6ce8d7a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第六条（节选）　建设工程安全生产管理工作坚持安全第一、预防为主、综合治理的方针，推广先进技术，推进科学管理。
制度和政策行动的记录与成效分核
-/
def check_ba9e1a2068c9_6 : Rule :=
  ⟨"建设工程安全生产管理工作", ["坚持"], "安全第一、预防为主、综合治理的方针，推广先进技术，推进科学管理"⟩
theorem rule_ba9e1a2068c9_6 (e : Evidence) (f : String → Fact) :
    ((review check_ba9e1a2068c9_6 e).1 = .recorded ↔
      check_ba9e1a2068c9_6.verbs ≠ [] ∧ e.scope check_ba9e1a2068c9_6.context = .yes ∧
      e.sameSubject check_ba9e1a2068c9_6.subject = .yes ∧
      ∀ v ∈ check_ba9e1a2068c9_6.verbs, e.measure v check_ba9e1a2068c9_6.subject = .yes) ∧
    review check_ba9e1a2068c9_6 {e with outcome := f} = ((review check_ba9e1a2068c9_6 e).1, f check_ba9e1a2068c9_6.subject) :=
  ⟨recorded_iff check_ba9e1a2068c9_6 e, outcome_independent check_ba9e1a2068c9_6 e f⟩
example : tests check_ba9e1a2068c9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第六条（节选）　参与长江三角洲区域、粤港澳大湾区数字化转型创新协同合作，推动构建数字化转型区域协调发展体系。
制度和政策行动的记录与成效分核
-/
def check_0274cc242b2c_6 : Rule :=
  ⟨"参与长江三角洲区域、粤港澳大湾区数字化转型创新协同合作，", ["推动"], "构建数字化转型区域协调发展体系"⟩
theorem rule_0274cc242b2c_6 (e : Evidence) (f : String → Fact) :
    ((review check_0274cc242b2c_6 e).1 = .recorded ↔
      check_0274cc242b2c_6.verbs ≠ [] ∧ e.scope check_0274cc242b2c_6.context = .yes ∧
      e.sameSubject check_0274cc242b2c_6.subject = .yes ∧
      ∀ v ∈ check_0274cc242b2c_6.verbs, e.measure v check_0274cc242b2c_6.subject = .yes) ∧
    review check_0274cc242b2c_6 {e with outcome := f} = ((review check_0274cc242b2c_6 e).1, f check_0274cc242b2c_6.subject) :=
  ⟨recorded_iff check_0274cc242b2c_6 e, outcome_independent check_0274cc242b2c_6 e f⟩
example : tests check_0274cc242b2c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第二十七条（节选）　探索建立数据交易合规体系，引导鼓励交易主体加强数据合规管理，促进数据合规交易，有效预防数据安全风险。
制度和政策行动的记录与成效分核
-/
def check_e2b87a45285a_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立数据交易合规体系，引导鼓励交易主体加强数据合规管理，促进数据合规交易，有效预防数据安全风险"⟩
theorem rule_e2b87a45285a_27 (e : Evidence) (f : String → Fact) :
    ((review check_e2b87a45285a_27 e).1 = .recorded ↔
      check_e2b87a45285a_27.verbs ≠ [] ∧ e.scope check_e2b87a45285a_27.context = .yes ∧
      e.sameSubject check_e2b87a45285a_27.subject = .yes ∧
      ∀ v ∈ check_e2b87a45285a_27.verbs, e.measure v check_e2b87a45285a_27.subject = .yes) ∧
    review check_e2b87a45285a_27 {e with outcome := f} = ((review check_e2b87a45285a_27 e).1, f check_e2b87a45285a_27.subject) :=
  ⟨recorded_iff check_e2b87a45285a_27 e, outcome_independent check_e2b87a45285a_27 e f⟩
example : tests check_e2b87a45285a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十四条（节选）　探索设立数据相关专业服务领域的投资基金，支持金融机构创新数据有关的金融产品和金融服务，引导数据企业进入多层次资本市场进行融资，拓宽融资渠道。
制度和政策行动的记录与成效分核
-/
def check_e2b87a45285a_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "设立数据相关专业服务领域的投资基金，支持金融机构创新数据有关的金融产品和金融服务，引导数据企业进入多层次资本市场进行融资，拓宽融资渠道"⟩
theorem rule_e2b87a45285a_34 (e : Evidence) (f : String → Fact) :
    ((review check_e2b87a45285a_34 e).1 = .recorded ↔
      check_e2b87a45285a_34.verbs ≠ [] ∧ e.scope check_e2b87a45285a_34.context = .yes ∧
      e.sameSubject check_e2b87a45285a_34.subject = .yes ∧
      ∀ v ∈ check_e2b87a45285a_34.verbs, e.measure v check_e2b87a45285a_34.subject = .yes) ∧
    review check_e2b87a45285a_34 {e with outcome := f} = ((review check_e2b87a45285a_34 e).1, f check_e2b87a45285a_34.subject) :=
  ⟨recorded_iff check_e2b87a45285a_34 e, outcome_independent check_e2b87a45285a_34 e f⟩
example : tests check_e2b87a45285a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十八条（节选）　奖励举报有功人员实行一案一奖，一般在人民法院对该案判决生效后进行。
制度和政策行动的记录与成效分核
-/
def check_814abf84965b_28 : Rule :=
  ⟨"奖励举报有功人员", ["实行"], "一案一奖，一般在人民法院对该案判决生效后进行"⟩
theorem rule_814abf84965b_28 (e : Evidence) (f : String → Fact) :
    ((review check_814abf84965b_28 e).1 = .recorded ↔
      check_814abf84965b_28.verbs ≠ [] ∧ e.scope check_814abf84965b_28.context = .yes ∧
      e.sameSubject check_814abf84965b_28.subject = .yes ∧
      ∀ v ∈ check_814abf84965b_28.verbs, e.measure v check_814abf84965b_28.subject = .yes) ∧
    review check_814abf84965b_28 {e with outcome := f} = ((review check_814abf84965b_28 e).1, f check_814abf84965b_28.subject) :=
  ⟨recorded_iff check_814abf84965b_28 e, outcome_independent check_814abf84965b_28 e f⟩
example : tests check_814abf84965b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三条（节选）　水生态环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，系统推进水污染防治、水资源保护、水生态修复，促进水生态环境的全面改善。
制度和政策行动的记录与成效分核
-/
def check_163d6b0a7b41_3 : Rule :=
  ⟨"水生态环境保护", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，系统推进水污染防治、水资源保护、水生态修复，促进水生态环境的全面改善"⟩
theorem rule_163d6b0a7b41_3 (e : Evidence) (f : String → Fact) :
    ((review check_163d6b0a7b41_3 e).1 = .recorded ↔
      check_163d6b0a7b41_3.verbs ≠ [] ∧ e.scope check_163d6b0a7b41_3.context = .yes ∧
      e.sameSubject check_163d6b0a7b41_3.subject = .yes ∧
      ∀ v ∈ check_163d6b0a7b41_3.verbs, e.measure v check_163d6b0a7b41_3.subject = .yes) ∧
    review check_163d6b0a7b41_3 {e with outcome := f} = ((review check_163d6b0a7b41_3 e).1, f check_163d6b0a7b41_3.subject) :=
  ⟨recorded_iff check_163d6b0a7b41_3 e, outcome_independent check_163d6b0a7b41_3 e f⟩
example : tests check_163d6b0a7b41_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十三条（节选）　各级人民政府严格控制农业面源污染，发展生态农业，推广并指导农业生产者科学合理使用绿色生态肥料、高效低毒低残留农药和测土配方施肥技术，控制化肥和农药过量使用，科学管控农田退水和地表径流，防止造成水污染。
制度和政策行动的记录与成效分核
-/
def check_163d6b0a7b41_33 : Rule :=
  ⟨"各级人民政府严格控制农业面源污染，发展生态农业，", ["推广"], "并指导农业生产者科学合理使用绿色生态肥料、高效低毒低残留农药和测土配方施肥技术，控制化肥和农药过量使用，科学管控农田退水和地表径流，防止造成水污染"⟩
theorem rule_163d6b0a7b41_33 (e : Evidence) (f : String → Fact) :
    ((review check_163d6b0a7b41_33 e).1 = .recorded ↔
      check_163d6b0a7b41_33.verbs ≠ [] ∧ e.scope check_163d6b0a7b41_33.context = .yes ∧
      e.sameSubject check_163d6b0a7b41_33.subject = .yes ∧
      ∀ v ∈ check_163d6b0a7b41_33.verbs, e.measure v check_163d6b0a7b41_33.subject = .yes) ∧
    review check_163d6b0a7b41_33 {e with outcome := f} = ((review check_163d6b0a7b41_33 e).1, f check_163d6b0a7b41_33.subject) :=
  ⟨recorded_iff check_163d6b0a7b41_33 e, outcome_independent check_163d6b0a7b41_33 e f⟩
example : tests check_163d6b0a7b41_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第七条（节选）　全面实行河长制，落实河道管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水资源保护、水污染防治、水环境治理、水生态修复、水文化弘扬，维护河道健康生命和公共安全，全域推进美丽幸福河湖建设。
制度和政策行动的记录与成效分核
-/
def check_5aba2b9d4b26_7 : Rule :=
  ⟨"全面", ["实行"], "河长制，落实河道管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水资源保护、水污染防治、水环境治理、水生态修复、水文化弘扬，维护河道健康生命和公共安全，全域推进美丽幸福河湖建设"⟩
theorem rule_5aba2b9d4b26_7 (e : Evidence) (f : String → Fact) :
    ((review check_5aba2b9d4b26_7 e).1 = .recorded ↔
      check_5aba2b9d4b26_7.verbs ≠ [] ∧ e.scope check_5aba2b9d4b26_7.context = .yes ∧
      e.sameSubject check_5aba2b9d4b26_7.subject = .yes ∧
      ∀ v ∈ check_5aba2b9d4b26_7.verbs, e.measure v check_5aba2b9d4b26_7.subject = .yes) ∧
    review check_5aba2b9d4b26_7 {e with outcome := f} = ((review check_5aba2b9d4b26_7 e).1, f check_5aba2b9d4b26_7.subject) :=
  ⟨recorded_iff check_5aba2b9d4b26_7 e, outcome_independent check_5aba2b9d4b26_7 e f⟩
example : tests check_5aba2b9d4b26_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
