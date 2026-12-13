import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第六条（节选）　本市实行有利于供水事业发展的政策，优化获得用水营商环境，鼓励供水和节约用水科学技术研究，推广提升供水水质和节约用水的新技术、新工艺、新产品，逐步实现供水用水管理智慧化。
工作措施与目标分列核对
-/
def check_91bbf04d9f30_6 : Rule :=
  ⟨"本市", ["实行"], "有利于供水事业发展的政策，优化获得用水营商环境，鼓励供水和节约用水科学技术研究，推广提升供水水质和节约用水的新技术、新工艺、新产品，逐步实现供水用水管理智慧化"⟩
theorem rule_91bbf04d9f30_6 (e : Evidence) (f : String → Fact) :
    ((review check_91bbf04d9f30_6 e).1 = .recorded ↔
      check_91bbf04d9f30_6.verbs ≠ [] ∧ e.scope check_91bbf04d9f30_6.context = .yes ∧
      e.sameSubject check_91bbf04d9f30_6.subject = .yes ∧
      ∀ v ∈ check_91bbf04d9f30_6.verbs, e.measure v check_91bbf04d9f30_6.subject = .yes) ∧
    review check_91bbf04d9f30_6 {e with outcome := f} = ((review check_91bbf04d9f30_6 e).1, f check_91bbf04d9f30_6.subject) :=
  ⟨recorded_iff check_91bbf04d9f30_6 e, outcome_independent check_91bbf04d9f30_6 e f⟩
example : tests check_91bbf04d9f30_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十三条（节选）　鼓励从事科技成果转化活动的单位和个人参加科技成果转化保险，鼓励保险机构为科技成果转化提供保险服务。
工作措施与目标分列核对
-/
def check_ce65f8a77d3f_23 : Rule :=
  ⟨"", ["鼓励"], "从事科技成果转化活动的单位和个人参加科技成果转化保险，鼓励保险机构为科技成果转化提供保险服务"⟩
theorem rule_ce65f8a77d3f_23 (e : Evidence) (f : String → Fact) :
    ((review check_ce65f8a77d3f_23 e).1 = .recorded ↔
      check_ce65f8a77d3f_23.verbs ≠ [] ∧ e.scope check_ce65f8a77d3f_23.context = .yes ∧
      e.sameSubject check_ce65f8a77d3f_23.subject = .yes ∧
      ∀ v ∈ check_ce65f8a77d3f_23.verbs, e.measure v check_ce65f8a77d3f_23.subject = .yes) ∧
    review check_ce65f8a77d3f_23 {e with outcome := f} = ((review check_ce65f8a77d3f_23 e).1, f check_ce65f8a77d3f_23.subject) :=
  ⟨recorded_iff check_ce65f8a77d3f_23 e, outcome_independent check_ce65f8a77d3f_23 e f⟩
example : tests check_ce65f8a77d3f_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十一条（节选）　本市推进城市基础设施生命线安全工程建设，加快推动燃气、供电、供水、供热、排水、通信、广播电视等地下管线管网和地下综合管廊建设改造，建立健全综合管理协调机制，完善建设运维长效管理制度。
工作措施与目标分列核对
-/
def check_88e8154fb0b1_31 : Rule :=
  ⟨"本市", ["推进"], "城市基础设施生命线安全工程建设，加快推动燃气、供电、供水、供热、排水、通信、广播电视等地下管线管网和地下综合管廊建设改造，建立健全综合管理协调机制，完善建设运维长效管理制度"⟩
theorem rule_88e8154fb0b1_31 (e : Evidence) (f : String → Fact) :
    ((review check_88e8154fb0b1_31 e).1 = .recorded ↔
      check_88e8154fb0b1_31.verbs ≠ [] ∧ e.scope check_88e8154fb0b1_31.context = .yes ∧
      e.sameSubject check_88e8154fb0b1_31.subject = .yes ∧
      ∀ v ∈ check_88e8154fb0b1_31.verbs, e.measure v check_88e8154fb0b1_31.subject = .yes) ∧
    review check_88e8154fb0b1_31 {e with outcome := f} = ((review check_88e8154fb0b1_31 e).1, f check_88e8154fb0b1_31.subject) :=
  ⟨recorded_iff check_88e8154fb0b1_31 e, outcome_independent check_88e8154fb0b1_31 e f⟩
