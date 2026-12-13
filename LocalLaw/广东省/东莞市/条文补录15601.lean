import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第三条（节选）　优化市镇村（社区）协同发展的体制机制，强化重大规划、重大平台、重大项目、重大民生布局、重大基础设施的市级统筹，进一步平衡利益、强化协调配合，激发镇村（社区）发展的动力和执行力。
地方行动与政策成效分开记录
-/
def check_1b25e04c884f_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "市镇村（社区）协同发展的体制机制，强化重大规划、重大平台、重大项目、重大民生布局、重大基础设施的市级统筹，进一步平衡利益、强化协调配合，激发镇村（社区）发展的动力和执行力"⟩
theorem rule_1b25e04c884f_3 (e : Evidence) (f : String → Fact) :
    ((review check_1b25e04c884f_3 e).1 = .recorded ↔
      check_1b25e04c884f_3.verbs ≠ [] ∧ e.scope check_1b25e04c884f_3.context = .yes ∧
      e.sameSubject check_1b25e04c884f_3.subject = .yes ∧
      ∀ v ∈ check_1b25e04c884f_3.verbs, e.measure v check_1b25e04c884f_3.subject = .yes) ∧
    review check_1b25e04c884f_3 {e with outcome := f} = ((review check_1b25e04c884f_3 e).1, f check_1b25e04c884f_3.subject) :=
  ⟨recorded_iff check_1b25e04c884f_3 e, outcome_independent check_1b25e04c884f_3 e f⟩
example : tests check_1b25e04c884f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第三十四条（节选）　支持松山湖科学城等科技创新平台开展体制机制创新，在基础研究、技术攻关、成果转化、科技金融发展、人才支撑等方面先行先试，强化技术创新源头供给，推动新兴产业和未来产业发展。
地方行动与政策成效分开记录
-/
def check_1b25e04c884f_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "松山湖科学城等科技创新平台开展体制机制创新，在基础研究、技术攻关、成果转化、科技金融发展、人才支撑等方面先行先试，强化技术创新源头供给，推动新兴产业和未来产业发展"⟩
theorem rule_1b25e04c884f_34 (e : Evidence) (f : String → Fact) :
    ((review check_1b25e04c884f_34 e).1 = .recorded ↔
      check_1b25e04c884f_34.verbs ≠ [] ∧ e.scope check_1b25e04c884f_34.context = .yes ∧
      e.sameSubject check_1b25e04c884f_34.subject = .yes ∧
      ∀ v ∈ check_1b25e04c884f_34.verbs, e.measure v check_1b25e04c884f_34.subject = .yes) ∧
    review check_1b25e04c884f_34 {e with outcome := f} = ((review check_1b25e04c884f_34 e).1, f check_1b25e04c884f_34.subject) :=
  ⟨recorded_iff check_1b25e04c884f_34 e, outcome_independent check_1b25e04c884f_34 e f⟩
example : tests check_1b25e04c884f_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第四十八条（节选）　加强国家和广东国际贸易“单一窗口”平台的应用推广工作，提升货物申报、舱单申报、运输工具申报等主要应用功能模块的使用覆盖率。
地方行动与政策成效分开记录
-/
def check_1b25e04c884f_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "国家和广东国际贸易“单一窗口”平台的应用推广工作，提升货物申报、舱单申报、运输工具申报等主要应用功能模块的使用覆盖率"⟩
theorem rule_1b25e04c884f_48 (e : Evidence) (f : String → Fact) :
    ((review check_1b25e04c884f_48 e).1 = .recorded ↔
      check_1b25e04c884f_48.verbs ≠ [] ∧ e.scope check_1b25e04c884f_48.context = .yes ∧
      e.sameSubject check_1b25e04c884f_48.subject = .yes ∧
      ∀ v ∈ check_1b25e04c884f_48.verbs, e.measure v check_1b25e04c884f_48.subject = .yes) ∧
    review check_1b25e04c884f_48 {e with outcome := f} = ((review check_1b25e04c884f_48 e).1, f check_1b25e04c884f_48.subject) :=
  ⟨recorded_iff check_1b25e04c884f_48 e, outcome_independent check_1b25e04c884f_48 e f⟩
example : tests check_1b25e04c884f_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第八条（节选）　本市推动公民积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
地方行动与政策成效分开记录
-/
def check_c6ed0a405891_8 : Rule :=
  ⟨"本市", ["推动"], "公民积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_c6ed0a405891_8 (e : Evidence) (f : String → Fact) :
    ((review check_c6ed0a405891_8 e).1 = .recorded ↔
      check_c6ed0a405891_8.verbs ≠ [] ∧ e.scope check_c6ed0a405891_8.context = .yes ∧
      e.sameSubject check_c6ed0a405891_8.subject = .yes ∧
      ∀ v ∈ check_c6ed0a405891_8.verbs, e.measure v check_c6ed0a405891_8.subject = .yes) ∧
    review check_c6ed0a405891_8 {e with outcome := f} = ((review check_c6ed0a405891_8 e).1, f check_c6ed0a405891_8.subject) :=
  ⟨recorded_iff check_c6ed0a405891_8 e, outcome_independent check_c6ed0a405891_8 e f⟩
example : tests check_c6ed0a405891_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第三条（节选）　建立健全村（社区）党组织领导下的村（居）民委员会、业主、业主委员会、物业服务人协调运行机制，推进综合网格管理，将物业管理纳入基层社会治理体系。
地方行动与政策成效分开记录
-/
def check_0c0536d35958_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "村（社区）党组织领导下的村（居）民委员会、业主、业主委员会、物业服务人协调运行机制，推进综合网格管理，将物业管理纳入基层社会治理体系"⟩
theorem rule_0c0536d35958_3 (e : Evidence) (f : String → Fact) :
    ((review check_0c0536d35958_3 e).1 = .recorded ↔
      check_0c0536d35958_3.verbs ≠ [] ∧ e.scope check_0c0536d35958_3.context = .yes ∧
      e.sameSubject check_0c0536d35958_3.subject = .yes ∧
      ∀ v ∈ check_0c0536d35958_3.verbs, e.measure v check_0c0536d35958_3.subject = .yes) ∧
    review check_0c0536d35958_3 {e with outcome := f} = ((review check_0c0536d35958_3 e).1, f check_0c0536d35958_3.subject) :=
  ⟨recorded_iff check_0c0536d35958_3 e, outcome_independent check_0c0536d35958_3 e f⟩
example : tests check_0c0536d35958_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
