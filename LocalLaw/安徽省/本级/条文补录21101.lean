import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_2ae63ddb6c9a_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_2ae63ddb6c9a_3 (e : Evidence) (f : String → Fact) :
    ((review check_2ae63ddb6c9a_3 e).1 = .recorded ↔
      check_2ae63ddb6c9a_3.verbs ≠ [] ∧ e.scope check_2ae63ddb6c9a_3.context = .yes ∧
      e.sameSubject check_2ae63ddb6c9a_3.subject = .yes ∧
      ∀ v ∈ check_2ae63ddb6c9a_3.verbs, e.measure v check_2ae63ddb6c9a_3.subject = .yes) ∧
    review check_2ae63ddb6c9a_3 {e with outcome := f} = ((review check_2ae63ddb6c9a_3 e).1, f check_2ae63ddb6c9a_3.subject) :=
  ⟨recorded_iff check_2ae63ddb6c9a_3 e, outcome_independent check_2ae63ddb6c9a_3 e f⟩
example : tests check_2ae63ddb6c9a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第二条（节选）　本规定适用于本省促进长三角政务服务“一网通办”相关工作。
地方治理明确措施的记录
-/
def check_d681ea955b8e_2 : Rule :=
  ⟨"本规定适用于本省", ["促进"], "长三角政务服务“一网通办”相关工作"⟩
theorem rule_d681ea955b8e_2 (e : Evidence) (f : String → Fact) :
    ((review check_d681ea955b8e_2 e).1 = .recorded ↔
      check_d681ea955b8e_2.verbs ≠ [] ∧ e.scope check_d681ea955b8e_2.context = .yes ∧
      e.sameSubject check_d681ea955b8e_2.subject = .yes ∧
      ∀ v ∈ check_d681ea955b8e_2.verbs, e.measure v check_d681ea955b8e_2.subject = .yes) ∧
    review check_d681ea955b8e_2 {e with outcome := f} = ((review check_d681ea955b8e_2 e).1, f check_d681ea955b8e_2.subject) :=
  ⟨recorded_iff check_d681ea955b8e_2 e, outcome_independent check_d681ea955b8e_2 e f⟩
example : tests check_d681ea955b8e_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第九条（节选）　本省与上海市、江苏省、浙江省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，加强高质量数据集和语料库、可信知识库建设，强化政务算力支撑，为企业和个人提供智能引导、智能预填、智能帮办等服务。
地方治理明确措施的记录
-/
def check_d681ea955b8e_9 : Rule :=
  ⟨"本省与上海市、江苏省、浙江省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，", ["加强"], "高质量数据集和语料库、可信知识库建设"⟩
theorem rule_d681ea955b8e_9 (e : Evidence) (f : String → Fact) :
    ((review check_d681ea955b8e_9 e).1 = .recorded ↔
      check_d681ea955b8e_9.verbs ≠ [] ∧ e.scope check_d681ea955b8e_9.context = .yes ∧
      e.sameSubject check_d681ea955b8e_9.subject = .yes ∧
      ∀ v ∈ check_d681ea955b8e_9.verbs, e.measure v check_d681ea955b8e_9.subject = .yes) ∧
    review check_d681ea955b8e_9 {e with outcome := f} = ((review check_d681ea955b8e_9 e).1, f check_d681ea955b8e_9.subject) :=
  ⟨recorded_iff check_d681ea955b8e_9 e, outcome_independent check_d681ea955b8e_9 e f⟩
example : tests check_d681ea955b8e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第十一条（节选）　本省与上海市、江苏省、浙江省加强与国务院政务服务主管部门以及国家相关部门的沟通，积极推进政务服务改革先行先试。
地方治理明确措施的记录
-/
def check_d681ea955b8e_11 : Rule :=
  ⟨"本省与上海市、江苏省、浙江省加强与国务院政务服务主管部门以及国家相关部门的沟通，积极", ["推进"], "政务服务改革先行先试"⟩
theorem rule_d681ea955b8e_11 (e : Evidence) (f : String → Fact) :
    ((review check_d681ea955b8e_11 e).1 = .recorded ↔
      check_d681ea955b8e_11.verbs ≠ [] ∧ e.scope check_d681ea955b8e_11.context = .yes ∧
      e.sameSubject check_d681ea955b8e_11.subject = .yes ∧
      ∀ v ∈ check_d681ea955b8e_11.verbs, e.measure v check_d681ea955b8e_11.subject = .yes) ∧
    review check_d681ea955b8e_11 {e with outcome := f} = ((review check_d681ea955b8e_11 e).1, f check_d681ea955b8e_11.subject) :=
  ⟨recorded_iff check_d681ea955b8e_11 e, outcome_independent check_d681ea955b8e_11 e f⟩
