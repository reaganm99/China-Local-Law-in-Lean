import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十四条（节选）　立法规划、立法计划在执行过程中需要调整的，由主任会议决定。
决定审批主体
-/
def check_3cc0e546483a_14 : Rule := ⟨"立法规划、立法计划在执行过程中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_3cc0e546483a_14 (e : Evidence) :
    review check_3cc0e546483a_14 e = .missing ↔ gap check_3cc0e546483a_14 e :=
  gap_iff check_3cc0e546483a_14 e
example : tests check_3cc0e546483a_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十五条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_3cc0e546483a_25 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_3cc0e546483a_25 (e : Evidence) :
    review check_3cc0e546483a_25 e = .missing ↔ gap check_3cc0e546483a_25 e :=
  gap_iff check_3cc0e546483a_25 e
example : tests check_3cc0e546483a_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第三十八条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_3cc0e546483a_38 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_3cc0e546483a_38 (e : Evidence) :
    review check_3cc0e546483a_38 e = .missing ↔ gap check_3cc0e546483a_38 e :=
  gap_iff check_3cc0e546483a_38 e
example : tests check_3cc0e546483a_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第五条（节选）　城乡规划委员会的组成形式和议事制度由本级人民政府决定。
决定审批主体
-/
def check_28c886dec12c_5 : Rule := ⟨"城乡规划委员会的组成形式和议事制度", "本级人民政府", .decide, "决定", false, false⟩
theorem rule_28c886dec12c_5 (e : Evidence) :
    review check_28c886dec12c_5 e = .missing ↔ gap check_28c886dec12c_5 e :=
  gap_iff check_28c886dec12c_5 e
example : tests check_28c886dec12c_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十条（节选）　市人民政府确定的重点镇的总体规划由镇人民政府组织编制，
组织实施主体
-/
def check_28c886dec12c_10 : Rule := ⟨"市人民政府确定的重点镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_28c886dec12c_10 (e : Evidence) :
    review check_28c886dec12c_10 e = .missing ↔ gap check_28c886dec12c_10 e :=
  gap_iff check_28c886dec12c_10 e
example : tests check_28c886dec12c_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十八条（节选）　分级分类监管具体办法由市人民政府制定。
制定编制主体
-/
def check_95551916b0be_38 : Rule := ⟨"分级分类监管具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_95551916b0be_38 (e : Evidence) :
    review check_95551916b0be_38 e = .missing ↔ gap check_95551916b0be_38 e :=
  gap_iff check_95551916b0be_38 e
example : tests check_95551916b0be_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
