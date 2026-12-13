import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三十三条（节选）　在燃气管道设施保护范围内，从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的，建设单位应当会同施工单位与燃气经营者共同制定燃气管道设施保护方案，采取相应的安全保护措施，并按照保护方案要求进行施工。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_481862debaf4_33 : Rule :=
  ⟨"在燃气管道设施保护范围内，从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的", "建设单位", "", "会同施工单位与燃气经营者共同制定燃气管道设施保护方案，采取相应的安全保护措施，并按照保护方案要求进行施工", .duty⟩
theorem rule_481862debaf4_33 (e : Evidence) :
    review check_481862debaf4_33 e = outcome check_481862debaf4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_481862debaf4_33.context = .yes ∧ e.party check_481862debaf4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_481862debaf4_33.action = .yes ∧ qualification check_481862debaf4_33 e = .yes :=
  review_iff check_481862debaf4_33 e
example : tests check_481862debaf4_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
