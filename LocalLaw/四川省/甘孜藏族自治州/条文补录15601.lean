import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十条（节选）　建立传统村落警示和退出名录机制。
地方行动与政策成效分开记录
-/
def check_1a9fd1a0ccfc_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "传统村落警示和退出名录机制"⟩
theorem rule_1a9fd1a0ccfc_30 (e : Evidence) (f : String → Fact) :
    ((review check_1a9fd1a0ccfc_30 e).1 = .recorded ↔
      check_1a9fd1a0ccfc_30.verbs ≠ [] ∧ e.scope check_1a9fd1a0ccfc_30.context = .yes ∧
      e.sameSubject check_1a9fd1a0ccfc_30.subject = .yes ∧
      ∀ v ∈ check_1a9fd1a0ccfc_30.verbs, e.measure v check_1a9fd1a0ccfc_30.subject = .yes) ∧
    review check_1a9fd1a0ccfc_30 {e with outcome := f} = ((review check_1a9fd1a0ccfc_30 e).1, f check_1a9fd1a0ccfc_30.subject) :=
  ⟨recorded_iff check_1a9fd1a0ccfc_30 e, outcome_independent check_1a9fd1a0ccfc_30 e f⟩
example : tests check_1a9fd1a0ccfc_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十二条（节选）　鼓励、支持传统村落与周边自然景观、历史文化资源、红色资源进行整合利用，优先安排产业发展项目，将传统村落打造成乡村体验、文化创意、红色旅游等产业基地，搭建传统村落文化消费、传播体验交流平台，促进村（居）民就业，增加村（居）民收入。
同一事项的两项地方行动记录
-/
def check_1a9fd1a0ccfc_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "传统村落与周边自然景观、历史文化资源、红色资源进行整合利用，优先安排产业发展项目，将传统村落打造成乡村体验、文化创意、红色旅游等产业基地，搭建传统村落文化消费、传播体验交流平台，促进村（居）民就业，增加村（居）民收入"⟩
theorem rule_1a9fd1a0ccfc_32 (e : Evidence) (f : String → Fact) :
    ((review check_1a9fd1a0ccfc_32 e).1 = .recorded ↔
      check_1a9fd1a0ccfc_32.verbs ≠ [] ∧ e.scope check_1a9fd1a0ccfc_32.context = .yes ∧
      e.sameSubject check_1a9fd1a0ccfc_32.subject = .yes ∧
      ∀ v ∈ check_1a9fd1a0ccfc_32.verbs, e.measure v check_1a9fd1a0ccfc_32.subject = .yes) ∧
    review check_1a9fd1a0ccfc_32 {e with outcome := f} = ((review check_1a9fd1a0ccfc_32 e).1, f check_1a9fd1a0ccfc_32.subject) :=
  ⟨recorded_iff check_1a9fd1a0ccfc_32 e, outcome_independent check_1a9fd1a0ccfc_32 e f⟩
example : tests check_1a9fd1a0ccfc_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第七条（节选）　弘扬长征精神、“两路”精神、抗震救灾精神，弘扬革命文化和社会主义先进文化。
地方行动与政策成效分开记录
-/
def check_dbdef0fec394_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "长征精神、“两路”精神、抗震救灾精神，弘扬革命文化和社会主义先进文化"⟩
theorem rule_dbdef0fec394_7 (e : Evidence) (f : String → Fact) :
    ((review check_dbdef0fec394_7 e).1 = .recorded ↔
      check_dbdef0fec394_7.verbs ≠ [] ∧ e.scope check_dbdef0fec394_7.context = .yes ∧
      e.sameSubject check_dbdef0fec394_7.subject = .yes ∧
      ∀ v ∈ check_dbdef0fec394_7.verbs, e.measure v check_dbdef0fec394_7.subject = .yes) ∧
    review check_dbdef0fec394_7 {e with outcome := f} = ((review check_dbdef0fec394_7 e).1, f check_dbdef0fec394_7.subject) :=
  ⟨recorded_iff check_dbdef0fec394_7 e, outcome_independent check_dbdef0fec394_7 e f⟩
example : tests check_dbdef0fec394_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十五条（节选）　鼓励和支持有条件的地方开展森林草原火灾保险补贴工作，鼓励和支持森林、林木、林地和草原的经营单位和个人参加森林草原火灾保险。
同一事项的两项地方行动记录
-/
def check_e735523eaed2_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "有条件的地方开展森林草原火灾保险补贴工作，鼓励和支持森林、林木、林地和草原的经营单位和个人参加森林草原火灾保险"⟩
theorem rule_e735523eaed2_15 (e : Evidence) (f : String → Fact) :
    ((review check_e735523eaed2_15 e).1 = .recorded ↔
      check_e735523eaed2_15.verbs ≠ [] ∧ e.scope check_e735523eaed2_15.context = .yes ∧
      e.sameSubject check_e735523eaed2_15.subject = .yes ∧
      ∀ v ∈ check_e735523eaed2_15.verbs, e.measure v check_e735523eaed2_15.subject = .yes) ∧
    review check_e735523eaed2_15 {e with outcome := f} = ((review check_e735523eaed2_15 e).1, f check_e735523eaed2_15.subject) :=
  ⟨recorded_iff check_e735523eaed2_15 e, outcome_independent check_e735523eaed2_15 e f⟩
example : tests check_e735523eaed2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十六条（节选）　倡导文明祭祀，推行鲜花祭祀、植树祭祀、网上祭祀等方式，减少森林草原火灾隐患。
地方行动与政策成效分开记录
-/
def check_e735523eaed2_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "文明祭祀，推行鲜花祭祀、植树祭祀、网上祭祀等方式，减少森林草原火灾隐患"⟩
theorem rule_e735523eaed2_26 (e : Evidence) (f : String → Fact) :
    ((review check_e735523eaed2_26 e).1 = .recorded ↔
      check_e735523eaed2_26.verbs ≠ [] ∧ e.scope check_e735523eaed2_26.context = .yes ∧
      e.sameSubject check_e735523eaed2_26.subject = .yes ∧
      ∀ v ∈ check_e735523eaed2_26.verbs, e.measure v check_e735523eaed2_26.subject = .yes) ∧
    review check_e735523eaed2_26 {e with outcome := f} = ((review check_e735523eaed2_26 e).1, f check_e735523eaed2_26.subject) :=
  ⟨recorded_iff check_e735523eaed2_26 e, outcome_independent check_e735523eaed2_26 e f⟩
example : tests check_e735523eaed2_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
