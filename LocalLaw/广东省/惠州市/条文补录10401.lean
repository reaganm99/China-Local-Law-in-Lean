import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第九条（节选）　市人民代表大会及其常务委员会发挥在立法工作中的主导作用，加强对本市立法工作的组织协调。
工作措施与目标分列核对
-/
def check_7ec086671e9d_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["发挥"], "在立法工作中的主导作用，加强对本市立法工作的组织协调"⟩
theorem rule_7ec086671e9d_9 (e : Evidence) (f : String → Fact) :
    ((review check_7ec086671e9d_9 e).1 = .recorded ↔
      check_7ec086671e9d_9.verbs ≠ [] ∧ e.scope check_7ec086671e9d_9.context = .yes ∧
      e.sameSubject check_7ec086671e9d_9.subject = .yes ∧
      ∀ v ∈ check_7ec086671e9d_9.verbs, e.measure v check_7ec086671e9d_9.subject = .yes) ∧
    review check_7ec086671e9d_9 {e with outcome := f} = ((review check_7ec086671e9d_9 e).1, f check_7ec086671e9d_9.subject) :=
  ⟨recorded_iff check_7ec086671e9d_9 e, outcome_independent check_7ec086671e9d_9 e f⟩
example : tests check_7ec086671e9d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第五十二条（节选）　常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_7ec086671e9d_52 : Rule :=
  ⟨"常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_7ec086671e9d_52 (e : Evidence) (f : String → Fact) :
    ((review check_7ec086671e9d_52 e).1 = .recorded ↔
      check_7ec086671e9d_52.verbs ≠ [] ∧ e.scope check_7ec086671e9d_52.context = .yes ∧
      e.sameSubject check_7ec086671e9d_52.subject = .yes ∧
      ∀ v ∈ check_7ec086671e9d_52.verbs, e.measure v check_7ec086671e9d_52.subject = .yes) ∧
    review check_7ec086671e9d_52 {e with outcome := f} = ((review check_7ec086671e9d_52 e).1, f check_7ec086671e9d_52.subject) :=
  ⟨recorded_iff check_7ec086671e9d_52 e, outcome_independent check_7ec086671e9d_52 e f⟩
example : tests check_7ec086671e9d_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门建立不文明行为投诉、举报、查处制度，公布投诉举报电话、信箱、电子邮箱、网络平台、政务服务热线等。
工作措施与目标分列核对
-/
def check_43dc1652ebf3_24 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", ["建立"], "不文明行为投诉、举报、查处制度，公布投诉举报电话、信箱、电子邮箱、网络平台、政务服务热线等"⟩
theorem rule_43dc1652ebf3_24 (e : Evidence) (f : String → Fact) :
    ((review check_43dc1652ebf3_24 e).1 = .recorded ↔
      check_43dc1652ebf3_24.verbs ≠ [] ∧ e.scope check_43dc1652ebf3_24.context = .yes ∧
      e.sameSubject check_43dc1652ebf3_24.subject = .yes ∧
      ∀ v ∈ check_43dc1652ebf3_24.verbs, e.measure v check_43dc1652ebf3_24.subject = .yes) ∧
    review check_43dc1652ebf3_24 {e with outcome := f} = ((review check_43dc1652ebf3_24 e).1, f check_43dc1652ebf3_24.subject) :=
  ⟨recorded_iff check_43dc1652ebf3_24 e, outcome_independent check_43dc1652ebf3_24 e f⟩
example : tests check_43dc1652ebf3_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第十二条（节选）　市、县（区）人民政府应当引导支持农业生产经营者综合利用秸秆，并将秸秆利用的技术、设备、项目纳入财政资金扶持范围。
工作措施与目标分列核对
-/
def check_7d65edd5e64d_12 : Rule :=
  ⟨"市、县（区）人民政府应当", ["引导"], "支持农业生产经营者综合利用秸秆，并将秸秆利用的技术、设备、项目纳入财政资金扶持范围"⟩
theorem rule_7d65edd5e64d_12 (e : Evidence) (f : String → Fact) :
    ((review check_7d65edd5e64d_12 e).1 = .recorded ↔
      check_7d65edd5e64d_12.verbs ≠ [] ∧ e.scope check_7d65edd5e64d_12.context = .yes ∧
      e.sameSubject check_7d65edd5e64d_12.subject = .yes ∧
      ∀ v ∈ check_7d65edd5e64d_12.verbs, e.measure v check_7d65edd5e64d_12.subject = .yes) ∧
    review check_7d65edd5e64d_12 {e with outcome := f} = ((review check_7d65edd5e64d_12 e).1, f check_7d65edd5e64d_12.subject) :=
  ⟨recorded_iff check_7d65edd5e64d_12 e, outcome_independent check_7d65edd5e64d_12 e f⟩
example : tests check_7d65edd5e64d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
