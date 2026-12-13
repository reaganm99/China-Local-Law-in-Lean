import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第八条（节选）　鼓励和支持依法开展非物质文化遗产的国内外合作与交流，扩大非物质文化遗产的影响力。
两项措施逐项核对
-/
def check_5ec0b2def8e8_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "依法开展非物质文化遗产的国内外合作与交流，扩大非物质文化遗产的影响力"⟩
theorem rule_5ec0b2def8e8_8 (e : Evidence) (f : String → Fact) :
    ((review check_5ec0b2def8e8_8 e).1 = .recorded ↔
      check_5ec0b2def8e8_8.verbs ≠ [] ∧ e.scope check_5ec0b2def8e8_8.context = .yes ∧
      e.sameSubject check_5ec0b2def8e8_8.subject = .yes ∧
      ∀ v ∈ check_5ec0b2def8e8_8.verbs, e.measure v check_5ec0b2def8e8_8.subject = .yes) ∧
    review check_5ec0b2def8e8_8 {e with outcome := f} = ((review check_5ec0b2def8e8_8 e).1, f check_5ec0b2def8e8_8.subject) :=
  ⟨recorded_iff check_5ec0b2def8e8_8 e, outcome_independent check_5ec0b2def8e8_8 e f⟩
example : tests check_5ec0b2def8e8_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十四条（节选）　鼓励和支持学校开设非物质文化遗产特色课程，传承和弘扬优秀传统文化。
两项措施逐项核对
-/
def check_5ec0b2def8e8_24 : Rule :=
  ⟨"", ["鼓励", "支持"], "学校开设非物质文化遗产特色课程，传承和弘扬优秀传统文化"⟩
theorem rule_5ec0b2def8e8_24 (e : Evidence) (f : String → Fact) :
    ((review check_5ec0b2def8e8_24 e).1 = .recorded ↔
      check_5ec0b2def8e8_24.verbs ≠ [] ∧ e.scope check_5ec0b2def8e8_24.context = .yes ∧
      e.sameSubject check_5ec0b2def8e8_24.subject = .yes ∧
      ∀ v ∈ check_5ec0b2def8e8_24.verbs, e.measure v check_5ec0b2def8e8_24.subject = .yes) ∧
    review check_5ec0b2def8e8_24 {e with outcome := f} = ((review check_5ec0b2def8e8_24 e).1, f check_5ec0b2def8e8_24.subject) :=
  ⟨recorded_iff check_5ec0b2def8e8_24 e, outcome_independent check_5ec0b2def8e8_24 e f⟩
example : tests check_5ec0b2def8e8_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十四条（节选）　自治州、县（市）人民政府加强非物质文化遗产交流场所、公共文化设施建设，并保障其正常运行。
工作措施与目标分列核对
-/
def check_5ec0b2def8e8_34 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强"], "非物质文化遗产交流场所、公共文化设施建设，并保障其正常运行"⟩
theorem rule_5ec0b2def8e8_34 (e : Evidence) (f : String → Fact) :
    ((review check_5ec0b2def8e8_34 e).1 = .recorded ↔
      check_5ec0b2def8e8_34.verbs ≠ [] ∧ e.scope check_5ec0b2def8e8_34.context = .yes ∧
      e.sameSubject check_5ec0b2def8e8_34.subject = .yes ∧
      ∀ v ∈ check_5ec0b2def8e8_34.verbs, e.measure v check_5ec0b2def8e8_34.subject = .yes) ∧
    review check_5ec0b2def8e8_34 {e with outcome := f} = ((review check_5ec0b2def8e8_34 e).1, f check_5ec0b2def8e8_34.subject) :=
  ⟨recorded_iff check_5ec0b2def8e8_34 e, outcome_independent check_5ec0b2def8e8_34 e f⟩
example : tests check_5ec0b2def8e8_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
