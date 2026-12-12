import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六十二条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_9df7081475d8_62 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9df7081475d8_62 (e : Evidence) :
    review check_9df7081475d8_62 e = .missing ↔ gap check_9df7081475d8_62 e :=
  gap_iff check_9df7081475d8_62 e
example : tests check_9df7081475d8_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十四条（节选）　县道、乡道建设用地纳入用地计划，由县级以上地方人民政府依法统筹安排。
组织实施主体
-/
def check_0bdce701464a_14 : Rule := ⟨"县道、乡道建设用地纳入用地计划，", "县级以上地方人民政府", .organize, "统筹安排", true, false⟩
theorem rule_0bdce701464a_14 (e : Evidence) :
    review check_0bdce701464a_14 e = .missing ↔ gap check_0bdce701464a_14 e :=
  gap_iff check_0bdce701464a_14 e
example : tests check_0bdce701464a_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十七条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_293e5007a7be_37 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_293e5007a7be_37 (e : Evidence) :
    review check_293e5007a7be_37 e = .missing ↔ gap check_293e5007a7be_37 e :=
  gap_iff check_293e5007a7be_37 e
example : tests check_293e5007a7be_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四十一条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_293e5007a7be_41 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_293e5007a7be_41 (e : Evidence) :
    review check_293e5007a7be_41 e = .missing ↔ gap check_293e5007a7be_41 e :=
  gap_iff check_293e5007a7be_41 e
example : tests check_293e5007a7be_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十六条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_2321b96cf4fd_36 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_2321b96cf4fd_36 (e : Evidence) :
    review check_2321b96cf4fd_36 e = .missing ↔ gap check_2321b96cf4fd_36 e :=
  gap_iff check_2321b96cf4fd_36 e
example : tests check_2321b96cf4fd_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三十四条（节选）　城市干道行道树树种的整体更换，由市、县绿化行政主管部门提出方案，
制定编制主体
-/
def check_bd5ad874cf01_34 : Rule := ⟨"城市干道行道树树种的整体更换，", "市、县绿化行政主管部门", .prepare, "提出方案", false, false⟩
theorem rule_bd5ad874cf01_34 (e : Evidence) :
    review check_bd5ad874cf01_34 e = .missing ↔ gap check_bd5ad874cf01_34 e :=
  gap_iff check_bd5ad874cf01_34 e
example : tests check_bd5ad874cf01_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第二十二条（节选）　政府投资建设项目中的海绵城市设施，由相关职能部门负责运行维护；
办理管理主体
-/
def check_2e2b94654fd9_22 : Rule := ⟨"政府投资建设项目中的海绵城市设施，", "相关职能部门", .administer, "负责运行维护", false, false⟩
theorem rule_2e2b94654fd9_22 (e : Evidence) :
    review check_2e2b94654fd9_22 e = .missing ↔ gap check_2e2b94654fd9_22 e :=
  gap_iff check_2e2b94654fd9_22 e
example : tests check_2e2b94654fd9_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第二十三条（节选）　湿地生态保护补偿办法由市人民政府制定。
制定编制主体
-/
def check_9c2b30aeec61_23 : Rule := ⟨"湿地生态保护补偿办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9c2b30aeec61_23 (e : Evidence) :
    review check_9c2b30aeec61_23 e = .missing ↔ gap check_9c2b30aeec61_23 e :=
  gap_iff check_9c2b30aeec61_23 e
example : tests check_9c2b30aeec61_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
