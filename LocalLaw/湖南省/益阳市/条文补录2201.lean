import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十九条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_239aa8b2b51d_19 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_239aa8b2b51d_19 (e : Evidence) :
    review check_239aa8b2b51d_19 e = .missing ↔ gap check_239aa8b2b51d_19 e :=
  gap_iff check_239aa8b2b51d_19 e
example : tests check_239aa8b2b51d_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第四十条（节选）　市人民代表大会常务委员会法制工作委员会会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_239aa8b2b51d_40 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会会同有关的专门委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_239aa8b2b51d_40 (e : Evidence) :
    review check_239aa8b2b51d_40 e = .missing ↔ gap check_239aa8b2b51d_40 e :=
  gap_iff check_239aa8b2b51d_40 e
example : tests check_239aa8b2b51d_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第六条（节选）　村庄规划由乡镇人民政府组织编制。
组织实施主体
-/
def check_22518f8f11f9_6 : Rule := ⟨"村庄规划", "乡镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_22518f8f11f9_6 (e : Evidence) :
    review check_22518f8f11f9_6 e = .missing ↔ gap check_22518f8f11f9_6 e :=
  gap_iff check_22518f8f11f9_6 e
example : tests check_22518f8f11f9_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十三条（节选）　经批准的市城市规划区山体水体保护规划，由市人民政府向社会公布。
公告发布主体
-/
def check_0aa0c0866e5c_13 : Rule := ⟨"经批准的市城市规划区山体水体保护规划，", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_0aa0c0866e5c_13 (e : Evidence) :
    review check_0aa0c0866e5c_13 e = .missing ↔ gap check_0aa0c0866e5c_13 e :=
  gap_iff check_0aa0c0866e5c_13 e
example : tests check_0aa0c0866e5c_13 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二十三条（节选）　对于因自然灾害等原因造成的山体水体破坏，由市、区人民政府负责组织修复治理。
办理管理主体
-/
def check_0aa0c0866e5c_23 : Rule := ⟨"对于因自然灾害等原因造成的山体水体破坏，", "市、区人民政府", .administer, "负责组织修复治理", false, false⟩
theorem rule_0aa0c0866e5c_23 (e : Evidence) :
    review check_0aa0c0866e5c_23 e = .missing ↔ gap check_0aa0c0866e5c_23 e :=
  gap_iff check_0aa0c0866e5c_23 e
example : tests check_0aa0c0866e5c_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第四十条（节选）　实施乡镇综合执法的，依法由乡镇人民政府实施。
组织实施主体
-/
def check_729396205fcc_40 : Rule := ⟨"实施乡镇综合执法的，依法", "乡镇人民政府", .organize, "实施", false, false⟩
theorem rule_729396205fcc_40 (e : Evidence) :
    review check_729396205fcc_40 e = .missing ↔ gap check_729396205fcc_40 e :=
  gap_iff check_729396205fcc_40 e
example : tests check_729396205fcc_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
