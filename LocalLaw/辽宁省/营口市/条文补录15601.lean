import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十四条（节选）　本市实施营口英才计划，围绕高端装备制造、新材料、精细化工、新能源、新一代信息技术、生物医药、资源环境和现代农业等重点产业和领域，集聚高层次人才、优秀高技能人才，促进科技服务、文化康养等专业技术技能型人才培养开发。
地方行动与政策成效分开记录
-/
def check_cb17a89e187d_14 : Rule :=
  ⟨"本市", ["实施"], "营口英才计划，围绕高端装备制造、新材料、精细化工、新能源、新一代信息技术、生物医药、资源环境和现代农业等重点产业和领域，集聚高层次人才、优秀高技能人才，促进科技服务、文化康养等专业技术技能型人才培养开发"⟩
theorem rule_cb17a89e187d_14 (e : Evidence) (f : String → Fact) :
    ((review check_cb17a89e187d_14 e).1 = .recorded ↔
      check_cb17a89e187d_14.verbs ≠ [] ∧ e.scope check_cb17a89e187d_14.context = .yes ∧
      e.sameSubject check_cb17a89e187d_14.subject = .yes ∧
      ∀ v ∈ check_cb17a89e187d_14.verbs, e.measure v check_cb17a89e187d_14.subject = .yes) ∧
    review check_cb17a89e187d_14 {e with outcome := f} = ((review check_cb17a89e187d_14 e).1, f check_cb17a89e187d_14.subject) :=
  ⟨recorded_iff check_cb17a89e187d_14 e, outcome_independent check_cb17a89e187d_14 e f⟩
example : tests check_cb17a89e187d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十六条（节选）　建立重点项目攻关竞争性人才使用机制，支持具备技术攻关能力的创新人才和科研团队参与重大科研项目。
地方行动与政策成效分开记录
-/
def check_cb17a89e187d_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "重点项目攻关竞争性人才使用机制，支持具备技术攻关能力的创新人才和科研团队参与重大科研项目"⟩
theorem rule_cb17a89e187d_26 (e : Evidence) (f : String → Fact) :
    ((review check_cb17a89e187d_26 e).1 = .recorded ↔
      check_cb17a89e187d_26.verbs ≠ [] ∧ e.scope check_cb17a89e187d_26.context = .yes ∧
      e.sameSubject check_cb17a89e187d_26.subject = .yes ∧
      ∀ v ∈ check_cb17a89e187d_26.verbs, e.measure v check_cb17a89e187d_26.subject = .yes) ∧
    review check_cb17a89e187d_26 {e with outcome := f} = ((review check_cb17a89e187d_26 e).1, f check_cb17a89e187d_26.subject) :=
  ⟨recorded_iff check_cb17a89e187d_26 e, outcome_independent check_cb17a89e187d_26 e f⟩
example : tests check_cb17a89e187d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十二条（节选）　本市推行“营口惠才卡”制度，为符合规定条件的高层次人才发放“营口惠才卡”，为持卡人才提供政策代办、户籍办理、市场主体登记、金融服务、旅游出行等服务。
地方行动与政策成效分开记录
-/
def check_cb17a89e187d_32 : Rule :=
  ⟨"本市", ["推行"], "“营口惠才卡”制度，为符合规定条件的高层次人才发放“营口惠才卡”，为持卡人才提供政策代办、户籍办理、市场主体登记、金融服务、旅游出行等服务"⟩
theorem rule_cb17a89e187d_32 (e : Evidence) (f : String → Fact) :
    ((review check_cb17a89e187d_32 e).1 = .recorded ↔
      check_cb17a89e187d_32.verbs ≠ [] ∧ e.scope check_cb17a89e187d_32.context = .yes ∧
      e.sameSubject check_cb17a89e187d_32.subject = .yes ∧
      ∀ v ∈ check_cb17a89e187d_32.verbs, e.measure v check_cb17a89e187d_32.subject = .yes) ∧
    review check_cb17a89e187d_32 {e with outcome := f} = ((review check_cb17a89e187d_32 e).1, f check_cb17a89e187d_32.subject) :=
  ⟨recorded_iff check_cb17a89e187d_32 e, outcome_independent check_cb17a89e187d_32 e f⟩
