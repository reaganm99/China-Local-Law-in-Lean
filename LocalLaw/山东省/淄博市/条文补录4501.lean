import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第二十六条（节选）　日照间距系数、日照计算办法，由市城乡规划主管部门按照国家标准、技术规范制定，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_06f1855bafa6_26 : Rule := ⟨"日照间距系数、日照计算办法，由市城乡规划主管部门按照国家标准、技术规范制定，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_06f1855bafa6_26 (e : Evidence) : review check_06f1855bafa6_26 e = .met ↔ inOrder check_06f1855bafa6_26 e :=
  ordered_iff check_06f1855bafa6_26 e
example : tests check_06f1855bafa6_26 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十四条（节选）　市、区县住房城乡建设行政主管部门应当对本行政区域内既有民用建筑的用能情况进行调查统计和分析，编制既有民用建筑节能改造年度计划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_9dc7230bb69a_24 : Rule := ⟨"市、区县住房城乡建设行政主管部门应当对本行政区域内既有民用建筑的用能情况进行调查统计和分析，编制既有民用建筑节能改造年度计划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_9dc7230bb69a_24 (e : Evidence) : review check_9dc7230bb69a_24 e = .met ↔ inOrder check_9dc7230bb69a_24 e :=
  ordered_iff check_9dc7230bb69a_24 e
example : tests check_9dc7230bb69a_24 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第十条（节选）　工业、建筑、交通运输、公共机构、农业、商贸、旅游等重点节能领域的主管部门应当在同级发展改革部门的指导下，根据本行政区域的节能中长期专项规划和年度节能计划，编制本领域的节能规划和年度节能计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_95c5e029e881_10 : Rule := ⟨"工业、建筑、交通运输、公共机构、农业、商贸、旅游等重点节能领域的主管部门应当在同级发展改革部门的指导下，根据本行政区域的节能中长期专项规划和年度节能计划，编制本领域的节能规划和年度节能计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_95c5e029e881_10 (e : Evidence) : review check_95c5e029e881_10 e = .met ↔ inOrder check_95c5e029e881_10 e :=
  ordered_iff check_95c5e029e881_10 e
example : tests check_95c5e029e881_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
