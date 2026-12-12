import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第六条（节选）　非政府投资建设公园的日常管理和服务工作，由建设单位负责；
办理管理主体
-/
def check_d5c8356ed507_6 : Rule := ⟨"非政府投资建设公园的日常管理和服务工作，", "建设单位", .administer, "负责", false, false⟩
theorem rule_d5c8356ed507_6 (e : Evidence) :
    review check_d5c8356ed507_6 e = .missing ↔ gap check_d5c8356ed507_6 e :=
  gap_iff check_d5c8356ed507_6 e
example : tests check_d5c8356ed507_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第十五条（节选）　立法建议项目经多方征求意见和论证后，由市人民代表大会常务委员会法制工作机构提出立法规划草案、立法计划草案，
制定编制主体
-/
def check_2171a2ca3155_15 : Rule := ⟨"立法建议项目经多方征求意见和论证后，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出立法规划草案、立法计划草案", false, false⟩
theorem rule_2171a2ca3155_15 (e : Evidence) :
    review check_2171a2ca3155_15 e = .missing ↔ gap check_2171a2ca3155_15 e :=
  gap_iff check_2171a2ca3155_15 e
example : tests check_2171a2ca3155_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六十一条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_2171a2ca3155_61 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_2171a2ca3155_61 (e : Evidence) :
    review check_2171a2ca3155_61 e = .missing ↔ gap check_2171a2ca3155_61 e :=
  gap_iff check_2171a2ca3155_61 e
example : tests check_2171a2ca3155_61 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十条（节选）　未实行物业管理的，由街道办事处、乡镇人民政府管理；
办理管理主体
-/
def check_207f9aafe634_10 : Rule := ⟨"未实行物业管理的，", "街道办事处、乡镇人民政府", .administer, "管理", false, false⟩
theorem rule_207f9aafe634_10 (e : Evidence) :
    review check_207f9aafe634_10 e = .missing ↔ gap check_207f9aafe634_10 e :=
  gap_iff check_207f9aafe634_10 e
example : tests check_207f9aafe634_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十一条（节选）　具体实施办法由市、县（市）人民政府制定。
制定编制主体
-/
def check_207f9aafe634_31 : Rule := ⟨"具体实施办法", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_207f9aafe634_31 (e : Evidence) :
    review check_207f9aafe634_31 e = .missing ↔ gap check_207f9aafe634_31 e :=
  gap_iff check_207f9aafe634_31 e
example : tests check_207f9aafe634_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十四条（节选）　具体办法由市、县（市）人民政府制定。
制定编制主体
-/
def check_207f9aafe634_34 : Rule := ⟨"具体办法", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_207f9aafe634_34 (e : Evidence) :
    review check_207f9aafe634_34 e = .missing ↔ gap check_207f9aafe634_34 e :=
  gap_iff check_207f9aafe634_34 e
example : tests check_207f9aafe634_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十条（节选）　大沙河保护综合规划由市人民政府组织编制，
组织实施主体
-/
def check_dbc64dfbe1ad_10 : Rule := ⟨"大沙河保护综合规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_dbc64dfbe1ad_10 (e : Evidence) :
    review check_dbc64dfbe1ad_10 e = .missing ↔ gap check_dbc64dfbe1ad_10 e :=
  gap_iff check_dbc64dfbe1ad_10 e
example : tests check_dbc64dfbe1ad_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第二条（节选）　实施生活垃圾分类管理的具体区域，由市、县（市）人民政府确定，
决定审批主体
-/
def check_a155eacb85eb_2 : Rule := ⟨"实施生活垃圾分类管理的具体区域，", "市、县（市）人民政府", .decide, "确定", false, false⟩
theorem rule_a155eacb85eb_2 (e : Evidence) :
    review check_a155eacb85eb_2 e = .missing ↔ gap check_a155eacb85eb_2 e :=
  gap_iff check_a155eacb85eb_2 e
example : tests check_a155eacb85eb_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
