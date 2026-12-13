import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第三条（节选）　养老服务工作应当坚持党的领导，坚持以人民为中心的发展思想，坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样、城乡均衡的原则；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b0baaf00115_3 : Rule :=
  ⟨"养老服务工作", "养老服务工作", "", "坚持党的领导，坚持以人民为中心的发展思想，坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样、城乡均衡的原则", .duty⟩
theorem rule_0b0baaf00115_3 (e : Evidence) :
    review check_0b0baaf00115_3 e = outcome check_0b0baaf00115_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b0baaf00115_3.context = .yes ∧ e.party check_0b0baaf00115_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b0baaf00115_3.action = .yes ∧ qualification check_0b0baaf00115_3 e = .yes :=
  review_iff check_0b0baaf00115_3 e
example : tests check_0b0baaf00115_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第十三条（节选）　已建成的位于准保护区内对水源产生严重污染的项目，建设单位应当采取改进措施，减轻环境影响；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce9b5e1b2b82_13 : Rule :=
  ⟨"已建成的位于准保护区内对水源产生严重污染的项目", "建设单位", "", "采取改进措施，减轻环境影响", .duty⟩
theorem rule_ce9b5e1b2b82_13 (e : Evidence) :
    review check_ce9b5e1b2b82_13 e = outcome check_ce9b5e1b2b82_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce9b5e1b2b82_13.context = .yes ∧ e.party check_ce9b5e1b2b82_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce9b5e1b2b82_13.action = .yes ∧ qualification check_ce9b5e1b2b82_13 e = .yes :=
  review_iff check_ce9b5e1b2b82_13 e
example : tests check_ce9b5e1b2b82_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十九条（节选）　非煤矿山企业建设生产专用道路应当避开生态环境敏感区和脆弱区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad7f44e6dc70_19 : Rule :=
  ⟨"非煤矿山企业建设生产专用道路", "非煤矿山企业建设生产专用道路", "", "避开生态环境敏感区和脆弱区", .duty⟩
theorem rule_ad7f44e6dc70_19 (e : Evidence) :
    review check_ad7f44e6dc70_19 e = outcome check_ad7f44e6dc70_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad7f44e6dc70_19.context = .yes ∧ e.party check_ad7f44e6dc70_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad7f44e6dc70_19.action = .yes ∧ qualification check_ad7f44e6dc70_19 e = .yes :=
  review_iff check_ad7f44e6dc70_19 e
example : tests check_ad7f44e6dc70_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
