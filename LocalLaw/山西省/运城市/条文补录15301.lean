import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十八条（节选）　市人民政府和流域内县（市、区）人民政府农业行政主管部门应当指导农业生产者科学、合理地施（使）用化肥、农药及农膜等农业投入品，实施农业废弃物回收及无害化处理，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e1b5bf1216a_28 : Rule :=
  ⟨"市人民政府和流域内县（市、区）人民政府农业行政主管部门", "市人民政府和流域内县（市、区）人民政府农业行政主管部门", "", "指导农业生产者科学、合理地施（使）用化肥、农药及农膜等农业投入品，实施农业废弃物回收及无害化处理，防止农业面源污染", .duty⟩
theorem rule_9e1b5bf1216a_28 (e : Evidence) :
    review check_9e1b5bf1216a_28 e = outcome check_9e1b5bf1216a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e1b5bf1216a_28.context = .yes ∧ e.party check_9e1b5bf1216a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e1b5bf1216a_28.action = .yes ∧ qualification check_9e1b5bf1216a_28 e = .yes :=
  review_iff check_9e1b5bf1216a_28 e
example : tests check_9e1b5bf1216a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十九条（节选）　既有住宅加装电梯的，所有权人应当在电梯投入使用前确定使用单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06d3b005f081_19 : Rule :=
  ⟨"既有住宅加装电梯的", "所有权人", "", "在电梯投入使用前确定使用单位", .duty⟩
theorem rule_06d3b005f081_19 (e : Evidence) :
    review check_06d3b005f081_19 e = outcome check_06d3b005f081_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d3b005f081_19.context = .yes ∧ e.party check_06d3b005f081_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d3b005f081_19.action = .yes ∧ qualification check_06d3b005f081_19 e = .yes :=
  review_iff check_06d3b005f081_19 e
example : tests check_06d3b005f081_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第三十八条（节选）　发生电梯事故的，电梯使用单位应当立即启动应急专项预案，通知维护保养单位进行排险救援，同时保护现场，防止事故扩大，并及时向电梯所在地县（市、区）人民政府特种设备安全监督管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06d3b005f081_38 : Rule :=
  ⟨"发生电梯事故的", "电梯使用单位", "立即", "启动应急专项预案，通知维护保养单位进行排险救援，同时保护现场，防止事故扩大，并及时向电梯所在地县（市、区）人民政府特种设备安全监督管理部门报告", .duty⟩
theorem rule_06d3b005f081_38 (e : Evidence) :
    review check_06d3b005f081_38 e = outcome check_06d3b005f081_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d3b005f081_38.context = .yes ∧ e.party check_06d3b005f081_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d3b005f081_38.action = .yes ∧ qualification check_06d3b005f081_38 e = .yes :=
  review_iff check_06d3b005f081_38 e
example : tests check_06d3b005f081_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
