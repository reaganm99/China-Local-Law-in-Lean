import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第八条（节选）　鼓励和引导组织或者个人以投资、捐赠、参加“市民园长”志愿服务等多种方式，依法参与公园广场的建设、管理与服务等活动。
同一事项的两项地方行动记录
-/
def check_fdcc39418e9d_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "组织或者个人以投资、捐赠、参加“市民园长”志愿服务等多种方式，依法参与公园广场的建设、管理与服务等活动"⟩
theorem rule_fdcc39418e9d_8 (e : Evidence) (f : String → Fact) :
    ((review check_fdcc39418e9d_8 e).1 = .recorded ↔
      check_fdcc39418e9d_8.verbs ≠ [] ∧ e.scope check_fdcc39418e9d_8.context = .yes ∧
      e.sameSubject check_fdcc39418e9d_8.subject = .yes ∧
      ∀ v ∈ check_fdcc39418e9d_8.verbs, e.measure v check_fdcc39418e9d_8.subject = .yes) ∧
    review check_fdcc39418e9d_8 {e with outcome := f} = ((review check_fdcc39418e9d_8 e).1, f check_fdcc39418e9d_8.subject) :=
  ⟨recorded_iff check_fdcc39418e9d_8 e, outcome_independent check_fdcc39418e9d_8 e f⟩
example : tests check_fdcc39418e9d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十六条（节选）　鼓励成立柳州螺蛳粉文化组织，支持建设柳州螺蛳粉文化场所，挖掘、整理、传播柳州螺蛳粉文化，开展柳州螺蛳粉文化主题活动，推广柳州螺蛳粉文化旅游，加强柳州螺蛳粉文化对外宣传与交流。
地方行动与政策成效分开记录
-/
def check_5515cb2c5de3_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "成立柳州螺蛳粉文化组织，支持建设柳州螺蛳粉文化场所，挖掘、整理、传播柳州螺蛳粉文化，开展柳州螺蛳粉文化主题活动，推广柳州螺蛳粉文化旅游，加强柳州螺蛳粉文化对外宣传与交流"⟩
theorem rule_5515cb2c5de3_46 (e : Evidence) (f : String → Fact) :
    ((review check_5515cb2c5de3_46 e).1 = .recorded ↔
      check_5515cb2c5de3_46.verbs ≠ [] ∧ e.scope check_5515cb2c5de3_46.context = .yes ∧
      e.sameSubject check_5515cb2c5de3_46.subject = .yes ∧
      ∀ v ∈ check_5515cb2c5de3_46.verbs, e.measure v check_5515cb2c5de3_46.subject = .yes) ∧
    review check_5515cb2c5de3_46 {e with outcome := f} = ((review check_5515cb2c5de3_46 e).1, f check_5515cb2c5de3_46.subject) :=
  ⟨recorded_iff check_5515cb2c5de3_46 e, outcome_independent check_5515cb2c5de3_46 e f⟩
example : tests check_5515cb2c5de3_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第十五条（节选）　推行中国特色学徒制等职业教育产教融合协同育人模式。
地方行动与政策成效分开记录
-/
def check_e7f245f3fbe7_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "中国特色学徒制等职业教育产教融合协同育人模式"⟩
theorem rule_e7f245f3fbe7_15 (e : Evidence) (f : String → Fact) :
    ((review check_e7f245f3fbe7_15 e).1 = .recorded ↔
      check_e7f245f3fbe7_15.verbs ≠ [] ∧ e.scope check_e7f245f3fbe7_15.context = .yes ∧
      e.sameSubject check_e7f245f3fbe7_15.subject = .yes ∧
      ∀ v ∈ check_e7f245f3fbe7_15.verbs, e.measure v check_e7f245f3fbe7_15.subject = .yes) ∧
    review check_e7f245f3fbe7_15 {e with outcome := f} = ((review check_e7f245f3fbe7_15 e).1, f check_e7f245f3fbe7_15.subject) :=
  ⟨recorded_iff check_e7f245f3fbe7_15 e, outcome_independent check_e7f245f3fbe7_15 e f⟩
example : tests check_e7f245f3fbe7_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
