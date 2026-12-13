import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十九条（节选）　城市副中心倡导简约适度、绿色低碳、文明健康的生活理念和消费方式，加强绿色发展教育，建立个人碳账户系统，完善碳普惠机制，推进绿色生活创建。
专门事项的工作原则与地方行动
-/
def check_a6bfe7439702_39 : Rule :=
  ⟨"城市副中心", ["倡导"], "简约适度、绿色低碳、文明健康的生活理念和消费方式，加强绿色发展教育，建立个人碳账户系统，完善碳普惠机制，推进绿色生活创建"⟩
theorem rule_a6bfe7439702_39 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_39 e).1 = .recorded ↔
      check_a6bfe7439702_39.verbs ≠ [] ∧ e.scope check_a6bfe7439702_39.context = .yes ∧
      e.sameSubject check_a6bfe7439702_39.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_39.verbs, e.measure v check_a6bfe7439702_39.subject = .yes) ∧
    review check_a6bfe7439702_39 {e with outcome := f} = ((review check_a6bfe7439702_39 e).1, f check_a6bfe7439702_39.subject) :=
  ⟨recorded_iff check_a6bfe7439702_39 e, outcome_independent check_a6bfe7439702_39 e f⟩
example : tests check_a6bfe7439702_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三条（节选）　本市依法保障适龄儿童、少年享有平等接受义务教育的权利。
专门事项的工作原则与地方行动
-/
def check_92bcc0147d61_3 : Rule :=
  ⟨"本市依法", ["保障"], "适龄儿童、少年享有平等接受义务教育的权利"⟩
theorem rule_92bcc0147d61_3 (e : Evidence) (f : String → Fact) :
    ((review check_92bcc0147d61_3 e).1 = .recorded ↔
      check_92bcc0147d61_3.verbs ≠ [] ∧ e.scope check_92bcc0147d61_3.context = .yes ∧
      e.sameSubject check_92bcc0147d61_3.subject = .yes ∧
      ∀ v ∈ check_92bcc0147d61_3.verbs, e.measure v check_92bcc0147d61_3.subject = .yes) ∧
    review check_92bcc0147d61_3 {e with outcome := f} = ((review check_92bcc0147d61_3 e).1, f check_92bcc0147d61_3.subject) :=
  ⟨recorded_iff check_92bcc0147d61_3 e, outcome_independent check_92bcc0147d61_3 e f⟩
example : tests check_92bcc0147d61_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四条（节选）　本市永定河保护工作接受国家有关部门和海河流域管理机构的统筹指导，加强与天津市、河北省和山西省、内蒙古自治区的协同，处理好上下游、左右岸、干支流关系，落实全流域统一规划、统一治理、统一调度、统一管理要求。
专门事项的工作原则与地方行动
-/
def check_a1d28a3cc3d7_4 : Rule :=
  ⟨"本市永定河保护工作", ["接受"], "国家有关部门和海河流域管理机构的统筹指导，加强与天津市、河北省和山西省、内蒙古自治区的协同，处理好上下游、左右岸、干支流关系，落实全流域统一规划、统一治理、统一调度、统一管理要求"⟩
theorem rule_a1d28a3cc3d7_4 (e : Evidence) (f : String → Fact) :
    ((review check_a1d28a3cc3d7_4 e).1 = .recorded ↔
      check_a1d28a3cc3d7_4.verbs ≠ [] ∧ e.scope check_a1d28a3cc3d7_4.context = .yes ∧
      e.sameSubject check_a1d28a3cc3d7_4.subject = .yes ∧
      ∀ v ∈ check_a1d28a3cc3d7_4.verbs, e.measure v check_a1d28a3cc3d7_4.subject = .yes) ∧
    review check_a1d28a3cc3d7_4 {e with outcome := f} = ((review check_a1d28a3cc3d7_4 e).1, f check_a1d28a3cc3d7_4.subject) :=
  ⟨recorded_iff check_a1d28a3cc3d7_4 e, outcome_independent check_a1d28a3cc3d7_4 e f⟩
example : tests check_a1d28a3cc3d7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
