import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五十二条（节选）　危险物品的生产、经营、储存单位，矿山、金属冶炼、建筑施工单位，以及宾馆、商场、娱乐场所、国家公园、风景区等单位，应当建立应急救援队伍，配备应急救援人员；
同一主体整组行为的履行义务
-/
def check_4a0c77326696_52 : Rule :=
  ⟨"危险物品的生产、经营、储存单位，矿山、金属冶炼、建筑施工单位", "以及宾馆、商场、娱乐场所、国家公园、风景区等单位", "", "建立应急救援队伍，配备应急救援人员", .duty⟩
theorem rule_4a0c77326696_52 (e : Evidence) :
    review check_4a0c77326696_52 e = outcome check_4a0c77326696_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a0c77326696_52.context = .yes ∧ e.party check_4a0c77326696_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a0c77326696_52.action = .yes ∧ qualification check_4a0c77326696_52 e = .yes :=
  review_iff check_4a0c77326696_52 e
example : tests check_4a0c77326696_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十四条（节选）　国有文物收藏单位应当设有固定、合格的文物藏品库房，配备必要的文物存储设备，健全出入库、统计、安全、保养和修复等工作制度；
同一主体整组行为的履行义务
-/
def check_b050fcd417b2_34 : Rule :=
  ⟨"本条适用范围与共同条件", "国有文物收藏单位", "", "设有固定、合格的文物藏品库房，配备必要的文物存储设备，健全出入库、统计、安全、保养和修复等工作制度", .duty⟩
theorem rule_b050fcd417b2_34 (e : Evidence) :
    review check_b050fcd417b2_34 e = outcome check_b050fcd417b2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b050fcd417b2_34.context = .yes ∧ e.party check_b050fcd417b2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b050fcd417b2_34.action = .yes ∧ qualification check_b050fcd417b2_34 e = .yes :=
  review_iff check_b050fcd417b2_34 e
example : tests check_b050fcd417b2_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十四条（节选）　涉及国家安全事项的建设项目需要采取国家安全防范措施，设置相关设施、设备的，建设单位应当将其与建设项目同时规划、同时设计、同时施工，所需费用纳入建设工程预算。
同一主体整组行为的履行义务
-/
def check_74002ef5e9ea_14 : Rule :=
  ⟨"涉及国家安全事项的建设项目需要采取国家安全防范措施，设置相关设施、设备的", "建设单位", "", "将其与建设项目同时规划、同时设计、同时施工，所需费用纳入建设工程预算", .duty⟩
theorem rule_74002ef5e9ea_14 (e : Evidence) :
    review check_74002ef5e9ea_14 e = outcome check_74002ef5e9ea_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_74002ef5e9ea_14.context = .yes ∧ e.party check_74002ef5e9ea_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74002ef5e9ea_14.action = .yes ∧ qualification check_74002ef5e9ea_14 e = .yes :=
  review_iff check_74002ef5e9ea_14 e
example : tests check_74002ef5e9ea_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十二条（节选）　公安、司法行政部门应当在强制隔离戒毒场所内开辟专门区域，或者设立专门的强制隔离戒毒场所，收治病残强制隔离戒毒人员。
同一主体整组行为的履行义务
-/
def check_dc3f6704bba5_42 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、司法行政部门", "", "在强制隔离戒毒场所内开辟专门区域，或者设立专门的强制隔离戒毒场所，收治病残强制隔离戒毒人员", .duty⟩
theorem rule_dc3f6704bba5_42 (e : Evidence) :
    review check_dc3f6704bba5_42 e = outcome check_dc3f6704bba5_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc3f6704bba5_42.context = .yes ∧ e.party check_dc3f6704bba5_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc3f6704bba5_42.action = .yes ∧ qualification check_dc3f6704bba5_42 e = .yes :=
  review_iff check_dc3f6704bba5_42 e
example : tests check_dc3f6704bba5_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
