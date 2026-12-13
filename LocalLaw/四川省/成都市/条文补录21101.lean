import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十九条（节选）　宗教活动场所应按国家户籍管理规定，建立常住人员和暂住人员的申报管理制度，接受户籍管理机关的监督、检查。
地方治理明确措施的记录
-/
def check_6703b884312d_19 : Rule :=
  ⟨"宗教活动场所应按国家户籍管理规定，", ["建立"], "常住人员和暂住人员的申报管理制度"⟩
theorem rule_6703b884312d_19 (e : Evidence) (f : String → Fact) :
    ((review check_6703b884312d_19 e).1 = .recorded ↔
      check_6703b884312d_19.verbs ≠ [] ∧ e.scope check_6703b884312d_19.context = .yes ∧
      e.sameSubject check_6703b884312d_19.subject = .yes ∧
      ∀ v ∈ check_6703b884312d_19.verbs, e.measure v check_6703b884312d_19.subject = .yes) ∧
    review check_6703b884312d_19 {e with outcome := f} = ((review check_6703b884312d_19 e).1, f check_6703b884312d_19.subject) :=
  ⟨recorded_iff check_6703b884312d_19 e, outcome_independent check_6703b884312d_19 e f⟩
example : tests check_6703b884312d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十三条（节选）　超计划加价收费部分纳入政府非税收入管理，实行收支两条线，专款专用。
地方治理明确措施的记录
-/
def check_62f076ed3d17_13 : Rule :=
  ⟨"超计划加价收费部分纳入政府非税收入管理，", ["实行"], "收支两条线"⟩
theorem rule_62f076ed3d17_13 (e : Evidence) (f : String → Fact) :
    ((review check_62f076ed3d17_13 e).1 = .recorded ↔
      check_62f076ed3d17_13.verbs ≠ [] ∧ e.scope check_62f076ed3d17_13.context = .yes ∧
      e.sameSubject check_62f076ed3d17_13.subject = .yes ∧
      ∀ v ∈ check_62f076ed3d17_13.verbs, e.measure v check_62f076ed3d17_13.subject = .yes) ∧
    review check_62f076ed3d17_13 {e with outcome := f} = ((review check_62f076ed3d17_13 e).1, f check_62f076ed3d17_13.subject) :=
  ⟨recorded_iff check_62f076ed3d17_13 e, outcome_independent check_62f076ed3d17_13 e f⟩
example : tests check_62f076ed3d17_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
