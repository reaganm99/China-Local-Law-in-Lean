import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第二条（节选）　法治宣传教育是宣传以宪法为核心的中国特色社会主义法律体系，宣传立法、执法、司法、守法等法治实践活动，宣传党内法规和同本部门、本单位的工作密切相关的专业法律知识。
地方治理明确措施的记录
-/
def check_f7b888c6c7c2_2 : Rule :=
  ⟨"法治宣传教育是宣传以宪法为核心的中国特色社会主义法律体系，", ["宣传"], "立法、执法、司法、守法等法治实践活动"⟩
theorem rule_f7b888c6c7c2_2 (e : Evidence) (f : String → Fact) :
    ((review check_f7b888c6c7c2_2 e).1 = .recorded ↔
      check_f7b888c6c7c2_2.verbs ≠ [] ∧ e.scope check_f7b888c6c7c2_2.context = .yes ∧
      e.sameSubject check_f7b888c6c7c2_2.subject = .yes ∧
      ∀ v ∈ check_f7b888c6c7c2_2.verbs, e.measure v check_f7b888c6c7c2_2.subject = .yes) ∧
    review check_f7b888c6c7c2_2 {e with outcome := f} = ((review check_f7b888c6c7c2_2 e).1, f check_f7b888c6c7c2_2.subject) :=
  ⟨recorded_iff check_f7b888c6c7c2_2 e, outcome_independent check_f7b888c6c7c2_2 e f⟩
example : tests check_f7b888c6c7c2_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二十七条（节选）　市财政科学技术经费每年安排一定比例资金，用于建设科学技术中介服务机构，开展科学技术中介服务活动。
地方治理明确措施的记录
-/
def check_a3d245287a44_27 : Rule :=
  ⟨"市财政科学技术经费每年安排一定比例资金，用于建设科学技术中介服务机构，", ["开展"], "科学技术中介服务活动"⟩
theorem rule_a3d245287a44_27 (e : Evidence) (f : String → Fact) :
    ((review check_a3d245287a44_27 e).1 = .recorded ↔
      check_a3d245287a44_27.verbs ≠ [] ∧ e.scope check_a3d245287a44_27.context = .yes ∧
      e.sameSubject check_a3d245287a44_27.subject = .yes ∧
      ∀ v ∈ check_a3d245287a44_27.verbs, e.measure v check_a3d245287a44_27.subject = .yes) ∧
    review check_a3d245287a44_27 {e with outcome := f} = ((review check_a3d245287a44_27 e).1, f check_a3d245287a44_27.subject) :=
  ⟨recorded_iff check_a3d245287a44_27 e, outcome_independent check_a3d245287a44_27 e f⟩
example : tests check_a3d245287a44_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
