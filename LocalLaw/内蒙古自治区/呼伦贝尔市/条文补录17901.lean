import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第十条（节选）　保护区设立森林公安部门，依法维护保护区内的治安秩序，查处破坏保护区的违法犯罪案件。
制度和政策行动的记录与成效分核
-/
def check_f3c4a32e9515_10 : Rule :=
  ⟨"保护区", ["设立"], "森林公安部门，依法维护保护区内的治安秩序，查处破坏保护区的违法犯罪案件"⟩
theorem rule_f3c4a32e9515_10 (e : Evidence) (f : String → Fact) :
    ((review check_f3c4a32e9515_10 e).1 = .recorded ↔
      check_f3c4a32e9515_10.verbs ≠ [] ∧ e.scope check_f3c4a32e9515_10.context = .yes ∧
      e.sameSubject check_f3c4a32e9515_10.subject = .yes ∧
      ∀ v ∈ check_f3c4a32e9515_10.verbs, e.measure v check_f3c4a32e9515_10.subject = .yes) ∧
    review check_f3c4a32e9515_10 {e with outcome := f} = ((review check_f3c4a32e9515_10 e).1, f check_f3c4a32e9515_10.subject) :=
  ⟨recorded_iff check_f3c4a32e9515_10 e, outcome_independent check_f3c4a32e9515_10 e f⟩
example : tests check_f3c4a32e9515_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三条（节选）　城市市容和环境卫生管理实行统一领导、分级管理、部门配合、公众参与、社会监督相结合的原则，实现法治化、科学化、规范化、便民化管理。
制度和政策行动的记录与成效分核
-/
def check_9b3e344dd748_3 : Rule :=
  ⟨"城市市容和环境卫生管理", ["实行"], "统一领导、分级管理、部门配合、公众参与、社会监督相结合的原则，实现法治化、科学化、规范化、便民化管理"⟩
theorem rule_9b3e344dd748_3 (e : Evidence) (f : String → Fact) :
    ((review check_9b3e344dd748_3 e).1 = .recorded ↔
      check_9b3e344dd748_3.verbs ≠ [] ∧ e.scope check_9b3e344dd748_3.context = .yes ∧
      e.sameSubject check_9b3e344dd748_3.subject = .yes ∧
      ∀ v ∈ check_9b3e344dd748_3.verbs, e.measure v check_9b3e344dd748_3.subject = .yes) ∧
    review check_9b3e344dd748_3 {e with outcome := f} = ((review check_9b3e344dd748_3 e).1, f check_9b3e344dd748_3.subject) :=
  ⟨recorded_iff check_9b3e344dd748_3 e, outcome_independent check_9b3e344dd748_3 e f⟩
example : tests check_9b3e344dd748_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三条（节选）　城镇绿化工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持生态优先、绿色发展、政府主导、公众参与、科学规划、因地制宜的原则，注重文化、生态、景观协调一致，体现地方风貌特色。
制度和政策行动的记录与成效分核
-/
def check_716b915a4f5e_3 : Rule :=
  ⟨"城镇绿化工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持生态优先、绿色发展、政府主导、公众参与、科学规划、因地制宜的原则，注重文化、生态、景观协调一致，体现地方风貌特色"⟩
theorem rule_716b915a4f5e_3 (e : Evidence) (f : String → Fact) :
    ((review check_716b915a4f5e_3 e).1 = .recorded ↔
      check_716b915a4f5e_3.verbs ≠ [] ∧ e.scope check_716b915a4f5e_3.context = .yes ∧
      e.sameSubject check_716b915a4f5e_3.subject = .yes ∧
      ∀ v ∈ check_716b915a4f5e_3.verbs, e.measure v check_716b915a4f5e_3.subject = .yes) ∧
    review check_716b915a4f5e_3 {e with outcome := f} = ((review check_716b915a4f5e_3 e).1, f check_716b915a4f5e_3.subject) :=
  ⟨recorded_iff check_716b915a4f5e_3 e, outcome_independent check_716b915a4f5e_3 e f⟩
example : tests check_716b915a4f5e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三条（节选）　防治大气污染坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持规划先行、预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，建立政府主导、部门监管、企业尽责、社会监督的综合治理工作机制。
制度和政策行动的记录与成效分核
-/
def check_41f11edd2e60_3 : Rule :=
  ⟨"防治大气污染", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持规划先行、预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，建立政府主导、部门监管、企业尽责、社会监督的综合治理工作机制"⟩
theorem rule_41f11edd2e60_3 (e : Evidence) (f : String → Fact) :
    ((review check_41f11edd2e60_3 e).1 = .recorded ↔
      check_41f11edd2e60_3.verbs ≠ [] ∧ e.scope check_41f11edd2e60_3.context = .yes ∧
      e.sameSubject check_41f11edd2e60_3.subject = .yes ∧
      ∀ v ∈ check_41f11edd2e60_3.verbs, e.measure v check_41f11edd2e60_3.subject = .yes) ∧
    review check_41f11edd2e60_3 {e with outcome := f} = ((review check_41f11edd2e60_3 e).1, f check_41f11edd2e60_3.subject) :=
  ⟨recorded_iff check_41f11edd2e60_3 e, outcome_independent check_41f11edd2e60_3 e f⟩
example : tests check_41f11edd2e60_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十五条（节选）　文明用餐，推行使用公勺、公筷，不劝酒，不酗酒；
制度和政策行动的记录与成效分核
-/
def check_f609c299a580_15 : Rule :=
  ⟨"文明用餐，", ["推行"], "使用公勺、公筷，不劝酒，不酗酒"⟩
theorem rule_f609c299a580_15 (e : Evidence) (f : String → Fact) :
    ((review check_f609c299a580_15 e).1 = .recorded ↔
      check_f609c299a580_15.verbs ≠ [] ∧ e.scope check_f609c299a580_15.context = .yes ∧
      e.sameSubject check_f609c299a580_15.subject = .yes ∧
      ∀ v ∈ check_f609c299a580_15.verbs, e.measure v check_f609c299a580_15.subject = .yes) ∧
    review check_f609c299a580_15 {e with outcome := f} = ((review check_f609c299a580_15 e).1, f check_f609c299a580_15.subject) :=
  ⟨recorded_iff check_f609c299a580_15 e, outcome_independent check_f609c299a580_15 e f⟩
example : tests check_f609c299a580_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