example : tests check_88e8154fb0b1_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十二条（节选）　本市推进适老化宜居环境和儿童友好型环境建设，加快公共场所无障碍环境建设改造，因地制宜完善全民健身场地设施。
工作措施与目标分列核对
-/
def check_88e8154fb0b1_32 : Rule :=
  ⟨"本市", ["推进"], "适老化宜居环境和儿童友好型环境建设，加快公共场所无障碍环境建设改造，因地制宜完善全民健身场地设施"⟩
theorem rule_88e8154fb0b1_32 (e : Evidence) (f : String → Fact) :
    ((review check_88e8154fb0b1_32 e).1 = .recorded ↔
      check_88e8154fb0b1_32.verbs ≠ [] ∧ e.scope check_88e8154fb0b1_32.context = .yes ∧
      e.sameSubject check_88e8154fb0b1_32.subject = .yes ∧
      ∀ v ∈ check_88e8154fb0b1_32.verbs, e.measure v check_88e8154fb0b1_32.subject = .yes) ∧
    review check_88e8154fb0b1_32 {e with outcome := f} = ((review check_88e8154fb0b1_32 e).1, f check_88e8154fb0b1_32.subject) :=
  ⟨recorded_iff check_88e8154fb0b1_32 e, outcome_independent check_88e8154fb0b1_32 e f⟩
example : tests check_88e8154fb0b1_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十三条（节选）　本市推进城市生态系统修复和海绵城市建设，开展既有建筑节能绿色改造，提高资源、能源节约集约利用水平，增强城市蓄水、渗水和涵养水功能，提升城市应对气候变化的能力。
工作措施与目标分列核对
-/
def check_88e8154fb0b1_33 : Rule :=
  ⟨"本市", ["推进"], "城市生态系统修复和海绵城市建设，开展既有建筑节能绿色改造，提高资源、能源节约集约利用水平，增强城市蓄水、渗水和涵养水功能，提升城市应对气候变化的能力"⟩
theorem rule_88e8154fb0b1_33 (e : Evidence) (f : String → Fact) :
    ((review check_88e8154fb0b1_33 e).1 = .recorded ↔
      check_88e8154fb0b1_33.verbs ≠ [] ∧ e.scope check_88e8154fb0b1_33.context = .yes ∧
      e.sameSubject check_88e8154fb0b1_33.subject = .yes ∧
      ∀ v ∈ check_88e8154fb0b1_33.verbs, e.measure v check_88e8154fb0b1_33.subject = .yes) ∧
    review check_88e8154fb0b1_33 {e with outcome := f} = ((review check_88e8154fb0b1_33 e).1, f check_88e8154fb0b1_33.subject) :=
  ⟨recorded_iff check_88e8154fb0b1_33 e, outcome_independent check_88e8154fb0b1_33 e f⟩
example : tests check_88e8154fb0b1_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十四条（节选）　本市推进公共空间更新改造，统筹开发利用绿地空间、滨水空间、慢行系统以及边角地、插花地、夹心地等零星用地，改善环境品质，提升公共服务功能。
工作措施与目标分列核对
-/
def check_88e8154fb0b1_34 : Rule :=
  ⟨"本市", ["推进"], "公共空间更新改造，统筹开发利用绿地空间、滨水空间、慢行系统以及边角地、插花地、夹心地等零星用地，改善环境品质，提升公共服务功能"⟩
theorem rule_88e8154fb0b1_34 (e : Evidence) (f : String → Fact) :
    ((review check_88e8154fb0b1_34 e).1 = .recorded ↔
      check_88e8154fb0b1_34.verbs ≠ [] ∧ e.scope check_88e8154fb0b1_34.context = .yes ∧
      e.sameSubject check_88e8154fb0b1_34.subject = .yes ∧
      ∀ v ∈ check_88e8154fb0b1_34.verbs, e.measure v check_88e8154fb0b1_34.subject = .yes) ∧
    review check_88e8154fb0b1_34 {e with outcome := f} = ((review check_88e8154fb0b1_34 e).1, f check_88e8154fb0b1_34.subject) :=
  ⟨recorded_iff check_88e8154fb0b1_34 e, outcome_independent check_88e8154fb0b1_34 e f⟩
