import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二条（节选）　实行城市化管理的区域范围由县级人民政府决定。
决定审批主体
-/
def check_7241e41a0088_2 : Rule := ⟨"实行城市化管理的区域范围", "县级人民政府", .decide, "决定", false, false⟩
theorem rule_7241e41a0088_2 (e : Evidence) :
    review check_7241e41a0088_2 e = .missing ↔ gap check_7241e41a0088_2 e :=
  gap_iff check_7241e41a0088_2 e
example : tests check_7241e41a0088_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第十二条（节选）　对在城市市容和环境卫生工作中做出显著成绩的单位和个人，由市、县级人民政府给予奖励。
办理管理主体
-/
def check_7241e41a0088_12 : Rule := ⟨"对在城市市容和环境卫生工作中做出显著成绩的单位和个人，", "市、县级人民政府", .administer, "给予奖励", false, false⟩
theorem rule_7241e41a0088_12 (e : Evidence) :
    review check_7241e41a0088_12 e = .missing ↔ gap check_7241e41a0088_12 e :=
  gap_iff check_7241e41a0088_12 e
example : tests check_7241e41a0088_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第四十三条（节选）　物业管理委员会组建、运行的具体办法，由市政府组织有关部门制定。
组织实施主体
-/
def check_499e39475d2a_43 : Rule := ⟨"物业管理委员会组建、运行的具体办法，", "市政府", .organize, "组织有关部门制定", false, false⟩
theorem rule_499e39475d2a_43 (e : Evidence) :
    review check_499e39475d2a_43 e = .missing ↔ gap check_499e39475d2a_43 e :=
  gap_iff check_499e39475d2a_43 e
example : tests check_499e39475d2a_43 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第六条（节选）　国有企业事业单位管理的草地、林地等，由国有企业事业单位负责管护；
办理管理主体
-/
def check_c0ec61b188f2_6 : Rule := ⟨"国有企业事业单位管理的草地、林地等，", "国有企业事业单位", .administer, "负责管护", false, false⟩
theorem rule_c0ec61b188f2_6 (e : Evidence) :
    review check_c0ec61b188f2_6 e = .missing ↔ gap check_c0ec61b188f2_6 e :=
  gap_iff check_c0ec61b188f2_6 e
example : tests check_c0ec61b188f2_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
