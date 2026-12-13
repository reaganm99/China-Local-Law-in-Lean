import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三十二条（节选）　市、县（市、区）人民政府水行政（水产）主管部门应当适时组织投放鱼种,加强对外来水生物种的监测监管，保护汉江流域水生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2abe3c5e78cf_32 : Rule :=
  ⟨"市、县（市、区）人民政府水行政（水产）主管部门", "市、县（市、区）人民政府水行政（水产）主管部门", "适时", "组织投放鱼种,加强对外来水生物种的监测监管，保护汉江流域水生物多样性", .duty⟩
theorem rule_2abe3c5e78cf_32 (e : Evidence) :
    review check_2abe3c5e78cf_32 e = outcome check_2abe3c5e78cf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2abe3c5e78cf_32.context = .yes ∧ e.party check_2abe3c5e78cf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2abe3c5e78cf_32.action = .yes ∧ qualification check_2abe3c5e78cf_32 e = .yes :=
  review_iff check_2abe3c5e78cf_32 e
example : tests check_2abe3c5e78cf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第三条（节选）　非物质文化遗产保护工作应当坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，巩固党委领导、政府负责、部门协同、社会参与的工作格局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0211900403ca_3 : Rule :=
  ⟨"非物质文化遗产保护工作", "非物质文化遗产保护工作", "", "坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，巩固党委领导、政府负责、部门协同、社会参与的工作格局", .duty⟩
theorem rule_0211900403ca_3 (e : Evidence) :
    review check_0211900403ca_3 e = outcome check_0211900403ca_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0211900403ca_3.context = .yes ∧ e.party check_0211900403ca_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0211900403ca_3.action = .yes ∧ qualification check_0211900403ca_3 e = .yes :=
  review_iff check_0211900403ca_3 e
example : tests check_0211900403ca_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