example : tests check_88e8154fb0b1_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十一条（节选）　鼓励社会各方面的力量，建立健全中小企业社会化服务体系，为中小企业提供信息传递、创业指导、技术咨询、技术交流、企业诊治、辅导培训、市场开拓和法律支持等方面的服务。
工作措施与目标分列核对
-/
def check_c73a0e131120_21 : Rule :=
  ⟨"", ["鼓励"], "社会各方面的力量，建立健全中小企业社会化服务体系，为中小企业提供信息传递、创业指导、技术咨询、技术交流、企业诊治、辅导培训、市场开拓和法律支持等方面的服务"⟩
theorem rule_c73a0e131120_21 (e : Evidence) (f : String → Fact) :
    ((review check_c73a0e131120_21 e).1 = .recorded ↔
      check_c73a0e131120_21.verbs ≠ [] ∧ e.scope check_c73a0e131120_21.context = .yes ∧
      e.sameSubject check_c73a0e131120_21.subject = .yes ∧
      ∀ v ∈ check_c73a0e131120_21.verbs, e.measure v check_c73a0e131120_21.subject = .yes) ∧
    review check_c73a0e131120_21 {e with outcome := f} = ((review check_c73a0e131120_21 e).1, f check_c73a0e131120_21.subject) :=
  ⟨recorded_iff check_c73a0e131120_21 e, outcome_independent check_c73a0e131120_21 e f⟩
example : tests check_c73a0e131120_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第四条（节选）　工会支持企业、事业单位、机关和其他单位依法生产、经营、管理和工作。
工作措施与目标分列核对
-/
def check_045fd4103b9f_4 : Rule :=
  ⟨"工会", ["支持"], "企业、事业单位、机关和其他单位依法生产、经营、管理和工作"⟩
theorem rule_045fd4103b9f_4 (e : Evidence) (f : String → Fact) :
    ((review check_045fd4103b9f_4 e).1 = .recorded ↔
      check_045fd4103b9f_4.verbs ≠ [] ∧ e.scope check_045fd4103b9f_4.context = .yes ∧
      e.sameSubject check_045fd4103b9f_4.subject = .yes ∧
      ∀ v ∈ check_045fd4103b9f_4.verbs, e.measure v check_045fd4103b9f_4.subject = .yes) ∧
    review check_045fd4103b9f_4 {e with outcome := f} = ((review check_045fd4103b9f_4 e).1, f check_045fd4103b9f_4.subject) :=
  ⟨recorded_iff check_045fd4103b9f_4 e, outcome_independent check_045fd4103b9f_4 e f⟩
example : tests check_045fd4103b9f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十条（节选）　市、区总工会建立困难职工帮扶机构和法律援助机构，为困难职工提供困难救助、法律帮助等服务。
工作措施与目标分列核对
-/
def check_045fd4103b9f_30 : Rule :=
  ⟨"市、区总工会", ["建立"], "困难职工帮扶机构和法律援助机构，为困难职工提供困难救助、法律帮助等服务"⟩
theorem rule_045fd4103b9f_30 (e : Evidence) (f : String → Fact) :
    ((review check_045fd4103b9f_30 e).1 = .recorded ↔
      check_045fd4103b9f_30.verbs ≠ [] ∧ e.scope check_045fd4103b9f_30.context = .yes ∧
      e.sameSubject check_045fd4103b9f_30.subject = .yes ∧
      ∀ v ∈ check_045fd4103b9f_30.verbs, e.measure v check_045fd4103b9f_30.subject = .yes) ∧
    review check_045fd4103b9f_30 {e with outcome := f} = ((review check_045fd4103b9f_30 e).1, f check_045fd4103b9f_30.subject) :=
  ⟨recorded_iff check_045fd4103b9f_30 e, outcome_independent check_045fd4103b9f_30 e f⟩