example : tests check_d681ea955b8e_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二条（节选）　地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_8238333422ae_2 : Rule :=
  ⟨"地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_8238333422ae_2 (e : Evidence) (f : String → Fact) :
    ((review check_8238333422ae_2 e).1 = .recorded ↔
      check_8238333422ae_2.verbs ≠ [] ∧ e.scope check_8238333422ae_2.context = .yes ∧
      e.sameSubject check_8238333422ae_2.subject = .yes ∧
      ∀ v ∈ check_8238333422ae_2.verbs, e.measure v check_8238333422ae_2.subject = .yes) ∧
    review check_8238333422ae_2 {e with outcome := f} = ((review check_8238333422ae_2 e).1, f check_8238333422ae_2.subject) :=
  ⟨recorded_iff check_8238333422ae_2 e, outcome_independent check_8238333422ae_2 e f⟩
example : tests check_8238333422ae_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十一条（节选）　向有关部门反映涉及会员的意见和建议，维护会员合法权益；
地方治理明确措施的记录
-/
def check_9a2f85d84462_11 : Rule :=
  ⟨"向有关部门反映涉及会员的意见和建议，", ["维护"], "会员合法权益"⟩
theorem rule_9a2f85d84462_11 (e : Evidence) (f : String → Fact) :
    ((review check_9a2f85d84462_11 e).1 = .recorded ↔
      check_9a2f85d84462_11.verbs ≠ [] ∧ e.scope check_9a2f85d84462_11.context = .yes ∧
      e.sameSubject check_9a2f85d84462_11.subject = .yes ∧
      ∀ v ∈ check_9a2f85d84462_11.verbs, e.measure v check_9a2f85d84462_11.subject = .yes) ∧
    review check_9a2f85d84462_11 {e with outcome := f} = ((review check_9a2f85d84462_11 e).1, f check_9a2f85d84462_11.subject) :=
  ⟨recorded_iff check_9a2f85d84462_11 e, outcome_independent check_9a2f85d84462_11 e f⟩
example : tests check_9a2f85d84462_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第三条（节选）　本省义务教育实行省人民政府统筹规划实施，设区的市人民政府组织协调，县级人民政府为主管理的体制。
地方治理明确措施的记录
-/
def check_32660792da83_3 : Rule :=
  ⟨"本省义务教育", ["实行"], "省人民政府统筹规划实施"⟩
theorem rule_32660792da83_3 (e : Evidence) (f : String → Fact) :
    ((review check_32660792da83_3 e).1 = .recorded ↔
      check_32660792da83_3.verbs ≠ [] ∧ e.scope check_32660792da83_3.context = .yes ∧
      e.sameSubject check_32660792da83_3.subject = .yes ∧
      ∀ v ∈ check_32660792da83_3.verbs, e.measure v check_32660792da83_3.subject = .yes) ∧
    review check_32660792da83_3 {e with outcome := f} = ((review check_32660792da83_3 e).1, f check_32660792da83_3.subject) :=
  ⟨recorded_iff check_32660792da83_3 e, outcome_independent check_32660792da83_3 e f⟩
example : tests check_32660792da83_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十四条（节选）　各级人民政府创造公平就业的环境，保障各民族劳动者享有平等的劳动权利，保障妇女享有与男子平等的劳动权利，保障残疾人的劳动权利。
地方治理明确措施的记录
-/
def check_f70dffa541a2_24 : Rule :=
  ⟨"各级人民政府创造公平就业的环境，", ["保障"], "各民族劳动者享有平等的劳动权利"⟩
theorem rule_f70dffa541a2_24 (e : Evidence) (f : String → Fact) :
    ((review check_f70dffa541a2_24 e).1 = .recorded ↔
      check_f70dffa541a2_24.verbs ≠ [] ∧ e.scope check_f70dffa541a2_24.context = .yes ∧
      e.sameSubject check_f70dffa541a2_24.subject = .yes ∧
      ∀ v ∈ check_f70dffa541a2_24.verbs, e.measure v check_f70dffa541a2_24.subject = .yes) ∧
    review check_f70dffa541a2_24 {e with outcome := f} = ((review check_f70dffa541a2_24 e).1, f check_f70dffa541a2_24.subject) :=
  ⟨recorded_iff check_f70dffa541a2_24 e, outcome_independent check_f70dffa541a2_24 e f⟩
