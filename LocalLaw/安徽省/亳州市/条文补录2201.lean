import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_e7a6107746f6_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_e7a6107746f6_4 (e : Evidence) :
    review check_e7a6107746f6_4 e = .missing ↔ gap check_e7a6107746f6_4 e :=
  gap_iff check_e7a6107746f6_4 e
example : tests check_e7a6107746f6_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第二十六条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e7a6107746f6_26 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e7a6107746f6_26 (e : Evidence) :
    review check_e7a6107746f6_26 e = .missing ↔ gap check_e7a6107746f6_26 e :=
  gap_iff check_e7a6107746f6_26 e
example : tests check_e7a6107746f6_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第九条（节选）　未实行物业管理的居住区、街巷，由乡镇人民政府、街道办事处负责；
办理管理主体
-/
def check_ba2e2f132241_9 : Rule := ⟨"未实行物业管理的居住区、街巷，", "乡镇人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_ba2e2f132241_9 (e : Evidence) :
    review check_ba2e2f132241_9 e = .missing ↔ gap check_ba2e2f132241_9 e :=
  gap_iff check_ba2e2f132241_9 e
example : tests check_ba2e2f132241_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
