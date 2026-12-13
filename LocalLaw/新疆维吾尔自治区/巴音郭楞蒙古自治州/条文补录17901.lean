import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十九条（节选）　鼓励从事巴音布鲁克羊疫病防治、种羊鉴定、人工授精、胚胎移植等工作的人员，参加职业技能培训和职业技能等级认定。
制度和政策行动的记录与成效分核
-/
def check_07393a494025_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "从事巴音布鲁克羊疫病防治、种羊鉴定、人工授精、胚胎移植等工作的人员，参加职业技能培训和职业技能等级认定"⟩
theorem rule_07393a494025_29 (e : Evidence) (f : String → Fact) :
    ((review check_07393a494025_29 e).1 = .recorded ↔
      check_07393a494025_29.verbs ≠ [] ∧ e.scope check_07393a494025_29.context = .yes ∧
      e.sameSubject check_07393a494025_29.subject = .yes ∧
      ∀ v ∈ check_07393a494025_29.verbs, e.measure v check_07393a494025_29.subject = .yes) ∧
    review check_07393a494025_29 {e with outcome := f} = ((review check_07393a494025_29 e).1, f check_07393a494025_29.subject) :=
  ⟨recorded_iff check_07393a494025_29 e, outcome_independent check_07393a494025_29 e f⟩
example : tests check_07393a494025_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十三条（节选）　优势红枣产区实行产地保护，稳定红枣种植面积，推行产地标记管理，建立枣园登记制度。
制度和政策行动的记录与成效分核
-/
def check_81d2a4ff27d0_23 : Rule :=
  ⟨"优势红枣产区", ["实行"], "产地保护，稳定红枣种植面积，推行产地标记管理，建立枣园登记制度"⟩
theorem rule_81d2a4ff27d0_23 (e : Evidence) (f : String → Fact) :
    ((review check_81d2a4ff27d0_23 e).1 = .recorded ↔
      check_81d2a4ff27d0_23.verbs ≠ [] ∧ e.scope check_81d2a4ff27d0_23.context = .yes ∧
      e.sameSubject check_81d2a4ff27d0_23.subject = .yes ∧
      ∀ v ∈ check_81d2a4ff27d0_23.verbs, e.measure v check_81d2a4ff27d0_23.subject = .yes) ∧
    review check_81d2a4ff27d0_23 {e with outcome := f} = ((review check_81d2a4ff27d0_23 e).1, f check_81d2a4ff27d0_23.subject) :=
  ⟨recorded_iff check_81d2a4ff27d0_23 e, outcome_independent check_81d2a4ff27d0_23 e f⟩
example : tests check_81d2a4ff27d0_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三条（节选）　养犬管理遵循管理与服务相结合的理念，坚持政府部门监管、基层组织参与、社会公众监督、养犬人自律的原则。
制度和政策行动的记录与成效分核
-/
def check_abde26052107_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "管理与服务相结合的理念，坚持政府部门监管、基层组织参与、社会公众监督、养犬人自律的原则"⟩
theorem rule_abde26052107_3 (e : Evidence) (f : String → Fact) :
    ((review check_abde26052107_3 e).1 = .recorded ↔
      check_abde26052107_3.verbs ≠ [] ∧ e.scope check_abde26052107_3.context = .yes ∧
      e.sameSubject check_abde26052107_3.subject = .yes ∧
      ∀ v ∈ check_abde26052107_3.verbs, e.measure v check_abde26052107_3.subject = .yes) ∧
    review check_abde26052107_3 {e with outcome := f} = ((review check_abde26052107_3 e).1, f check_abde26052107_3.subject) :=
  ⟨recorded_iff check_abde26052107_3 e, outcome_independent check_abde26052107_3 e f⟩
example : tests check_abde26052107_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
