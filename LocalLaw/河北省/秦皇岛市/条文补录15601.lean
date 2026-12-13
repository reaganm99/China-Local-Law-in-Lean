import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十二条（节选）　本市重点建设滨海旅游带和长城文化旅游带。
地方行动与政策成效分开记录
-/
def check_c2c9a1e27bee_12 : Rule :=
  ⟨"本市重点", ["建设"], "滨海旅游带和长城文化旅游带"⟩
theorem rule_c2c9a1e27bee_12 (e : Evidence) (f : String → Fact) :
    ((review check_c2c9a1e27bee_12 e).1 = .recorded ↔
      check_c2c9a1e27bee_12.verbs ≠ [] ∧ e.scope check_c2c9a1e27bee_12.context = .yes ∧
      e.sameSubject check_c2c9a1e27bee_12.subject = .yes ∧
      ∀ v ∈ check_c2c9a1e27bee_12.verbs, e.measure v check_c2c9a1e27bee_12.subject = .yes) ∧
    review check_c2c9a1e27bee_12 {e with outcome := f} = ((review check_c2c9a1e27bee_12 e).1, f check_c2c9a1e27bee_12.subject) :=
  ⟨recorded_iff check_c2c9a1e27bee_12 e, outcome_independent check_c2c9a1e27bee_12 e f⟩
example : tests check_c2c9a1e27bee_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十六条（节选）　本市坚持以城定港，优化秦皇岛港功能布局，调整港口功能结构，推动港口转型升级，支持建设国际知名旅游港，拓展休闲度假、文化交流、国际商务等功能，支持旅游企业参与国际服务贸易合作与竞争。
地方行动与政策成效分开记录
-/
def check_c2c9a1e27bee_46 : Rule :=
  ⟨"本市", ["坚持"], "以城定港，优化秦皇岛港功能布局，调整港口功能结构，推动港口转型升级，支持建设国际知名旅游港，拓展休闲度假、文化交流、国际商务等功能，支持旅游企业参与国际服务贸易合作与竞争"⟩
theorem rule_c2c9a1e27bee_46 (e : Evidence) (f : String → Fact) :
    ((review check_c2c9a1e27bee_46 e).1 = .recorded ↔
      check_c2c9a1e27bee_46.verbs ≠ [] ∧ e.scope check_c2c9a1e27bee_46.context = .yes ∧
      e.sameSubject check_c2c9a1e27bee_46.subject = .yes ∧
      ∀ v ∈ check_c2c9a1e27bee_46.verbs, e.measure v check_c2c9a1e27bee_46.subject = .yes) ∧
    review check_c2c9a1e27bee_46 {e with outcome := f} = ((review check_c2c9a1e27bee_46 e).1, f check_c2c9a1e27bee_46.subject) :=
  ⟨recorded_iff check_c2c9a1e27bee_46 e, outcome_independent check_c2c9a1e27bee_46 e f⟩
example : tests check_c2c9a1e27bee_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十六条（节选）　本市鼓励各类经营主体参与国际一流旅游城市宣传推广，充分发挥本土先进模范、专家学者、技艺大师、媒体达人等名人示范效应，倡导社会大众积极参与对外宣传推介，讲好“秦皇岛故事”。
地方行动与政策成效分开记录
-/
def check_c2c9a1e27bee_56 : Rule :=
  ⟨"本市", ["鼓励"], "各类经营主体参与国际一流旅游城市宣传推广，充分发挥本土先进模范、专家学者、技艺大师、媒体达人等名人示范效应，倡导社会大众积极参与对外宣传推介，讲好“秦皇岛故事”"⟩
theorem rule_c2c9a1e27bee_56 (e : Evidence) (f : String → Fact) :
    ((review check_c2c9a1e27bee_56 e).1 = .recorded ↔
      check_c2c9a1e27bee_56.verbs ≠ [] ∧ e.scope check_c2c9a1e27bee_56.context = .yes ∧
      e.sameSubject check_c2c9a1e27bee_56.subject = .yes ∧
      ∀ v ∈ check_c2c9a1e27bee_56.verbs, e.measure v check_c2c9a1e27bee_56.subject = .yes) ∧
    review check_c2c9a1e27bee_56 {e with outcome := f} = ((review check_c2c9a1e27bee_56 e).1, f check_c2c9a1e27bee_56.subject) :=
  ⟨recorded_iff check_c2c9a1e27bee_56 e, outcome_independent check_c2c9a1e27bee_56 e f⟩
example : tests check_c2c9a1e27bee_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十一条（节选）　开展娱乐、健身、宣传、经营等活动，合理选择场地、设备和时间，遵守噪声污染防治法律法规有关规定；
地方行动与政策成效分开记录
-/
def check_c340d8a07de7_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "娱乐、健身、宣传、经营等活动，合理选择场地、设备和时间，遵守噪声污染防治法律法规有关规定"⟩
theorem rule_c340d8a07de7_11 (e : Evidence) (f : String → Fact) :
    ((review check_c340d8a07de7_11 e).1 = .recorded ↔
      check_c340d8a07de7_11.verbs ≠ [] ∧ e.scope check_c340d8a07de7_11.context = .yes ∧
      e.sameSubject check_c340d8a07de7_11.subject = .yes ∧
      ∀ v ∈ check_c340d8a07de7_11.verbs, e.measure v check_c340d8a07de7_11.subject = .yes) ∧
    review check_c340d8a07de7_11 {e with outcome := f} = ((review check_c340d8a07de7_11 e).1, f check_c340d8a07de7_11.subject) :=
  ⟨recorded_iff check_c340d8a07de7_11 e, outcome_independent check_c340d8a07de7_11 e f⟩
example : tests check_c340d8a07de7_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十二条（节选）　鼓励和支持葡萄酒文化发展，加强对“中国第一瓶（赤霞珠）干红葡萄酒生产旧址”“中国第一瓶（赤霞珠）干红葡萄酒生产工艺”等文化遗产的保护、挖掘、整理，传播葡萄酒文化，推进葡萄酒文化与产区保护的融合发展。
同一事项的两项地方行动记录
-/
def check_f0eaa9326ff2_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "葡萄酒文化发展，加强对“中国第一瓶（赤霞珠）干红葡萄酒生产旧址”“中国第一瓶（赤霞珠）干红葡萄酒生产工艺”等文化遗产的保护、挖掘、整理，传播葡萄酒文化，推进葡萄酒文化与产区保护的融合发展"⟩
theorem rule_f0eaa9326ff2_22 (e : Evidence) (f : String → Fact) :
    ((review check_f0eaa9326ff2_22 e).1 = .recorded ↔
      check_f0eaa9326ff2_22.verbs ≠ [] ∧ e.scope check_f0eaa9326ff2_22.context = .yes ∧
      e.sameSubject check_f0eaa9326ff2_22.subject = .yes ∧
      ∀ v ∈ check_f0eaa9326ff2_22.verbs, e.measure v check_f0eaa9326ff2_22.subject = .yes) ∧
    review check_f0eaa9326ff2_22 {e with outcome := f} = ((review check_f0eaa9326ff2_22 e).1, f check_f0eaa9326ff2_22.subject) :=
  ⟨recorded_iff check_f0eaa9326ff2_22 e, outcome_independent check_f0eaa9326ff2_22 e f⟩
example : tests check_f0eaa9326ff2_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
