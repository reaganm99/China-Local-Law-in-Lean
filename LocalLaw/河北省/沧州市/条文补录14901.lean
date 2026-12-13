import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十条（节选）　市、县级人民政府应当规划、建设和管理农村排水与污水处理设施，保障建设资金。
明示主体的整句履行义务
-/
def check_f9432a4443f3_10 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "规划、建设和管理农村排水与污水处理设施，保障建设资金", .duty⟩
theorem rule_f9432a4443f3_10 (e : Evidence) :
    review check_f9432a4443f3_10 e = outcome check_f9432a4443f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9432a4443f3_10.context = .yes ∧ e.party check_f9432a4443f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9432a4443f3_10.action = .yes ∧ qualification check_f9432a4443f3_10 e = .yes :=
  review_iff check_f9432a4443f3_10 e
example : tests check_f9432a4443f3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十三条（节选）　市、县级人民政府应当建立排水设施地理信息系统。
明示主体的整句履行义务
-/
def check_f9432a4443f3_13 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "建立排水设施地理信息系统", .duty⟩
theorem rule_f9432a4443f3_13 (e : Evidence) :
    review check_f9432a4443f3_13 e = outcome check_f9432a4443f3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9432a4443f3_13.context = .yes ∧ e.party check_f9432a4443f3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9432a4443f3_13.action = .yes ∧ qualification check_f9432a4443f3_13 e = .yes :=
  review_iff check_f9432a4443f3_13 e
example : tests check_f9432a4443f3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十九条（节选）　市、县级人民政府应当将全生命周期健康管理理念贯穿城市规划、建设、管理全过程各环节，对人民政府及其有关部门拟定的重大政策、重大规划和重大项目按照国家和省有关规定开展健康影响评估，有序推进健康村（社区）、健康单位、健康学校、健康医院、健康家庭等健康细胞建设。
明示主体的整句履行义务
-/
def check_bb1eab8ac1fa_19 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "将全生命周期健康管理理念贯穿城市规划、建设、管理全过程各环节，对人民政府及其有关部门拟定的重大政策、重大规划和重大项目按照国家和省有关规定开展健康影响评估，有序推进健康村（社区）、健康单位、健康学校、健康医院、健康家庭等健康细胞建设", .duty⟩
theorem rule_bb1eab8ac1fa_19 (e : Evidence) :
    review check_bb1eab8ac1fa_19 e = outcome check_bb1eab8ac1fa_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1eab8ac1fa_19.context = .yes ∧ e.party check_bb1eab8ac1fa_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1eab8ac1fa_19.action = .yes ∧ qualification check_bb1eab8ac1fa_19 e = .yes :=
  review_iff check_bb1eab8ac1fa_19 e
example : tests check_bb1eab8ac1fa_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
