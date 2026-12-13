import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十七条（节选）　鼓励和支持建设实施“全党动员、全民动手、条块结合、齐抓共治”治水策略的成果展示场馆，传承弘扬“同饮闽江水，共保闽江清”的当代治水文化，营造护河爱水的良好氛围。
同一事项的两项地方行动记录
-/
def check_7b43cc60864e_57 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "建设实施“全党动员、全民动手、条块结合、齐抓共治”治水策略的成果展示场馆，传承弘扬“同饮闽江水，共保闽江清”的当代治水文化，营造护河爱水的良好氛围"⟩
theorem rule_7b43cc60864e_57 (e : Evidence) (f : String → Fact) :
    ((review check_7b43cc60864e_57 e).1 = .recorded ↔
      check_7b43cc60864e_57.verbs ≠ [] ∧ e.scope check_7b43cc60864e_57.context = .yes ∧
      e.sameSubject check_7b43cc60864e_57.subject = .yes ∧
      ∀ v ∈ check_7b43cc60864e_57.verbs, e.measure v check_7b43cc60864e_57.subject = .yes) ∧
    review check_7b43cc60864e_57 {e with outcome := f} = ((review check_7b43cc60864e_57 e).1, f check_7b43cc60864e_57.subject) :=
  ⟨recorded_iff check_7b43cc60864e_57 e, outcome_independent check_7b43cc60864e_57 e f⟩
example : tests check_7b43cc60864e_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第六条（节选）　实行火葬地区的医院，须凭火化通知书方可放行死者遗体。
地方行动与政策成效分开记录
-/
def check_76ae26ece708_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "火葬地区的医院，须凭火化通知书方可放行死者遗体"⟩
theorem rule_76ae26ece708_6 (e : Evidence) (f : String → Fact) :
    ((review check_76ae26ece708_6 e).1 = .recorded ↔
      check_76ae26ece708_6.verbs ≠ [] ∧ e.scope check_76ae26ece708_6.context = .yes ∧
      e.sameSubject check_76ae26ece708_6.subject = .yes ∧
      ∀ v ∈ check_76ae26ece708_6.verbs, e.measure v check_76ae26ece708_6.subject = .yes) ∧
    review check_76ae26ece708_6 {e with outcome := f} = ((review check_76ae26ece708_6 e).1, f check_76ae26ece708_6.subject) :=
  ⟨recorded_iff check_76ae26ece708_6 e, outcome_independent check_76ae26ece708_6 e f⟩
example : tests check_76ae26ece708_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第四十条（节选）　鼓励福州马祖两地合作建立生物多样性保护科研交流平台，开展中华凤头燕鸥等珍稀物种的种群监测和行为研究、湿地生态系统本底调查，共享海峡两岸候鸟迁徙研究成果。
地方行动与政策成效分开记录
-/
def check_39f63e2f1184_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "福州马祖两地合作建立生物多样性保护科研交流平台，开展中华凤头燕鸥等珍稀物种的种群监测和行为研究、湿地生态系统本底调查，共享海峡两岸候鸟迁徙研究成果"⟩
theorem rule_39f63e2f1184_40 (e : Evidence) (f : String → Fact) :
    ((review check_39f63e2f1184_40 e).1 = .recorded ↔
      check_39f63e2f1184_40.verbs ≠ [] ∧ e.scope check_39f63e2f1184_40.context = .yes ∧
      e.sameSubject check_39f63e2f1184_40.subject = .yes ∧
      ∀ v ∈ check_39f63e2f1184_40.verbs, e.measure v check_39f63e2f1184_40.subject = .yes) ∧
    review check_39f63e2f1184_40 {e with outcome := f} = ((review check_39f63e2f1184_40 e).1, f check_39f63e2f1184_40.subject) :=
  ⟨recorded_iff check_39f63e2f1184_40 e, outcome_independent check_39f63e2f1184_40 e f⟩
example : tests check_39f63e2f1184_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第七条（节选）　建立物业管理联席会议制度，协调处理业主大会成立、业主委员会换届、业主委员会履行职责、物业服务企业退出、物业服务纠纷等物业管理中的问题。
地方行动与政策成效分开记录
-/
def check_e2cc5eec283e_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "物业管理联席会议制度，协调处理业主大会成立、业主委员会换届、业主委员会履行职责、物业服务企业退出、物业服务纠纷等物业管理中的问题"⟩
theorem rule_e2cc5eec283e_7 (e : Evidence) (f : String → Fact) :
    ((review check_e2cc5eec283e_7 e).1 = .recorded ↔
      check_e2cc5eec283e_7.verbs ≠ [] ∧ e.scope check_e2cc5eec283e_7.context = .yes ∧
      e.sameSubject check_e2cc5eec283e_7.subject = .yes ∧
      ∀ v ∈ check_e2cc5eec283e_7.verbs, e.measure v check_e2cc5eec283e_7.subject = .yes) ∧
    review check_e2cc5eec283e_7 {e with outcome := f} = ((review check_e2cc5eec283e_7 e).1, f check_e2cc5eec283e_7.subject) :=
  ⟨recorded_iff check_e2cc5eec283e_7 e, outcome_independent check_e2cc5eec283e_7 e f⟩
example : tests check_e2cc5eec283e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