example : tests check_f70dffa541a2_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十五条（节选）　县级以上各级总工会经司法行政机关批准，可设立主要为工会组织和职工提供法律服务的机构，依法维护工会组织和广大职工群众的合法权益。
地方治理明确措施的记录
-/
def check_62a0a78be093_25 : Rule :=
  ⟨"县级以上各级总工会经司法行政机关批准，可设立主要为工会组织和职工提供法律服务的机构，依法", ["维护"], "工会组织和广大职工群众的合法权益"⟩
theorem rule_62a0a78be093_25 (e : Evidence) (f : String → Fact) :
    ((review check_62a0a78be093_25 e).1 = .recorded ↔
      check_62a0a78be093_25.verbs ≠ [] ∧ e.scope check_62a0a78be093_25.context = .yes ∧
      e.sameSubject check_62a0a78be093_25.subject = .yes ∧
      ∀ v ∈ check_62a0a78be093_25.verbs, e.measure v check_62a0a78be093_25.subject = .yes) ∧
    review check_62a0a78be093_25 {e with outcome := f} = ((review check_62a0a78be093_25 e).1, f check_62a0a78be093_25.subject) :=
  ⟨recorded_iff check_62a0a78be093_25 e, outcome_independent check_62a0a78be093_25 e f⟩
example : tests check_62a0a78be093_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第九条（节选）　加强与长江三角洲等区域相关省（市）合作，以要素自由流动和政务服务一体化为重点，推动科技创新和产业创新跨区域协同，共同推进民营经济发展。
地方治理明确措施的记录
-/
def check_3156a40e9e32_9 : Rule :=
  ⟨"加强与长江三角洲等区域相关省（市）合作，以要素自由流动和政务服务一体化为重点，", ["推动"], "科技创新和产业创新跨区域协同"⟩
theorem rule_3156a40e9e32_9 (e : Evidence) (f : String → Fact) :
    ((review check_3156a40e9e32_9 e).1 = .recorded ↔
      check_3156a40e9e32_9.verbs ≠ [] ∧ e.scope check_3156a40e9e32_9.context = .yes ∧
      e.sameSubject check_3156a40e9e32_9.subject = .yes ∧
      ∀ v ∈ check_3156a40e9e32_9.verbs, e.measure v check_3156a40e9e32_9.subject = .yes) ∧
    review check_3156a40e9e32_9 {e with outcome := f} = ((review check_3156a40e9e32_9 e).1, f check_3156a40e9e32_9.subject) :=
  ⟨recorded_iff check_3156a40e9e32_9 e, outcome_independent check_3156a40e9e32_9 e f⟩
example : tests check_3156a40e9e32_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十一条（节选）　落实国家制定的小型微型民营经济组织金融服务差异化政策，引导支持金融机构合理设置不良贷款容忍度，建立健全尽职免责机制，优化贷款服务模式，合理设置贷款期限，丰富还款结息方式，提高为小型微型民营经济组织提供金融服务的水平。
地方治理明确措施的记录
-/
def check_3156a40e9e32_21 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["落实"], "国家制定的小型微型民营经济组织金融服务差异化政策"⟩
theorem rule_3156a40e9e32_21 (e : Evidence) (f : String → Fact) :
    ((review check_3156a40e9e32_21 e).1 = .recorded ↔
      check_3156a40e9e32_21.verbs ≠ [] ∧ e.scope check_3156a40e9e32_21.context = .yes ∧
      e.sameSubject check_3156a40e9e32_21.subject = .yes ∧
      ∀ v ∈ check_3156a40e9e32_21.verbs, e.measure v check_3156a40e9e32_21.subject = .yes) ∧
    review check_3156a40e9e32_21 {e with outcome := f} = ((review check_3156a40e9e32_21 e).1, f check_3156a40e9e32_21.subject) :=
  ⟨recorded_iff check_3156a40e9e32_21 e, outcome_independent check_3156a40e9e32_21 e f⟩
