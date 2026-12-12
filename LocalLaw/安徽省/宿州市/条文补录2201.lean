import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第四条（节选）　立法计划由主任会议组织实施。
组织实施主体
-/
def check_a743fc9b5b9e_4 : Rule := ⟨"立法计划", "主任会议", .organize, "组织实施", false, false⟩
theorem rule_a743fc9b5b9e_4 (e : Evidence) :
    review check_a743fc9b5b9e_4 e = .missing ↔ gap check_a743fc9b5b9e_4 e :=
  gap_iff check_a743fc9b5b9e_4 e
example : tests check_a743fc9b5b9e_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第二十七条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_a743fc9b5b9e_27 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_a743fc9b5b9e_27 (e : Evidence) :
    review check_a743fc9b5b9e_27 e = .missing ↔ gap check_a743fc9b5b9e_27 e :=
  gap_iff check_a743fc9b5b9e_27 e
example : tests check_a743fc9b5b9e_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第二十九条（节选）　对集中式饮用水水源准保护区内已建成的对水体污染严重的建设项目，由市、县（区）人民政府制定方案，
制定编制主体
-/
def check_3287b0b949c7_29 : Rule := ⟨"对集中式饮用水水源准保护区内已建成的对水体污染严重的建设项目，", "市、县（区）人民政府", .prepare, "制定方案", false, false⟩
theorem rule_3287b0b949c7_29 (e : Evidence) :
    review check_3287b0b949c7_29 e = .missing ↔ gap check_3287b0b949c7_29 e :=
  gap_iff check_3287b0b949c7_29 e
example : tests check_3287b0b949c7_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十三条（节选）　受益范围跨乡镇的，由县（区）人民政府农业农村部门负责管护。
办理管理主体
-/
def check_0245da39adc3_13 : Rule := ⟨"受益范围跨乡镇的，", "县（区）人民政府农业农村部门", .administer, "负责管护", false, false⟩
theorem rule_0245da39adc3_13 (e : Evidence) :
    review check_0245da39adc3_13 e = .missing ↔ gap check_0245da39adc3_13 e :=
  gap_iff check_0245da39adc3_13 e
example : tests check_0245da39adc3_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
