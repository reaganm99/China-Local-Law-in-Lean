import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十条（节选）　鼓励和支持渔业生产者应用生态优先的绿色发展技术，推动渔业健康发展。
两项措施逐项核对
-/
def check_15fd050bfd24_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "渔业生产者应用生态优先的绿色发展技术，推动渔业健康发展"⟩
theorem rule_15fd050bfd24_20 (e : Evidence) (f : String → Fact) :
    ((review check_15fd050bfd24_20 e).1 = .recorded ↔
      check_15fd050bfd24_20.verbs ≠ [] ∧ e.scope check_15fd050bfd24_20.context = .yes ∧
      e.sameSubject check_15fd050bfd24_20.subject = .yes ∧
      ∀ v ∈ check_15fd050bfd24_20.verbs, e.measure v check_15fd050bfd24_20.subject = .yes) ∧
    review check_15fd050bfd24_20 {e with outcome := f} = ((review check_15fd050bfd24_20 e).1, f check_15fd050bfd24_20.subject) :=
  ⟨recorded_iff check_15fd050bfd24_20 e, outcome_independent check_15fd050bfd24_20 e f⟩
example : tests check_15fd050bfd24_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第七条（节选）　鼓励支持村（居）民、志愿者，业主委员会、物业服务企业，快递员、外卖配送员等新就业群体和其他社会力量参与网格化服务管理工作。
工作措施与目标分列核对
-/
def check_689f1197be44_7 : Rule :=
  ⟨"", ["鼓励"], "支持村（居）民、志愿者，业主委员会、物业服务企业，快递员、外卖配送员等新就业群体和其他社会力量参与网格化服务管理工作"⟩
theorem rule_689f1197be44_7 (e : Evidence) (f : String → Fact) :
    ((review check_689f1197be44_7 e).1 = .recorded ↔
      check_689f1197be44_7.verbs ≠ [] ∧ e.scope check_689f1197be44_7.context = .yes ∧
      e.sameSubject check_689f1197be44_7.subject = .yes ∧
      ∀ v ∈ check_689f1197be44_7.verbs, e.measure v check_689f1197be44_7.subject = .yes) ∧
    review check_689f1197be44_7 {e with outcome := f} = ((review check_689f1197be44_7 e).1, f check_689f1197be44_7.subject) :=
  ⟨recorded_iff check_689f1197be44_7 e, outcome_independent check_689f1197be44_7 e f⟩
example : tests check_689f1197be44_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十二条（节选）　鼓励和支持公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作。
两项措施逐项核对
-/
def check_26adc26992a1_12 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作"⟩
theorem rule_26adc26992a1_12 (e : Evidence) (f : String → Fact) :
    ((review check_26adc26992a1_12 e).1 = .recorded ↔
      check_26adc26992a1_12.verbs ≠ [] ∧ e.scope check_26adc26992a1_12.context = .yes ∧
      e.sameSubject check_26adc26992a1_12.subject = .yes ∧
      ∀ v ∈ check_26adc26992a1_12.verbs, e.measure v check_26adc26992a1_12.subject = .yes) ∧
    review check_26adc26992a1_12 {e with outcome := f} = ((review check_26adc26992a1_12 e).1, f check_26adc26992a1_12.subject) :=
  ⟨recorded_iff check_26adc26992a1_12 e, outcome_independent check_26adc26992a1_12 e f⟩
example : tests check_26adc26992a1_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第九条（节选）　鼓励支持公民、法人和其他组织参与城中田园的保护建设。
工作措施与目标分列核对
-/
def check_75ff19f9805e_9 : Rule :=
  ⟨"", ["鼓励"], "支持公民、法人和其他组织参与城中田园的保护建设"⟩
