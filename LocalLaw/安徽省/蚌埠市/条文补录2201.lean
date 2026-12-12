import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第五条（节选）　立法规划和立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_8ec3d3110e81_5 : Rule := ⟨"立法规划和立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_8ec3d3110e81_5 (e : Evidence) :
    review check_8ec3d3110e81_5 e = .missing ↔ gap check_8ec3d3110e81_5 e :=
  gap_iff check_8ec3d3110e81_5 e
example : tests check_8ec3d3110e81_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第三十条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_8ec3d3110e81_30 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_8ec3d3110e81_30 (e : Evidence) :
    review check_8ec3d3110e81_30 e = .missing ↔ gap check_8ec3d3110e81_30 e :=
  gap_iff check_8ec3d3110e81_30 e
example : tests check_8ec3d3110e81_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第二十八条（节选）　物业保修期内发生的维修费用，由建设单位承担。
办理管理主体
-/
def check_95f0f617c283_28 : Rule := ⟨"物业保修期内发生的维修费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_95f0f617c283_28 (e : Evidence) :
    review check_95f0f617c283_28 e = .missing ↔ gap check_95f0f617c283_28 e :=
  gap_iff check_95f0f617c283_28 e
example : tests check_95f0f617c283_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第四条（节选）　实施城市化管理的区域由市、县人民政府公布。
公告发布主体
-/
def check_43cdc5e12ee2_4 : Rule := ⟨"实施城市化管理的区域", "市、县人民政府", .publish, "公布", false, false⟩
theorem rule_43cdc5e12ee2_4 (e : Evidence) :
    review check_43cdc5e12ee2_4 e = .missing ↔ gap check_43cdc5e12ee2_4 e :=
  gap_iff check_43cdc5e12ee2_4 e
example : tests check_43cdc5e12ee2_4 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第九条（节选）　协管人员从事执法辅助事务以及超越辅助事务所形成的后续责任由本部门承担。
办理管理主体
-/
def check_4f39c0c07268_9 : Rule := ⟨"协管人员从事执法辅助事务以及超越辅助事务所形成的后续责任", "本部门", .administer, "承担", false, false⟩
theorem rule_4f39c0c07268_9 (e : Evidence) :
    review check_4f39c0c07268_9 e = .missing ↔ gap check_4f39c0c07268_9 e :=
  gap_iff check_4f39c0c07268_9 e
example : tests check_4f39c0c07268_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第三十四条（节选）　具体办法由市卫生健康主管部门制定。
制定编制主体
-/
def check_58d3bbc0e1b1_34 : Rule := ⟨"具体办法", "市卫生健康主管部门", .prepare, "制定", false, false⟩
theorem rule_58d3bbc0e1b1_34 (e : Evidence) :
    review check_58d3bbc0e1b1_34 e = .missing ↔ gap check_58d3bbc0e1b1_34 e :=
  gap_iff check_58d3bbc0e1b1_34 e
example : tests check_58d3bbc0e1b1_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
