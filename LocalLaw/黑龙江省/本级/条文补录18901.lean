import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十条（节选）　常务委员会会议审议法规案，根据需要允许公民旁听。
专门事项的工作原则与地方行动
-/
def check_56ec4f7d4708_60 : Rule :=
  ⟨"常务委员会会议", ["审议"], "法规案，根据需要允许公民旁听"⟩
theorem rule_56ec4f7d4708_60 (e : Evidence) (f : String → Fact) :
    ((review check_56ec4f7d4708_60 e).1 = .recorded ↔
      check_56ec4f7d4708_60.verbs ≠ [] ∧ e.scope check_56ec4f7d4708_60.context = .yes ∧
      e.sameSubject check_56ec4f7d4708_60.subject = .yes ∧
      ∀ v ∈ check_56ec4f7d4708_60.verbs, e.measure v check_56ec4f7d4708_60.subject = .yes) ∧
    review check_56ec4f7d4708_60 {e with outcome := f} = ((review check_56ec4f7d4708_60 e).1, f check_56ec4f7d4708_60.subject) :=
  ⟨recorded_iff check_56ec4f7d4708_60 e, outcome_independent check_56ec4f7d4708_60 e f⟩
example : tests check_56ec4f7d4708_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第八条（节选）　会议为旁听人员提供有关会议材料。
专门事项的工作原则与地方行动
-/
def check_1dfa7aa0849b_8 : Rule :=
  ⟨"会议为旁听人员", ["提供"], "有关会议材料"⟩
theorem rule_1dfa7aa0849b_8 (e : Evidence) (f : String → Fact) :
    ((review check_1dfa7aa0849b_8 e).1 = .recorded ↔
      check_1dfa7aa0849b_8.verbs ≠ [] ∧ e.scope check_1dfa7aa0849b_8.context = .yes ∧
      e.sameSubject check_1dfa7aa0849b_8.subject = .yes ∧
      ∀ v ∈ check_1dfa7aa0849b_8.verbs, e.measure v check_1dfa7aa0849b_8.subject = .yes) ∧
    review check_1dfa7aa0849b_8 {e with outcome := f} = ((review check_1dfa7aa0849b_8 e).1, f check_1dfa7aa0849b_8.subject) :=
  ⟨recorded_iff check_1dfa7aa0849b_8 e, outcome_independent check_1dfa7aa0849b_8 e f⟩
example : tests check_1dfa7aa0849b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本办法等有关法律、法规的规定。
专门事项的工作原则与地方行动
-/
def check_4c1bc09cc0a7_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本办法等有关法律、法规的规定"⟩
theorem rule_4c1bc09cc0a7_2 (e : Evidence) (f : String → Fact) :
    ((review check_4c1bc09cc0a7_2 e).1 = .recorded ↔
      check_4c1bc09cc0a7_2.verbs ≠ [] ∧ e.scope check_4c1bc09cc0a7_2.context = .yes ∧
      e.sameSubject check_4c1bc09cc0a7_2.subject = .yes ∧
      ∀ v ∈ check_4c1bc09cc0a7_2.verbs, e.measure v check_4c1bc09cc0a7_2.subject = .yes) ∧
    review check_4c1bc09cc0a7_2 {e with outcome := f} = ((review check_4c1bc09cc0a7_2 e).1, f check_4c1bc09cc0a7_2.subject) :=
  ⟨recorded_iff check_4c1bc09cc0a7_2 e, outcome_independent check_4c1bc09cc0a7_2 e f⟩
example : tests check_4c1bc09cc0a7_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
