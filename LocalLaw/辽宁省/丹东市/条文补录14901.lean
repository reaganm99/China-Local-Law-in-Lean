import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，统筹推进医疗卫生服务与养老服务融合发展，保障老年人基本健康养老服务需求。
明示主体的整句履行义务
-/
def check_76b65bc62918_37 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，统筹推进医疗卫生服务与养老服务融合发展，保障老年人基本健康养老服务需求", .duty⟩
theorem rule_76b65bc62918_37 (e : Evidence) :
    review check_76b65bc62918_37 e = outcome check_76b65bc62918_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_76b65bc62918_37.context = .yes ∧ e.party check_76b65bc62918_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76b65bc62918_37.action = .yes ∧ qualification check_76b65bc62918_37 e = .yes :=
  review_iff check_76b65bc62918_37 e
example : tests check_76b65bc62918_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十三条（节选）　卫生健康、医疗保障、民政部门应当支持医疗机构和养老服务机构通过签约等形式开展合作，开设绿色通道，为老年人提供医疗巡诊、保健咨询、预约就诊、急诊急救等服务。
明示主体的整句履行义务
-/
def check_76b65bc62918_43 : Rule :=
  ⟨"卫生健康、医疗保障、民政部门", "卫生健康、医疗保障、民政部门", "", "支持医疗机构和养老服务机构通过签约等形式开展合作，开设绿色通道，为老年人提供医疗巡诊、保健咨询、预约就诊、急诊急救等服务", .duty⟩
theorem rule_76b65bc62918_43 (e : Evidence) :
    review check_76b65bc62918_43 e = outcome check_76b65bc62918_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_76b65bc62918_43.context = .yes ∧ e.party check_76b65bc62918_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76b65bc62918_43.action = .yes ∧ qualification check_76b65bc62918_43 e = .yes :=
  review_iff check_76b65bc62918_43 e
example : tests check_76b65bc62918_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第三十四条（节选）　县（市）区城乡建设行政主管部门可以在其法定权限内，委托符合《中华人民共和国行政处罚法》第十九条规定条件的组织，对违反本条例的行为实施行政处罚。
明示主体的整句选择办理
-/
def check_78f27b9850b9_34 : Rule :=
  ⟨"县（市）区城乡建设行政主管部门", "县（市）区城乡建设行政主管部门", "", "在其法定权限内，委托符合《中华人民共和国行政处罚法》第十九条规定条件的组织，对违反本条例的行为实施行政处罚", .choice⟩
theorem rule_78f27b9850b9_34 (e : Evidence) :
    review check_78f27b9850b9_34 e = outcome check_78f27b9850b9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_78f27b9850b9_34.context = .yes ∧ e.party check_78f27b9850b9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78f27b9850b9_34.action = .yes ∧ qualification check_78f27b9850b9_34 e = .yes :=
  review_iff check_78f27b9850b9_34 e
example : tests check_78f27b9850b9_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
