import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第九条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在立法工作中的主导作用，坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
工作措施与目标分列核对
-/
def check_7c8889f3aa24_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在立法工作中的主导作用，坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_7c8889f3aa24_9 (e : Evidence) (f : String → Fact) :
    ((review check_7c8889f3aa24_9 e).1 = .recorded ↔
      check_7c8889f3aa24_9.verbs ≠ [] ∧ e.scope check_7c8889f3aa24_9.context = .yes ∧
      e.sameSubject check_7c8889f3aa24_9.subject = .yes ∧
      ∀ v ∈ check_7c8889f3aa24_9.verbs, e.measure v check_7c8889f3aa24_9.subject = .yes) ∧
    review check_7c8889f3aa24_9 {e with outcome := f} = ((review check_7c8889f3aa24_9 e).1, f check_7c8889f3aa24_9.subject) :=
  ⟨recorded_iff check_7c8889f3aa24_9 e, outcome_independent check_7c8889f3aa24_9 e f⟩
example : tests check_7c8889f3aa24_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十七条（节选）　鼓励资源综合利用企业对生活垃圾中的废弃塑料、玻璃、竹木、织物等低附加值可回收物进行回收处理。
工作措施与目标分列核对
-/
def check_f77949ce1559_27 : Rule :=
  ⟨"", ["鼓励"], "资源综合利用企业对生活垃圾中的废弃塑料、玻璃、竹木、织物等低附加值可回收物进行回收处理"⟩
theorem rule_f77949ce1559_27 (e : Evidence) (f : String → Fact) :
    ((review check_f77949ce1559_27 e).1 = .recorded ↔
      check_f77949ce1559_27.verbs ≠ [] ∧ e.scope check_f77949ce1559_27.context = .yes ∧
      e.sameSubject check_f77949ce1559_27.subject = .yes ∧
      ∀ v ∈ check_f77949ce1559_27.verbs, e.measure v check_f77949ce1559_27.subject = .yes) ∧
    review check_f77949ce1559_27 {e with outcome := f} = ((review check_f77949ce1559_27 e).1, f check_f77949ce1559_27.subject) :=
  ⟨recorded_iff check_f77949ce1559_27 e, outcome_independent check_f77949ce1559_27 e f⟩
example : tests check_f77949ce1559_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第六条（节选）　本市建立市、县两级红色资源保护传承联席会议机制，协调、指导、推动红色资源保护、管理、传承和利用等工作，研究决定红色资源的保护、管理、传承和利用政策等重大事项。
工作措施与目标分列核对
-/
def check_07b05795941d_6 : Rule :=
  ⟨"本市", ["建立"], "市、县两级红色资源保护传承联席会议机制，协调、指导、推动红色资源保护、管理、传承和利用等工作，研究决定红色资源的保护、管理、传承和利用政策等重大事项"⟩
theorem rule_07b05795941d_6 (e : Evidence) (f : String → Fact) :
    ((review check_07b05795941d_6 e).1 = .recorded ↔
      check_07b05795941d_6.verbs ≠ [] ∧ e.scope check_07b05795941d_6.context = .yes ∧
      e.sameSubject check_07b05795941d_6.subject = .yes ∧
      ∀ v ∈ check_07b05795941d_6.verbs, e.measure v check_07b05795941d_6.subject = .yes) ∧
    review check_07b05795941d_6 {e with outcome := f} = ((review check_07b05795941d_6 e).1, f check_07b05795941d_6.subject) :=
  ⟨recorded_iff check_07b05795941d_6 e, outcome_independent check_07b05795941d_6 e f⟩
example : tests check_07b05795941d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