theorem rule_75ff19f9805e_9 (e : Evidence) (f : String → Fact) :
    ((review check_75ff19f9805e_9 e).1 = .recorded ↔
      check_75ff19f9805e_9.verbs ≠ [] ∧ e.scope check_75ff19f9805e_9.context = .yes ∧
      e.sameSubject check_75ff19f9805e_9.subject = .yes ∧
      ∀ v ∈ check_75ff19f9805e_9.verbs, e.measure v check_75ff19f9805e_9.subject = .yes) ∧
    review check_75ff19f9805e_9 {e with outcome := f} = ((review check_75ff19f9805e_9 e).1, f check_75ff19f9805e_9.subject) :=
  ⟨recorded_iff check_75ff19f9805e_9 e, outcome_independent check_75ff19f9805e_9 e f⟩
example : tests check_75ff19f9805e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十二条（节选）　支持开展野生鸟类保护国内国际交流与合作。
工作措施与目标分列核对
-/
def check_5ae52315fb27_12 : Rule :=
  ⟨"", ["支持"], "开展野生鸟类保护国内国际交流与合作"⟩
theorem rule_5ae52315fb27_12 (e : Evidence) (f : String → Fact) :
    ((review check_5ae52315fb27_12 e).1 = .recorded ↔
      check_5ae52315fb27_12.verbs ≠ [] ∧ e.scope check_5ae52315fb27_12.context = .yes ∧
      e.sameSubject check_5ae52315fb27_12.subject = .yes ∧
      ∀ v ∈ check_5ae52315fb27_12.verbs, e.measure v check_5ae52315fb27_12.subject = .yes) ∧
    review check_5ae52315fb27_12 {e with outcome := f} = ((review check_5ae52315fb27_12 e).1, f check_5ae52315fb27_12.subject) :=
  ⟨recorded_iff check_5ae52315fb27_12 e, outcome_independent check_5ae52315fb27_12 e f⟩
example : tests check_5ae52315fb27_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第八条（节选）　鼓励、支持依法开展非物质文化遗产的国内外合作与交流，扩大非物质文化遗产的影响力。
两项措施逐项核对
-/
def check_1e943acc02a0_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "依法开展非物质文化遗产的国内外合作与交流，扩大非物质文化遗产的影响力"⟩
theorem rule_1e943acc02a0_8 (e : Evidence) (f : String → Fact) :
    ((review check_1e943acc02a0_8 e).1 = .recorded ↔
      check_1e943acc02a0_8.verbs ≠ [] ∧ e.scope check_1e943acc02a0_8.context = .yes ∧
      e.sameSubject check_1e943acc02a0_8.subject = .yes ∧
      ∀ v ∈ check_1e943acc02a0_8.verbs, e.measure v check_1e943acc02a0_8.subject = .yes) ∧
    review check_1e943acc02a0_8 {e with outcome := f} = ((review check_1e943acc02a0_8 e).1, f check_1e943acc02a0_8.subject) :=
  ⟨recorded_iff check_1e943acc02a0_8 e, outcome_independent check_1e943acc02a0_8 e f⟩
example : tests check_1e943acc02a0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十五条（节选）　鼓励和支持学校以开设特色课程、课外活动，传承和弘扬优秀的民族民间传统文化。
两项措施逐项核对
-/
def check_1e943acc02a0_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "学校以开设特色课程、课外活动，传承和弘扬优秀的民族民间传统文化"⟩
theorem rule_1e943acc02a0_25 (e : Evidence) (f : String → Fact) :
    ((review check_1e943acc02a0_25 e).1 = .recorded ↔
      check_1e943acc02a0_25.verbs ≠ [] ∧ e.scope check_1e943acc02a0_25.context = .yes ∧
      e.sameSubject check_1e943acc02a0_25.subject = .yes ∧
      ∀ v ∈ check_1e943acc02a0_25.verbs, e.measure v check_1e943acc02a0_25.subject = .yes) ∧
    review check_1e943acc02a0_25 {e with outcome := f} = ((review check_1e943acc02a0_25 e).1, f check_1e943acc02a0_25.subject) :=
  ⟨recorded_iff check_1e943acc02a0_25 e, outcome_independent check_1e943acc02a0_25 e f⟩
example : tests check_1e943acc02a0_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