example : tests check_3156a40e9e32_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第二十二条（节选）　省、设区的市人民政府生态环境主管部门和省人民政府规定有建设项目环境影响评价审批权的部门（以下称审批部门），依法对本行政区域内的建设项目环境影响报告书（表）进行审批，加强对环境影响评价活动的监督管理。
地方治理明确措施的记录
-/
def check_ae52862f7280_22 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门和省人民政府规定有建设项目环境影响评价审批权的部门（以下称审批部门），依法对本行政区域内的建设项目环境影响报告书（表）进行审批，", ["加强"], "对环境影响评价活动的监督管理"⟩
theorem rule_ae52862f7280_22 (e : Evidence) (f : String → Fact) :
    ((review check_ae52862f7280_22 e).1 = .recorded ↔
      check_ae52862f7280_22.verbs ≠ [] ∧ e.scope check_ae52862f7280_22.context = .yes ∧
      e.sameSubject check_ae52862f7280_22.subject = .yes ∧
      ∀ v ∈ check_ae52862f7280_22.verbs, e.measure v check_ae52862f7280_22.subject = .yes) ∧
    review check_ae52862f7280_22 {e with outcome := f} = ((review check_ae52862f7280_22 e).1, f check_ae52862f7280_22.subject) :=
  ⟨recorded_iff check_ae52862f7280_22 e, outcome_independent check_ae52862f7280_22 e f⟩
example : tests check_ae52862f7280_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第三条（节选）　凡有利于科学技术进步，促进经济和社会发展，符合国家产业政策、技术政策的技术，均可进入技术市场。
地方治理明确措施的记录
-/
def check_ddacd40fa304_3 : Rule :=
  ⟨"凡有利于科学技术进步，", ["促进"], "经济和社会发展"⟩
theorem rule_ddacd40fa304_3 (e : Evidence) (f : String → Fact) :
    ((review check_ddacd40fa304_3 e).1 = .recorded ↔
      check_ddacd40fa304_3.verbs ≠ [] ∧ e.scope check_ddacd40fa304_3.context = .yes ∧
      e.sameSubject check_ddacd40fa304_3.subject = .yes ∧
      ∀ v ∈ check_ddacd40fa304_3.verbs, e.measure v check_ddacd40fa304_3.subject = .yes) ∧
    review check_ddacd40fa304_3 {e with outcome := f} = ((review check_ddacd40fa304_3 e).1, f check_ddacd40fa304_3.subject) :=
  ⟨recorded_iff check_ddacd40fa304_3 e, outcome_independent check_ddacd40fa304_3 e f⟩
example : tests check_ddacd40fa304_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第三条（节选）　本省按照国家有关要求，与上海市、江苏省、浙江省汇集各类居民服务事项，拓展社会保障卡应用领域、范围，推进长三角区域社会保障卡线上线下场景融合发展，推动“多卡集成、多码融合、一码通用”，促进跨区域居民服务便利共享。
地方治理明确措施的记录
-/
def check_8762c8b02065_3 : Rule :=
  ⟨"本省按照国家有关要求，与上海市、江苏省、浙江省汇集各类居民服务事项，拓展社会保障卡应用领域、范围，", ["推进"], "长三角区域社会保障卡线上线下场景融合发展"⟩
theorem rule_8762c8b02065_3 (e : Evidence) (f : String → Fact) :
    ((review check_8762c8b02065_3 e).1 = .recorded ↔
      check_8762c8b02065_3.verbs ≠ [] ∧ e.scope check_8762c8b02065_3.context = .yes ∧
      e.sameSubject check_8762c8b02065_3.subject = .yes ∧
      ∀ v ∈ check_8762c8b02065_3.verbs, e.measure v check_8762c8b02065_3.subject = .yes) ∧
    review check_8762c8b02065_3 {e with outcome := f} = ((review check_8762c8b02065_3 e).1, f check_8762c8b02065_3.subject) :=
  ⟨recorded_iff check_8762c8b02065_3 e, outcome_independent check_8762c8b02065_3 e f⟩
example : tests check_8762c8b02065_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第七条（节选）　推动与长三角等区域相关省市法律援助交流合作，建立健全法律援助异地协作、信息互通、资源共享等工作机制。
地方治理明确措施的记录
-/
def check_fedb2f4f837a_7 : Rule :=
  ⟨"推动与长三角等区域相关省市法律援助交流合作，", ["建立"], "健全法律援助异地协作、信息互通、资源共享等工作机制"⟩