example : tests check_cb17a89e187d_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第十一条（节选）　建立市、县（市）区、乡镇（街道）、村四级网格化管理制度，强化各级大气污染防治责任制的落实。
地方行动与政策成效分开记录
-/
def check_326ad5b7b7fa_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市、县（市）区、乡镇（街道）、村四级网格化管理制度，强化各级大气污染防治责任制的落实"⟩
theorem rule_326ad5b7b7fa_11 (e : Evidence) (f : String → Fact) :
    ((review check_326ad5b7b7fa_11 e).1 = .recorded ↔
      check_326ad5b7b7fa_11.verbs ≠ [] ∧ e.scope check_326ad5b7b7fa_11.context = .yes ∧
      e.sameSubject check_326ad5b7b7fa_11.subject = .yes ∧
      ∀ v ∈ check_326ad5b7b7fa_11.verbs, e.measure v check_326ad5b7b7fa_11.subject = .yes) ∧
    review check_326ad5b7b7fa_11 {e with outcome := f} = ((review check_326ad5b7b7fa_11 e).1, f check_326ad5b7b7fa_11.subject) :=
  ⟨recorded_iff check_326ad5b7b7fa_11 e, outcome_independent check_326ad5b7b7fa_11 e f⟩
example : tests check_326ad5b7b7fa_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第五条（节选）　健全市、县（市）区、乡（镇）、村四级河长责任体系，分级分段组织领导本行政区内河流水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，建立并落实河长会议、信息共享、信息报送、工作督察、考核问责和激励、验收等工作制度。
地方行动与政策成效分开记录
-/
def check_9fe317f3f6e9_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "市、县（市）区、乡（镇）、村四级河长责任体系，分级分段组织领导本行政区内河流水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，建立并落实河长会议、信息共享、信息报送、工作督察、考核问责和激励、验收等工作制度"⟩
theorem rule_9fe317f3f6e9_5 (e : Evidence) (f : String → Fact) :
    ((review check_9fe317f3f6e9_5 e).1 = .recorded ↔
      check_9fe317f3f6e9_5.verbs ≠ [] ∧ e.scope check_9fe317f3f6e9_5.context = .yes ∧
      e.sameSubject check_9fe317f3f6e9_5.subject = .yes ∧
      ∀ v ∈ check_9fe317f3f6e9_5.verbs, e.measure v check_9fe317f3f6e9_5.subject = .yes) ∧
    review check_9fe317f3f6e9_5 {e with outcome := f} = ((review check_9fe317f3f6e9_5 e).1, f check_9fe317f3f6e9_5.subject) :=
  ⟨recorded_iff check_9fe317f3f6e9_5 e, outcome_independent check_9fe317f3f6e9_5 e f⟩
example : tests check_9fe317f3f6e9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四十二条（节选）　加强河道治理与修复，鼓励采用技术措施开展生态治理，培育水生植物，恢复河流的自我净化功能，促进水生态修复，提升水环境承载力。
地方行动与政策成效分开记录
-/
def check_9fe317f3f6e9_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "河道治理与修复，鼓励采用技术措施开展生态治理，培育水生植物，恢复河流的自我净化功能，促进水生态修复，提升水环境承载力"⟩
theorem rule_9fe317f3f6e9_42 (e : Evidence) (f : String → Fact) :
    ((review check_9fe317f3f6e9_42 e).1 = .recorded ↔
      check_9fe317f3f6e9_42.verbs ≠ [] ∧ e.scope check_9fe317f3f6e9_42.context = .yes ∧
      e.sameSubject check_9fe317f3f6e9_42.subject = .yes ∧
      ∀ v ∈ check_9fe317f3f6e9_42.verbs, e.measure v check_9fe317f3f6e9_42.subject = .yes) ∧
    review check_9fe317f3f6e9_42 {e with outcome := f} = ((review check_9fe317f3f6e9_42 e).1, f check_9fe317f3f6e9_42.subject) :=
  ⟨recorded_iff check_9fe317f3f6e9_42 e, outcome_independent check_9fe317f3f6e9_42 e f⟩
example : tests check_9fe317f3f6e9_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
