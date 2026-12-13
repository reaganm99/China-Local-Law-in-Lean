import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第二十八条（节选）　鼓励、引导金融机构提供符合人才科技融合发展需求的金融产品和金融服务，支持金融机构设立人才科技金融特色内设机构。
两项措施逐项核对
-/
def check_c473d4a755b9_28 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构提供符合人才科技融合发展需求的金融产品和金融服务，支持金融机构设立人才科技金融特色内设机构"⟩
theorem rule_c473d4a755b9_28 (e : Evidence) (f : String → Fact) :
    ((review check_c473d4a755b9_28 e).1 = .recorded ↔
      check_c473d4a755b9_28.verbs ≠ [] ∧ e.scope check_c473d4a755b9_28.context = .yes ∧
      e.sameSubject check_c473d4a755b9_28.subject = .yes ∧
      ∀ v ∈ check_c473d4a755b9_28.verbs, e.measure v check_c473d4a755b9_28.subject = .yes) ∧
    review check_c473d4a755b9_28 {e with outcome := f} = ((review check_c473d4a755b9_28 e).1, f check_c473d4a755b9_28.subject) :=
  ⟨recorded_iff check_c473d4a755b9_28 e, outcome_independent check_c473d4a755b9_28 e f⟩
example : tests check_c473d4a755b9_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十四条（节选）　支持居家养老服务机构规模化、连锁化、品牌化经营，支持其健全社区服务网点，发展具有本地特色的居家养老服务，依法加强养老服务商标和品牌保护。
工作措施与目标分列核对
-/
def check_30d928cca349_34 : Rule :=
  ⟨"", ["支持"], "居家养老服务机构规模化、连锁化、品牌化经营，支持其健全社区服务网点，发展具有本地特色的居家养老服务，依法加强养老服务商标和品牌保护"⟩
theorem rule_30d928cca349_34 (e : Evidence) (f : String → Fact) :
    ((review check_30d928cca349_34 e).1 = .recorded ↔
      check_30d928cca349_34.verbs ≠ [] ∧ e.scope check_30d928cca349_34.context = .yes ∧
      e.sameSubject check_30d928cca349_34.subject = .yes ∧
      ∀ v ∈ check_30d928cca349_34.verbs, e.measure v check_30d928cca349_34.subject = .yes) ∧
    review check_30d928cca349_34 {e with outcome := f} = ((review check_30d928cca349_34 e).1, f check_30d928cca349_34.subject) :=
  ⟨recorded_iff check_30d928cca349_34 e, outcome_independent check_30d928cca349_34 e f⟩
example : tests check_30d928cca349_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三条（节选）　倡导绿色智慧管理理念，鼓励采用新技术、新方法提高物业管理和服务水平，推进智慧社区建设。
工作措施与目标分列核对
-/
def check_515ba591fc22_3 : Rule :=
  ⟨"", ["倡导"], "绿色智慧管理理念，鼓励采用新技术、新方法提高物业管理和服务水平，推进智慧社区建设"⟩
theorem rule_515ba591fc22_3 (e : Evidence) (f : String → Fact) :
    ((review check_515ba591fc22_3 e).1 = .recorded ↔
      check_515ba591fc22_3.verbs ≠ [] ∧ e.scope check_515ba591fc22_3.context = .yes ∧
      e.sameSubject check_515ba591fc22_3.subject = .yes ∧
      ∀ v ∈ check_515ba591fc22_3.verbs, e.measure v check_515ba591fc22_3.subject = .yes) ∧
    review check_515ba591fc22_3 {e with outcome := f} = ((review check_515ba591fc22_3 e).1, f check_515ba591fc22_3.subject) :=
  ⟨recorded_iff check_515ba591fc22_3 e, outcome_independent check_515ba591fc22_3 e f⟩
example : tests check_515ba591fc22_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
