import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十八条（节选）　自治区人大常委会任命的地方国家机关工作人员，受行政处分的，由处理机关报常委会备案。
办理管理主体
-/
def check_0a61a79d654c_38 : Rule := ⟨"自治区人大常委会任命的地方国家机关工作人员，受行政处分的，", "处理机关报常委会", .administer, "备案", false, false⟩
theorem rule_0a61a79d654c_38 (e : Evidence) :
    review check_0a61a79d654c_38 e = .missing ↔ gap check_0a61a79d654c_38 e :=
  gap_iff check_0a61a79d654c_38 e
example : tests check_0a61a79d654c_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十四条（节选）　县道、乡道以及独立大中桥梁、独立隧道，技术复杂的村道建设项目设计文件由州、市（地）人民政府（行政公署）交通运输主管部门审批；
决定审批主体
-/
def check_2cee74f49287_14 : Rule := ⟨"县道、乡道以及独立大中桥梁、独立隧道，技术复杂的村道建设项目设计文件", "州、市（地）人民政府（行政公署）交通运输主管部门", .decide, "审批", false, false⟩
theorem rule_2cee74f49287_14 (e : Evidence) :
    review check_2cee74f49287_14 e = .missing ↔ gap check_2cee74f49287_14 e :=
  gap_iff check_2cee74f49287_14 e
example : tests check_2cee74f49287_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十一条（节选）　国界标志的维护由自治区人民政府外事部门统筹负责。
组织实施主体
-/
def check_a83d2f297a4a_11 : Rule := ⟨"国界标志的维护", "自治区人民政府外事部门", .organize, "统筹负责", false, false⟩
theorem rule_a83d2f297a4a_11 (e : Evidence) :
    review check_a83d2f297a4a_11 e = .missing ↔ gap check_a83d2f297a4a_11 e :=
  gap_iff check_a83d2f297a4a_11 e
example : tests check_a83d2f297a4a_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
