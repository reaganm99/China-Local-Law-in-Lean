import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三条（节选）　养犬管理遵循政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_6bfb76cfe082_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_6bfb76cfe082_3 (e : Evidence) (f : String → Fact) :
    ((review check_6bfb76cfe082_3 e).1 = .recorded ↔
      check_6bfb76cfe082_3.verbs ≠ [] ∧ e.scope check_6bfb76cfe082_3.context = .yes ∧
      e.sameSubject check_6bfb76cfe082_3.subject = .yes ∧
      ∀ v ∈ check_6bfb76cfe082_3.verbs, e.measure v check_6bfb76cfe082_3.subject = .yes) ∧
    review check_6bfb76cfe082_3 {e with outcome := f} = ((review check_6bfb76cfe082_3 e).1, f check_6bfb76cfe082_3.subject) :=
  ⟨recorded_iff check_6bfb76cfe082_3 e, outcome_independent check_6bfb76cfe082_3 e f⟩
example : tests check_6bfb76cfe082_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三条（节选）　城市市容和环境卫生工作，坚持统一领导、分级管理、公众参与、社会监督相结合的原则，实行依法管理、科学管理、文明管理。
制度和政策行动的记录与成效分核
-/
def check_85481e54e05b_3 : Rule :=
  ⟨"城市市容和环境卫生工作，", ["坚持"], "统一领导、分级管理、公众参与、社会监督相结合的原则，实行依法管理、科学管理、文明管理"⟩
theorem rule_85481e54e05b_3 (e : Evidence) (f : String → Fact) :
    ((review check_85481e54e05b_3 e).1 = .recorded ↔
      check_85481e54e05b_3.verbs ≠ [] ∧ e.scope check_85481e54e05b_3.context = .yes ∧
      e.sameSubject check_85481e54e05b_3.subject = .yes ∧
      ∀ v ∈ check_85481e54e05b_3.verbs, e.measure v check_85481e54e05b_3.subject = .yes) ∧
    review check_85481e54e05b_3 {e with outcome := f} = ((review check_85481e54e05b_3 e).1, f check_85481e54e05b_3.subject) :=
  ⟨recorded_iff check_85481e54e05b_3 e, outcome_independent check_85481e54e05b_3 e f⟩
example : tests check_85481e54e05b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三条（节选）　本市城市更新坚持中国共产党的领导，坚持以人民为中心，坚持落实京津冀协同发展战略定位，坚持历史文化保护和传承，坚持生产、生活、生态合理布局，坚持统筹发展与安全，遵循政府统筹、市场运作，规划引领、分类实施，量力而行、稳妥推进，公益优先、绿色低碳，利益平衡、法治保障，多元共建、共治共享的原则。
制度和政策行动的记录与成效分核
-/
def check_37a0abc9ece6_3 : Rule :=
  ⟨"本市城市更新", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持落实京津冀协同发展战略定位，坚持历史文化保护和传承，坚持生产、生活、生态合理布局，坚持统筹发展与安全，遵循政府统筹、市场运作，规划引领、分类实施，量力而行、稳妥推进，公益优先、绿色低碳，利益平衡、法治保障，多元共建、共治共享的原则"⟩
theorem rule_37a0abc9ece6_3 (e : Evidence) (f : String → Fact) :
    ((review check_37a0abc9ece6_3 e).1 = .recorded ↔
      check_37a0abc9ece6_3.verbs ≠ [] ∧ e.scope check_37a0abc9ece6_3.context = .yes ∧
      e.sameSubject check_37a0abc9ece6_3.subject = .yes ∧
      ∀ v ∈ check_37a0abc9ece6_3.verbs, e.measure v check_37a0abc9ece6_3.subject = .yes) ∧
    review check_37a0abc9ece6_3 {e with outcome := f} = ((review check_37a0abc9ece6_3 e).1, f check_37a0abc9ece6_3.subject) :=
  ⟨recorded_iff check_37a0abc9ece6_3 e, outcome_independent check_37a0abc9ece6_3 e f⟩
example : tests check_37a0abc9ece6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十条（节选）　实施危旧房屋改建的，鼓励依法充分利用地上、地下空间，补充部分城市功能，适度改善居住条件。
制度和政策行动的记录与成效分核
-/
def check_37a0abc9ece6_20 : Rule :=
  ⟨"实施危旧房屋改建的，", ["鼓励"], "依法充分利用地上、地下空间，补充部分城市功能，适度改善居住条件"⟩
theorem rule_37a0abc9ece6_20 (e : Evidence) (f : String → Fact) :
    ((review check_37a0abc9ece6_20 e).1 = .recorded ↔
      check_37a0abc9ece6_20.verbs ≠ [] ∧ e.scope check_37a0abc9ece6_20.context = .yes ∧
      e.sameSubject check_37a0abc9ece6_20.subject = .yes ∧
      ∀ v ∈ check_37a0abc9ece6_20.verbs, e.measure v check_37a0abc9ece6_20.subject = .yes) ∧
    review check_37a0abc9ece6_20 {e with outcome := f} = ((review check_37a0abc9ece6_20 e).1, f check_37a0abc9ece6_20.subject) :=
  ⟨recorded_iff check_37a0abc9ece6_20 e, outcome_independent check_37a0abc9ece6_20 e f⟩
example : tests check_37a0abc9ece6_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十二条（节选）　实施公交优先战略，鼓励发展公共交通，鼓励和支持使用清洁能源的机动车。
制度和政策行动的记录与成效分核
-/
def check_a1c784951de7_32 : Rule :=
  ⟨"实施公交优先战略，", ["鼓励"], "发展公共交通，鼓励和支持使用清洁能源的机动车"⟩
theorem rule_a1c784951de7_32 (e : Evidence) (f : String → Fact) :
    ((review check_a1c784951de7_32 e).1 = .recorded ↔
      check_a1c784951de7_32.verbs ≠ [] ∧ e.scope check_a1c784951de7_32.context = .yes ∧
      e.sameSubject check_a1c784951de7_32.subject = .yes ∧
      ∀ v ∈ check_a1c784951de7_32.verbs, e.measure v check_a1c784951de7_32.subject = .yes) ∧
    review check_a1c784951de7_32 {e with outcome := f} = ((review check_a1c784951de7_32 e).1, f check_a1c784951de7_32.subject) :=
  ⟨recorded_iff check_a1c784951de7_32 e, outcome_independent check_a1c784951de7_32 e f⟩
example : tests check_a1c784951de7_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