example : tests check_045fd4103b9f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第七条（节选）　本市加强府澴河流域文化遗产的调查、发掘、整理、研究和保护工作，合理开发利用文化遗产，传承和弘扬府澴河流域特色文化。
工作措施与目标分列核对
-/
def check_adeab8e113c9_7 : Rule :=
  ⟨"本市", ["加强"], "府澴河流域文化遗产的调查、发掘、整理、研究和保护工作，合理开发利用文化遗产，传承和弘扬府澴河流域特色文化"⟩
theorem rule_adeab8e113c9_7 (e : Evidence) (f : String → Fact) :
    ((review check_adeab8e113c9_7 e).1 = .recorded ↔
      check_adeab8e113c9_7.verbs ≠ [] ∧ e.scope check_adeab8e113c9_7.context = .yes ∧
      e.sameSubject check_adeab8e113c9_7.subject = .yes ∧
      ∀ v ∈ check_adeab8e113c9_7.verbs, e.measure v check_adeab8e113c9_7.subject = .yes) ∧
    review check_adeab8e113c9_7 {e with outcome := f} = ((review check_adeab8e113c9_7 e).1, f check_adeab8e113c9_7.subject) :=
  ⟨recorded_iff check_adeab8e113c9_7 e, outcome_independent check_adeab8e113c9_7 e f⟩
example : tests check_adeab8e113c9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第四条（节选）　本市发展托育服务，坚持政府引导、社会参与、普惠优先、安全健康、方便可及的原则。
工作措施与目标分列核对
-/
def check_a361da0f0272_4 : Rule :=
  ⟨"本市", ["发展"], "托育服务，坚持政府引导、社会参与、普惠优先、安全健康、方便可及的原则"⟩
theorem rule_a361da0f0272_4 (e : Evidence) (f : String → Fact) :
    ((review check_a361da0f0272_4 e).1 = .recorded ↔
      check_a361da0f0272_4.verbs ≠ [] ∧ e.scope check_a361da0f0272_4.context = .yes ∧
      e.sameSubject check_a361da0f0272_4.subject = .yes ∧
      ∀ v ∈ check_a361da0f0272_4.verbs, e.measure v check_a361da0f0272_4.subject = .yes) ∧
    review check_a361da0f0272_4 {e with outcome := f} = ((review check_a361da0f0272_4 e).1, f check_a361da0f0272_4.subject) :=
  ⟨recorded_iff check_a361da0f0272_4 e, outcome_independent check_a361da0f0272_4 e f⟩
example : tests check_a361da0f0272_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十三条（节选）　鼓励烟草制品经营者当天停止销售烟草制品，鼓励吸烟者当天停止吸烟。
工作措施与目标分列核对
-/
def check_a55396d5dbd2_23 : Rule :=
  ⟨"", ["鼓励"], "烟草制品经营者当天停止销售烟草制品，鼓励吸烟者当天停止吸烟"⟩
theorem rule_a55396d5dbd2_23 (e : Evidence) (f : String → Fact) :
    ((review check_a55396d5dbd2_23 e).1 = .recorded ↔
      check_a55396d5dbd2_23.verbs ≠ [] ∧ e.scope check_a55396d5dbd2_23.context = .yes ∧
      e.sameSubject check_a55396d5dbd2_23.subject = .yes ∧
      ∀ v ∈ check_a55396d5dbd2_23.verbs, e.measure v check_a55396d5dbd2_23.subject = .yes) ∧
    review check_a55396d5dbd2_23 {e with outcome := f} = ((review check_a55396d5dbd2_23 e).1, f check_a55396d5dbd2_23.subject) :=
  ⟨recorded_iff check_a55396d5dbd2_23 e, outcome_independent check_a55396d5dbd2_23 e f⟩
example : tests check_a55396d5dbd2_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第九条（节选）　本市推动创新文化、创新精神、创新价值融入城市精神，弘扬科学家精神、企业家精神、工匠精神，营造崇尚科学、尊重知识、尊重人才、尊重创造的社会氛围。
工作措施与目标分列核对
-/
def check_0a33ebb02b22_9 : Rule :=
  ⟨"本市", ["推动"], "创新文化、创新精神、创新价值融入城市精神，弘扬科学家精神、企业家精神、工匠精神，营造崇尚科学、尊重知识、尊重人才、尊重创造的社会氛围"⟩
