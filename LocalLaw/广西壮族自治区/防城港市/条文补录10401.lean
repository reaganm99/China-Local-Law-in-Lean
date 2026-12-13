import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第二十一条（节选）　市、东兴市人民政府鼓励和支持京族非物质文化遗产代表性项目保护单位、传承人和行业组织开展京族文化民间交流合作，创新合作模式，打造特色文化交流品牌。
两项措施逐项核对
-/
def check_f631fac10cb9_21 : Rule :=
  ⟨"市、东兴市人民政府", ["鼓励", "支持"], "京族非物质文化遗产代表性项目保护单位、传承人和行业组织开展京族文化民间交流合作，创新合作模式，打造特色文化交流品牌"⟩
theorem rule_f631fac10cb9_21 (e : Evidence) (f : String → Fact) :
    ((review check_f631fac10cb9_21 e).1 = .recorded ↔
      check_f631fac10cb9_21.verbs ≠ [] ∧ e.scope check_f631fac10cb9_21.context = .yes ∧
      e.sameSubject check_f631fac10cb9_21.subject = .yes ∧
      ∀ v ∈ check_f631fac10cb9_21.verbs, e.measure v check_f631fac10cb9_21.subject = .yes) ∧
    review check_f631fac10cb9_21 {e with outcome := f} = ((review check_f631fac10cb9_21 e).1, f check_f631fac10cb9_21.subject) :=
  ⟨recorded_iff check_f631fac10cb9_21 e, outcome_independent check_f631fac10cb9_21 e f⟩
example : tests check_f631fac10cb9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十条（节选）　提倡和鼓励社区居民会议、住宅区业主大会制定维护市容和环境卫生的公约，动员居民、业主积极参加市容和环境卫生治理工作，鼓励市容和环境卫生志愿行为、公益行动，共创整洁、优美、文明的城市环境。
两项措施逐项核对
-/
def check_4ea739918036_10 : Rule :=
  ⟨"", ["提倡", "鼓励"], "社区居民会议、住宅区业主大会制定维护市容和环境卫生的公约，动员居民、业主积极参加市容和环境卫生治理工作，鼓励市容和环境卫生志愿行为、公益行动，共创整洁、优美、文明的城市环境"⟩
theorem rule_4ea739918036_10 (e : Evidence) (f : String → Fact) :
    ((review check_4ea739918036_10 e).1 = .recorded ↔
      check_4ea739918036_10.verbs ≠ [] ∧ e.scope check_4ea739918036_10.context = .yes ∧
      e.sameSubject check_4ea739918036_10.subject = .yes ∧
      ∀ v ∈ check_4ea739918036_10.verbs, e.measure v check_4ea739918036_10.subject = .yes) ∧
    review check_4ea739918036_10 {e with outcome := f} = ((review check_4ea739918036_10 e).1, f check_4ea739918036_10.subject) :=
  ⟨recorded_iff check_4ea739918036_10 e, outcome_independent check_4ea739918036_10 e f⟩
example : tests check_4ea739918036_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第七十一条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_738e59bdae18_71 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_738e59bdae18_71 (e : Evidence) (f : String → Fact) :
    ((review check_738e59bdae18_71 e).1 = .recorded ↔
      check_738e59bdae18_71.verbs ≠ [] ∧ e.scope check_738e59bdae18_71.context = .yes ∧
      e.sameSubject check_738e59bdae18_71.subject = .yes ∧
      ∀ v ∈ check_738e59bdae18_71.verbs, e.measure v check_738e59bdae18_71.subject = .yes) ∧
    review check_738e59bdae18_71 {e with outcome := f} = ((review check_738e59bdae18_71 e).1, f check_738e59bdae18_71.subject) :=
  ⟨recorded_iff check_738e59bdae18_71 e, outcome_independent check_738e59bdae18_71 e f⟩
example : tests check_738e59bdae18_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
