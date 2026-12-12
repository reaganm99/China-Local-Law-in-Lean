import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第六条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_22728c35aecf_6 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_22728c35aecf_6 (e : Evidence) :
    review check_22728c35aecf_6 e = .missing ↔ gap check_22728c35aecf_6 e :=
  gap_iff check_22728c35aecf_6 e
example : tests check_22728c35aecf_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第二十九条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_22728c35aecf_29 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_22728c35aecf_29 (e : Evidence) :
    review check_22728c35aecf_29 e = .missing ↔ gap check_22728c35aecf_29 e :=
  gap_iff check_22728c35aecf_29 e
example : tests check_22728c35aecf_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十三条（节选）　传承补助的具体标准由市、县（区）人民政府确定，
决定审批主体
-/
def check_d51081f77de1_13 : Rule := ⟨"传承补助的具体标准", "市、县（区）人民政府", .decide, "确定", false, false⟩
theorem rule_d51081f77de1_13 (e : Evidence) :
    review check_d51081f77de1_13 e = .missing ↔ gap check_d51081f77de1_13 e :=
  gap_iff check_d51081f77de1_13 e
example : tests check_d51081f77de1_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十七条（节选）　具体管理规定由市人民政府另行制定并向社会公布。
制定编制主体
-/
def check_0a4f9a15755d_17 : Rule := ⟨"具体管理规定", "市人民政府", .prepare, "制定并向社会公布", false, true⟩
theorem rule_0a4f9a15755d_17 (e : Evidence) :
    review check_0a4f9a15755d_17 e = .missing ↔ gap check_0a4f9a15755d_17 e :=
  gap_iff check_0a4f9a15755d_17 e
example : tests check_0a4f9a15755d_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