theorem rule_0a33ebb02b22_9 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_9 e).1 = .recorded ↔
      check_0a33ebb02b22_9.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_9.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_9.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_9.verbs, e.measure v check_0a33ebb02b22_9.subject = .yes) ∧
    review check_0a33ebb02b22_9 {e with outcome := f} = ((review check_0a33ebb02b22_9 e).1, f check_0a33ebb02b22_9.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_9 e, outcome_independent check_0a33ebb02b22_9 e f⟩
example : tests check_0a33ebb02b22_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十六条（节选）　本市优化产学研用结合的协同育人机制，支持高等学校、科研院所、企业、新型研发机构等单位申请设立博士后科研工作站、流动站及产教融合实训基地，联合培养创新人才。
工作措施与目标分列核对
-/
def check_0a33ebb02b22_26 : Rule :=
  ⟨"本市", ["优化"], "产学研用结合的协同育人机制，支持高等学校、科研院所、企业、新型研发机构等单位申请设立博士后科研工作站、流动站及产教融合实训基地，联合培养创新人才"⟩
theorem rule_0a33ebb02b22_26 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_26 e).1 = .recorded ↔
      check_0a33ebb02b22_26.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_26.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_26.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_26.verbs, e.measure v check_0a33ebb02b22_26.subject = .yes) ∧
    review check_0a33ebb02b22_26 {e with outcome := f} = ((review check_0a33ebb02b22_26 e).1, f check_0a33ebb02b22_26.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_26 e, outcome_independent check_0a33ebb02b22_26 e f⟩
example : tests check_0a33ebb02b22_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十七条（节选）　本市推动绿色低碳科技创新体系建设，加强绿色低碳技术研究和推广，推进工业绿色低碳转型，培育壮大绿色低碳产业。
工作措施与目标分列核对
-/
def check_0a33ebb02b22_37 : Rule :=
  ⟨"本市", ["推动"], "绿色低碳科技创新体系建设，加强绿色低碳技术研究和推广，推进工业绿色低碳转型，培育壮大绿色低碳产业"⟩
theorem rule_0a33ebb02b22_37 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_37 e).1 = .recorded ↔
      check_0a33ebb02b22_37.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_37.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_37.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_37.verbs, e.measure v check_0a33ebb02b22_37.subject = .yes) ∧
    review check_0a33ebb02b22_37 {e with outcome := f} = ((review check_0a33ebb02b22_37 e).1, f check_0a33ebb02b22_37.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_37 e, outcome_independent check_0a33ebb02b22_37 e f⟩
example : tests check_0a33ebb02b22_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第六条（节选）　鼓励和扶持大众化文化经营活动的发展，适当控制豪华型文化娱乐设施的发展。
两项措施逐项核对
-/
def check_1ec5836c191b_6 : Rule :=
  ⟨"", ["鼓励", "扶持"], "大众化文化经营活动的发展，适当控制豪华型文化娱乐设施的发展"⟩
theorem rule_1ec5836c191b_6 (e : Evidence) (f : String → Fact) :
    ((review check_1ec5836c191b_6 e).1 = .recorded ↔
      check_1ec5836c191b_6.verbs ≠ [] ∧ e.scope check_1ec5836c191b_6.context = .yes ∧
      e.sameSubject check_1ec5836c191b_6.subject = .yes ∧
      ∀ v ∈ check_1ec5836c191b_6.verbs, e.measure v check_1ec5836c191b_6.subject = .yes) ∧
    review check_1ec5836c191b_6 {e with outcome := f} = ((review check_1ec5836c191b_6 e).1, f check_1ec5836c191b_6.subject) :=
  ⟨recorded_iff check_1ec5836c191b_6 e, outcome_independent check_1ec5836c191b_6 e f⟩
example : tests check_1ec5836c191b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十六条（节选）　本市建立文明行为促进工作联席会议制度，研究、拟订文明行为促进工作相关政策，协调、解决有关重大问题，通报文明行为促进工作开展情况。
工作措施与目标分列核对
-/
def check_5d0326d43d71_26 : Rule :=
  ⟨"本市", ["建立"], "文明行为促进工作联席会议制度，研究、拟订文明行为促进工作相关政策，协调、解决有关重大问题，通报文明行为促进工作开展情况"⟩
theorem rule_5d0326d43d71_26 (e : Evidence) (f : String → Fact) :
    ((review check_5d0326d43d71_26 e).1 = .recorded ↔
      check_5d0326d43d71_26.verbs ≠ [] ∧ e.scope check_5d0326d43d71_26.context = .yes ∧
      e.sameSubject check_5d0326d43d71_26.subject = .yes ∧
      ∀ v ∈ check_5d0326d43d71_26.verbs, e.measure v check_5d0326d43d71_26.subject = .yes) ∧
    review check_5d0326d43d71_26 {e with outcome := f} = ((review check_5d0326d43d71_26 e).1, f check_5d0326d43d71_26.subject) :=
  ⟨recorded_iff check_5d0326d43d71_26 e, outcome_independent check_5d0326d43d71_26 e f⟩
example : tests check_5d0326d43d71_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十三条（节选）　鼓励推广应用智能网联汽车新技术、新产品，支持智能网联汽车道路测试、示范应用、商业化试点和商业化运营，促进智能网联汽车技术和产品迭代升级，加快智能网联汽车产业化进程。
工作措施与目标分列核对
-/
def check_b436d893e56e_23 : Rule :=
  ⟨"", ["鼓励"], "推广应用智能网联汽车新技术、新产品，支持智能网联汽车道路测试、示范应用、商业化试点和商业化运营，促进智能网联汽车技术和产品迭代升级，加快智能网联汽车产业化进程"⟩
theorem rule_b436d893e56e_23 (e : Evidence) (f : String → Fact) :
    ((review check_b436d893e56e_23 e).1 = .recorded ↔
      check_b436d893e56e_23.verbs ≠ [] ∧ e.scope check_b436d893e56e_23.context = .yes ∧
      e.sameSubject check_b436d893e56e_23.subject = .yes ∧
      ∀ v ∈ check_b436d893e56e_23.verbs, e.measure v check_b436d893e56e_23.subject = .yes) ∧
    review check_b436d893e56e_23 {e with outcome := f} = ((review check_b436d893e56e_23 e).1, f check_b436d893e56e_23.subject) :=
  ⟨recorded_iff check_b436d893e56e_23 e, outcome_independent check_b436d893e56e_23 e f⟩
example : tests check_b436d893e56e_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十六条（节选）　支持智能网联汽车领域测试基地、产品质检中心等公共服务设施建设，提供智能网联汽车领域产业基础技术、测试验证、认证认可、数据存证等公共服务，增强产业配套支持能力。
工作措施与目标分列核对
-/
def check_b436d893e56e_26 : Rule :=
  ⟨"", ["支持"], "智能网联汽车领域测试基地、产品质检中心等公共服务设施建设，提供智能网联汽车领域产业基础技术、测试验证、认证认可、数据存证等公共服务，增强产业配套支持能力"⟩
theorem rule_b436d893e56e_26 (e : Evidence) (f : String → Fact) :
    ((review check_b436d893e56e_26 e).1 = .recorded ↔
      check_b436d893e56e_26.verbs ≠ [] ∧ e.scope check_b436d893e56e_26.context = .yes ∧
      e.sameSubject check_b436d893e56e_26.subject = .yes ∧
      ∀ v ∈ check_b436d893e56e_26.verbs, e.measure v check_b436d893e56e_26.subject = .yes) ∧
    review check_b436d893e56e_26 {e with outcome := f} = ((review check_b436d893e56e_26 e).1, f check_b436d893e56e_26.subject) :=
  ⟨recorded_iff check_b436d893e56e_26 e, outcome_independent check_b436d893e56e_26 e f⟩
example : tests check_b436d893e56e_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十条（节选）　鼓励企业、事业单位及其他社会组织、个人捐助款物支持未成年人保护事业。
工作措施与目标分列核对
-/
def check_486b456528a5_40 : Rule :=
  ⟨"", ["鼓励"], "企业、事业单位及其他社会组织、个人捐助款物支持未成年人保护事业"⟩
theorem rule_486b456528a5_40 (e : Evidence) (f : String → Fact) :
    ((review check_486b456528a5_40 e).1 = .recorded ↔
      check_486b456528a5_40.verbs ≠ [] ∧ e.scope check_486b456528a5_40.context = .yes ∧
      e.sameSubject check_486b456528a5_40.subject = .yes ∧
      ∀ v ∈ check_486b456528a5_40.verbs, e.measure v check_486b456528a5_40.subject = .yes) ∧
    review check_486b456528a5_40 {e with outcome := f} = ((review check_486b456528a5_40 e).1, f check_486b456528a5_40.subject) :=
  ⟨recorded_iff check_486b456528a5_40 e, outcome_independent check_486b456528a5_40 e f⟩
example : tests check_486b456528a5_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十七条（节选）　本市建立水资源保护问责制。
工作措施与目标分列核对
-/
def check_41e768e84e07_47 : Rule :=
  ⟨"本市", ["建立"], "水资源保护问责制"⟩
theorem rule_41e768e84e07_47 (e : Evidence) (f : String → Fact) :
    ((review check_41e768e84e07_47 e).1 = .recorded ↔
      check_41e768e84e07_47.verbs ≠ [] ∧ e.scope check_41e768e84e07_47.context = .yes ∧
      e.sameSubject check_41e768e84e07_47.subject = .yes ∧
      ∀ v ∈ check_41e768e84e07_47.verbs, e.measure v check_41e768e84e07_47.subject = .yes) ∧
    review check_41e768e84e07_47 {e with outcome := f} = ((review check_41e768e84e07_47 e).1, f check_41e768e84e07_47.subject) :=
  ⟨recorded_iff check_41e768e84e07_47 e, outcome_independent check_41e768e84e07_47 e f⟩
example : tests check_41e768e84e07_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三条（节选）　本市实施自主创新战略，建立以企业为主体、市场为导向、产学研相结合、全社会参与的科技创新体系。
工作措施与目标分列核对
-/
def check_7255433f243b_3 : Rule :=
  ⟨"本市", ["实施"], "自主创新战略，建立以企业为主体、市场为导向、产学研相结合、全社会参与的科技创新体系"⟩
theorem rule_7255433f243b_3 (e : Evidence) (f : String → Fact) :
    ((review check_7255433f243b_3 e).1 = .recorded ↔
      check_7255433f243b_3.verbs ≠ [] ∧ e.scope check_7255433f243b_3.context = .yes ∧
      e.sameSubject check_7255433f243b_3.subject = .yes ∧
      ∀ v ∈ check_7255433f243b_3.verbs, e.measure v check_7255433f243b_3.subject = .yes) ∧
    review check_7255433f243b_3 {e with outcome := f} = ((review check_7255433f243b_3 e).1, f check_7255433f243b_3.subject) :=
  ⟨recorded_iff check_7255433f243b_3 e, outcome_independent check_7255433f243b_3 e f⟩
example : tests check_7255433f243b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第九条（节选）　本市弘扬崇尚科学、敢于创新、诚实守信、开放包容的社会风尚，鼓励组织和个人开展科技创新活动。
工作措施与目标分列核对
-/
def check_7255433f243b_9 : Rule :=
  ⟨"本市", ["弘扬"], "崇尚科学、敢于创新、诚实守信、开放包容的社会风尚，鼓励组织和个人开展科技创新活动"⟩
theorem rule_7255433f243b_9 (e : Evidence) (f : String → Fact) :
    ((review check_7255433f243b_9 e).1 = .recorded ↔
      check_7255433f243b_9.verbs ≠ [] ∧ e.scope check_7255433f243b_9.context = .yes ∧
      e.sameSubject check_7255433f243b_9.subject = .yes ∧
      ∀ v ∈ check_7255433f243b_9.verbs, e.measure v check_7255433f243b_9.subject = .yes) ∧
    review check_7255433f243b_9 {e with outcome := f} = ((review check_7255433f243b_9 e).1, f check_7255433f243b_9.subject) :=
  ⟨recorded_iff check_7255433f243b_9 e, outcome_independent check_7255433f243b_9 e f⟩
example : tests check_7255433f243b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十六条（节选）　鼓励农业技术的开发、培训、推广、普及，支持建立多种所有制形式的农业技术推广机构，完善农业科技服务网络。
工作措施与目标分列核对
-/
def check_7255433f243b_16 : Rule :=
  ⟨"", ["鼓励"], "农业技术的开发、培训、推广、普及，支持建立多种所有制形式的农业技术推广机构，完善农业科技服务网络"⟩
theorem rule_7255433f243b_16 (e : Evidence) (f : String → Fact) :
    ((review check_7255433f243b_16 e).1 = .recorded ↔
      check_7255433f243b_16.verbs ≠ [] ∧ e.scope check_7255433f243b_16.context = .yes ∧
      e.sameSubject check_7255433f243b_16.subject = .yes ∧
      ∀ v ∈ check_7255433f243b_16.verbs, e.measure v check_7255433f243b_16.subject = .yes) ∧
    review check_7255433f243b_16 {e with outcome := f} = ((review check_7255433f243b_16 e).1, f check_7255433f243b_16.subject) :=
  ⟨recorded_iff check_7255433f243b_16 e, outcome_independent check_7255433f243b_16 e f⟩
example : tests check_7255433f243b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十四条（节选）　支持符合条件的科技企业利用境内外资本市场融资，培育拟上市科技企业，重点支持符合条件的科技型中小企业接受上市前辅导。
工作措施与目标分列核对
-/
def check_7255433f243b_34 : Rule :=
  ⟨"", ["支持"], "符合条件的科技企业利用境内外资本市场融资，培育拟上市科技企业，重点支持符合条件的科技型中小企业接受上市前辅导"⟩
theorem rule_7255433f243b_34 (e : Evidence) (f : String → Fact) :
    ((review check_7255433f243b_34 e).1 = .recorded ↔
      check_7255433f243b_34.verbs ≠ [] ∧ e.scope check_7255433f243b_34.context = .yes ∧
      e.sameSubject check_7255433f243b_34.subject = .yes ∧
      ∀ v ∈ check_7255433f243b_34.verbs, e.measure v check_7255433f243b_34.subject = .yes) ∧
    review check_7255433f243b_34 {e with outcome := f} = ((review check_7255433f243b_34 e).1, f check_7255433f243b_34.subject) :=
  ⟨recorded_iff check_7255433f243b_34 e, outcome_independent check_7255433f243b_34 e f⟩
example : tests check_7255433f243b_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十六条（节选）　市、区人民政府定期开展对有关台湾同胞投资保护法律、法规贯彻实施情况的监督检查工作，发现侵害台湾同胞投资者或者台湾同胞投资企业合法权益的行为，督促有关部门予以处理。
工作措施与目标分列核对
-/
def check_22888001b60e_36 : Rule :=
  ⟨"市、区人民政府定期", ["开展"], "对有关台湾同胞投资保护法律、法规贯彻实施情况的监督检查工作，发现侵害台湾同胞投资者或者台湾同胞投资企业合法权益的行为，督促有关部门予以处理"⟩
theorem rule_22888001b60e_36 (e : Evidence) (f : String → Fact) :
    ((review check_22888001b60e_36 e).1 = .recorded ↔
      check_22888001b60e_36.verbs ≠ [] ∧ e.scope check_22888001b60e_36.context = .yes ∧
      e.sameSubject check_22888001b60e_36.subject = .yes ∧
      ∀ v ∈ check_22888001b60e_36.verbs, e.measure v check_22888001b60e_36.subject = .yes) ∧
    review check_22888001b60e_36 {e with outcome := f} = ((review check_22888001b60e_36 e).1, f check_22888001b60e_36.subject) :=
  ⟨recorded_iff check_22888001b60e_36 e, outcome_independent check_22888001b60e_36 e f⟩
example : tests check_22888001b60e_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