theorem rule_fedb2f4f837a_7 (e : Evidence) (f : String → Fact) :
    ((review check_fedb2f4f837a_7 e).1 = .recorded ↔
      check_fedb2f4f837a_7.verbs ≠ [] ∧ e.scope check_fedb2f4f837a_7.context = .yes ∧
      e.sameSubject check_fedb2f4f837a_7.subject = .yes ∧
      ∀ v ∈ check_fedb2f4f837a_7.verbs, e.measure v check_fedb2f4f837a_7.subject = .yes) ∧
    review check_fedb2f4f837a_7 {e with outcome := f} = ((review check_fedb2f4f837a_7 e).1, f check_fedb2f4f837a_7.subject) :=
  ⟨recorded_iff check_fedb2f4f837a_7 e, outcome_independent check_fedb2f4f837a_7 e f⟩
example : tests check_fedb2f4f837a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第十条（节选）　县级以上人民政府及有关部门通过规划引导、政策支持等措施，加强关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新，推动传统产业、新兴产业、未来产业等领域的高价值专利布局。
地方治理明确措施的记录
-/
def check_ba9d82092c0d_10 : Rule :=
  ⟨"县级以上人民政府及有关部门通过规划引导、政策支持等措施，", ["加强"], "关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新"⟩
theorem rule_ba9d82092c0d_10 (e : Evidence) (f : String → Fact) :
    ((review check_ba9d82092c0d_10 e).1 = .recorded ↔
      check_ba9d82092c0d_10.verbs ≠ [] ∧ e.scope check_ba9d82092c0d_10.context = .yes ∧
      e.sameSubject check_ba9d82092c0d_10.subject = .yes ∧
      ∀ v ∈ check_ba9d82092c0d_10.verbs, e.measure v check_ba9d82092c0d_10.subject = .yes) ∧
    review check_ba9d82092c0d_10 {e with outcome := f} = ((review check_ba9d82092c0d_10 e).1, f check_ba9d82092c0d_10.subject) :=
  ⟨recorded_iff check_ba9d82092c0d_10 e, outcome_independent check_ba9d82092c0d_10 e f⟩
example : tests check_ba9d82092c0d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十六条（节选）　坚持分工负责、密切协作，加强知识产权行政执法与司法保护的衔接，健全信息共享、案件移送等工作机制。
地方治理明确措施的记录
-/
def check_ba9d82092c0d_26 : Rule :=
  ⟨"坚持分工负责、密切协作，加强知识产权行政执法与司法保护的衔接，", ["健全"], "信息共享、案件移送等工作机制"⟩
theorem rule_ba9d82092c0d_26 (e : Evidence) (f : String → Fact) :
    ((review check_ba9d82092c0d_26 e).1 = .recorded ↔
      check_ba9d82092c0d_26.verbs ≠ [] ∧ e.scope check_ba9d82092c0d_26.context = .yes ∧
      e.sameSubject check_ba9d82092c0d_26.subject = .yes ∧
      ∀ v ∈ check_ba9d82092c0d_26.verbs, e.measure v check_ba9d82092c0d_26.subject = .yes) ∧
    review check_ba9d82092c0d_26 {e with outcome := f} = ((review check_ba9d82092c0d_26 e).1, f check_ba9d82092c0d_26.subject) :=
  ⟨recorded_iff check_ba9d82092c0d_26 e, outcome_independent check_ba9d82092c0d_26 e f⟩
example : tests check_ba9d82092c0d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第三十一条（节选）　县级以上人民政府及有关部门结合本地区实际，建立涉外知识产权纠纷协同处理工作机制，因地制宜开展涉外知识产权维权援助等工作，提高市场主体涉外知识产权风险防范和纠纷应对能力。
地方治理明确措施的记录
-/
def check_ba9d82092c0d_31 : Rule :=
  ⟨"县级以上人民政府及有关部门结合本地区实际，", ["建立"], "涉外知识产权纠纷协同处理工作机制"⟩
theorem rule_ba9d82092c0d_31 (e : Evidence) (f : String → Fact) :
    ((review check_ba9d82092c0d_31 e).1 = .recorded ↔
      check_ba9d82092c0d_31.verbs ≠ [] ∧ e.scope check_ba9d82092c0d_31.context = .yes ∧
      e.sameSubject check_ba9d82092c0d_31.subject = .yes ∧
      ∀ v ∈ check_ba9d82092c0d_31.verbs, e.measure v check_ba9d82092c0d_31.subject = .yes) ∧
    review check_ba9d82092c0d_31 {e with outcome := f} = ((review check_ba9d82092c0d_31 e).1, f check_ba9d82092c0d_31.subject) :=
  ⟨recorded_iff check_ba9d82092c0d_31 e, outcome_independent check_ba9d82092c0d_31 e f⟩
example : tests check_ba9d82092c0d_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
