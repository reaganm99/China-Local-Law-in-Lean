import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第四十二条（节选）　业主委员会或者新选聘的物业服务企业应当将交接情况报送物业所在地县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府备案。
适用语境与履行义务
-/
def check_a557d4ea7abe_42 : Rule :=
  ⟨"业主委员会或者新选聘的物业服务企业", "业主委员会或者新选聘的物业服务企业", "", "将交接情况报送物业所在地县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府备案", .duty⟩
theorem rule_a557d4ea7abe_42 (e : Evidence) :
    review check_a557d4ea7abe_42 e = outcome check_a557d4ea7abe_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a557d4ea7abe_42.context = .yes ∧ e.party check_a557d4ea7abe_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a557d4ea7abe_42.action = .yes ∧ qualification check_a557d4ea7abe_42 e = .yes :=
  review_iff check_a557d4ea7abe_42 e
example : tests check_a557d4ea7abe_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第三十二条（节选）　提倡采用敬献鲜花、网络祭奠、植树绿化、踏青遥祭等文明、节俭、低碳、安全的方式祭扫和缅怀故人，有条件的地方可以设置祭扫专门区域或者公祭区域。
适用语境与选择办理
-/
def check_2015f1aeed8e_32 : Rule :=
  ⟨"提倡采用敬献鲜花、网络祭奠、植树绿化、踏青遥祭等文明、节俭、低碳、安全的方式祭扫和缅怀故人", "有条件的地方", "", "设置祭扫专门区域或者公祭区域", .choice⟩
theorem rule_2015f1aeed8e_32 (e : Evidence) :
    review check_2015f1aeed8e_32 e = outcome check_2015f1aeed8e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2015f1aeed8e_32.context = .yes ∧ e.party check_2015f1aeed8e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2015f1aeed8e_32.action = .yes ∧ qualification check_2015f1aeed8e_32 e = .yes :=
  review_iff check_2015f1aeed8e_32 e
example : tests check_2015f1aeed8e_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
