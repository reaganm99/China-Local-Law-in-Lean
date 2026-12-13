import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第四条（节选）　市人民政府建立信安湖保护管理协调机制，加强信安湖规划、建设、保护、利用和管理的组织协调。
工作措施与目标分列核对
-/
def check_13b9d075f0b8_4 : Rule :=
  ⟨"市人民政府", ["建立"], "信安湖保护管理协调机制，加强信安湖规划、建设、保护、利用和管理的组织协调"⟩
theorem rule_13b9d075f0b8_4 (e : Evidence) (f : String → Fact) :
    ((review check_13b9d075f0b8_4 e).1 = .recorded ↔
      check_13b9d075f0b8_4.verbs ≠ [] ∧ e.scope check_13b9d075f0b8_4.context = .yes ∧
      e.sameSubject check_13b9d075f0b8_4.subject = .yes ∧
      ∀ v ∈ check_13b9d075f0b8_4.verbs, e.measure v check_13b9d075f0b8_4.subject = .yes) ∧
    review check_13b9d075f0b8_4 {e with outcome := f} = ((review check_13b9d075f0b8_4 e).1, f check_13b9d075f0b8_4.subject) :=
  ⟨recorded_iff check_13b9d075f0b8_4 e, outcome_independent check_13b9d075f0b8_4 e f⟩
example : tests check_13b9d075f0b8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十七条（节选）　鼓励高水平围棋人才在本行政区域内创设围棋工作室，根据市、县（市、区）人民政府相关规定享受优惠政策。
工作措施与目标分列核对
-/
def check_1c458dddcc82_27 : Rule :=
  ⟨"", ["鼓励"], "高水平围棋人才在本行政区域内创设围棋工作室，根据市、县（市、区）人民政府相关规定享受优惠政策"⟩
theorem rule_1c458dddcc82_27 (e : Evidence) (f : String → Fact) :
    ((review check_1c458dddcc82_27 e).1 = .recorded ↔
      check_1c458dddcc82_27.verbs ≠ [] ∧ e.scope check_1c458dddcc82_27.context = .yes ∧
      e.sameSubject check_1c458dddcc82_27.subject = .yes ∧
      ∀ v ∈ check_1c458dddcc82_27.verbs, e.measure v check_1c458dddcc82_27.subject = .yes) ∧
    review check_1c458dddcc82_27 {e with outcome := f} = ((review check_1c458dddcc82_27 e).1, f check_1c458dddcc82_27.subject) :=
  ⟨recorded_iff check_1c458dddcc82_27 e, outcome_independent check_1c458dddcc82_27 e f⟩
example : tests check_1c458dddcc82_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十三条（节选）　鼓励邻里互助养老，鼓励低龄健康老年人帮扶高龄、失能失智、残疾等老年人。
工作措施与目标分列核对
-/
def check_e7d352b9b692_33 : Rule :=
  ⟨"", ["鼓励"], "邻里互助养老，鼓励低龄健康老年人帮扶高龄、失能失智、残疾等老年人"⟩
theorem rule_e7d352b9b692_33 (e : Evidence) (f : String → Fact) :
    ((review check_e7d352b9b692_33 e).1 = .recorded ↔
      check_e7d352b9b692_33.verbs ≠ [] ∧ e.scope check_e7d352b9b692_33.context = .yes ∧
      e.sameSubject check_e7d352b9b692_33.subject = .yes ∧
      ∀ v ∈ check_e7d352b9b692_33.verbs, e.measure v check_e7d352b9b692_33.subject = .yes) ∧
    review check_e7d352b9b692_33 {e with outcome := f} = ((review check_e7d352b9b692_33 e).1, f check_e7d352b9b692_33.subject) :=
  ⟨recorded_iff check_e7d352b9b692_33 e, outcome_independent check_e7d352b9b692_33 e f⟩
example : tests check_e7d352b9b692_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第九条（节选）　本市建立健全与省际、市际毗邻地区及辖区内跨县（市、区）的矛盾纠纷预防和多元化解协作机制。
工作措施与目标分列核对
-/
def check_f84fb5fab109_9 : Rule :=
  ⟨"本市", ["建立"], "健全与省际、市际毗邻地区及辖区内跨县（市、区）的矛盾纠纷预防和多元化解协作机制"⟩
theorem rule_f84fb5fab109_9 (e : Evidence) (f : String → Fact) :
    ((review check_f84fb5fab109_9 e).1 = .recorded ↔
      check_f84fb5fab109_9.verbs ≠ [] ∧ e.scope check_f84fb5fab109_9.context = .yes ∧
      e.sameSubject check_f84fb5fab109_9.subject = .yes ∧
      ∀ v ∈ check_f84fb5fab109_9.verbs, e.measure v check_f84fb5fab109_9.subject = .yes) ∧
    review check_f84fb5fab109_9 {e with outcome := f} = ((review check_f84fb5fab109_9 e).1, f check_f84fb5fab109_9.subject) :=
  ⟨recorded_iff check_f84fb5fab109_9 e, outcome_independent check_f84fb5fab109_9 e f⟩
example : tests check_f84fb5fab109_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十七条（节选）　支持利用财政性资金设立的科创平台对职务科技成果及其转化形成的国有股权等国有资产进行单列管理。
工作措施与目标分列核对
-/
def check_0cd8da420cc0_17 : Rule :=
  ⟨"", ["支持"], "利用财政性资金设立的科创平台对职务科技成果及其转化形成的国有股权等国有资产进行单列管理"⟩
theorem rule_0cd8da420cc0_17 (e : Evidence) (f : String → Fact) :
    ((review check_0cd8da420cc0_17 e).1 = .recorded ↔
      check_0cd8da420cc0_17.verbs ≠ [] ∧ e.scope check_0cd8da420cc0_17.context = .yes ∧
      e.sameSubject check_0cd8da420cc0_17.subject = .yes ∧
      ∀ v ∈ check_0cd8da420cc0_17.verbs, e.measure v check_0cd8da420cc0_17.subject = .yes) ∧
    review check_0cd8da420cc0_17 {e with outcome := f} = ((review check_0cd8da420cc0_17 e).1, f check_0cd8da420cc0_17.subject) :=
  ⟨recorded_iff check_0cd8da420cc0_17 e, outcome_independent check_0cd8da420cc0_17 e f⟩
example : tests check_0cd8da420cc0_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
