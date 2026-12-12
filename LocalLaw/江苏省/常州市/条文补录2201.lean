import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第十四条（节选）　召开首次业主大会会议所需筹备经费由建设单位承担，
办理管理主体
-/
def check_b8e68550ffb2_14 : Rule := ⟨"召开首次业主大会会议所需筹备经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_b8e68550ffb2_14 (e : Evidence) :
    review check_b8e68550ffb2_14 e = .missing ↔ gap check_b8e68550ffb2_14 e :=
  gap_iff check_b8e68550ffb2_14 e
example : tests check_b8e68550ffb2_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第二十五条（节选）　优惠乘车的范围、条件、优惠时段、标准等由同级人民政府制定。
制定编制主体
-/
def check_f610e5a9c0ba_25 : Rule := ⟨"优惠乘车的范围、条件、优惠时段、标准等", "同级人民政府", .prepare, "制定", false, false⟩
theorem rule_f610e5a9c0ba_25 (e : Evidence) :
    review check_f610e5a9c0ba_25 e = .missing ↔ gap check_f610e5a9c0ba_25 e :=
  gap_iff check_f610e5a9c0ba_25 e
example : tests check_f610e5a9c0ba_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十七条（节选）　年度立法计划在执行过程中需要调整的，由法制工作委员会提出建议，
制定编制主体
-/
def check_35f278c2ae71_17 : Rule := ⟨"年度立法计划在执行过程中需要调整的，", "法制工作委员会", .prepare, "提出建议", false, false⟩
theorem rule_35f278c2ae71_17 (e : Evidence) :
    review check_35f278c2ae71_17 e = .missing ↔ gap check_35f278c2ae71_17 e :=
  gap_iff check_35f278c2ae71_17 e
example : tests check_35f278c2ae71_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十九条（节选）　市人民代表大会全体会议决定交常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_35f278c2ae71_39 : Rule := ⟨"市人民代表大会全体会议决定交常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_35f278c2ae71_39 (e : Evidence) :
    review check_35f278c2ae71_39 e = .missing ↔ gap check_35f278c2ae71_39 e :=
  gap_iff check_35f278c2ae71_39 e
example : tests check_35f278c2ae71_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十四条（节选）　会议期间，由法制委员会提出审议结果的报告和法规草案表决稿，
制定编制主体
-/
def check_35f278c2ae71_44 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果的报告和法规草案表决稿", false, false⟩
theorem rule_35f278c2ae71_44 (e : Evidence) :
    review check_35f278c2ae71_44 e = .missing ↔ gap check_35f278c2ae71_44 e :=
  gap_iff check_35f278c2ae71_44 e
example : tests check_35f278c2ae71_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四十六条（节选）　维护修缮补助具体办法由市人民政府制定。
制定编制主体
-/
def check_b939f66f4944_46 : Rule := ⟨"维护修缮补助具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b939f66f4944_46 (e : Evidence) :
    review check_b939f66f4944_46 e = .missing ↔ gap check_b939f66f4944_46 e :=
  gap_iff check_b939f66f4944_46 e
example : tests check_b939f66f4944_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第六条（节选）　生态保护补偿的具体办法由溧阳市人民政府制定。
制定编制主体
-/
def check_766cd8f4d8c7_6 : Rule := ⟨"生态保护补偿的具体办法", "溧阳市人民政府", .prepare, "制定", false, false⟩
theorem rule_766cd8f4d8c7_6 (e : Evidence) :
    review check_766cd8f4d8c7_6 e = .missing ↔ gap check_766cd8f4d8c7_6 e :=
  gap_iff check_766cd8f4d8c7_6 e
example : tests check_766cd8f4d8c7_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第八条（节选）　区域性骨干河道、跨县重要河道为市级河道，由市水行政主管部门实施管理。
组织实施主体
-/
def check_9009cfd5370c_8 : Rule := ⟨"区域性骨干河道、跨县重要河道为市级河道，", "市水行政主管部门", .organize, "实施管理", false, false⟩
theorem rule_9009cfd5370c_8 (e : Evidence) :
    review check_9009cfd5370c_8 e = .missing ↔ gap check_9009cfd5370c_8 e :=
  gap_iff check_9009cfd5370c_8 e
example : tests check_9009cfd5370c_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十三条（节选）　本市的生活垃圾，由城市管理主管部门组织相关单位分类收集、运输和处理。
组织实施主体
-/
def check_677d81819e91_23 : Rule := ⟨"本市的生活垃圾，", "城市管理主管部门", .organize, "组织相关单位分类收集、运输和处理", false, false⟩
theorem rule_677d81819e91_23 (e : Evidence) :
    review check_677d81819e91_23 e = .missing ↔ gap check_677d81819e91_23 e :=
  gap_iff check_677d81819e91_23 e
example : tests check_677d81819e91_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十六条（节选）　既有住宅加装电梯的具体办法由市人民政府制定。
制定编制主体
-/
def check_31a59af7b458_16 : Rule := ⟨"既有住宅加装电梯的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_31a59af7b458_16 (e : Evidence) :
    review check_31a59af7b458_16 e = .missing ↔ gap check_31a59af7b458_16 e :=
  gap_iff check_31a59af7b458_16 e
example : tests check_31a59af7b458_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十七条（节选）　轨道交通建设涉及管线迁移的，所需费用由轨道交通经营单位承担。
办理管理主体
-/
def check_29712bb6cde3_17 : Rule := ⟨"轨道交通建设涉及管线迁移的，所需费用", "轨道交通经营单位", .administer, "承担", false, false⟩
theorem rule_29712bb6cde3_17 (e : Evidence) :
    review check_29712bb6cde3_17 e = .missing ↔ gap check_29712bb6cde3_17 e :=
  gap_iff check_29712bb6cde3_17 e
example : tests check_29712bb6cde3_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第三十二条（节选）　优惠乘车的范围、条件、标准等由市人民政府制定。
制定编制主体
-/
def check_29712bb6cde3_32 : Rule := ⟨"优惠乘车的范围、条件、标准等", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_29712bb6cde3_32 (e : Evidence) :
    review check_29712bb6cde3_32 e = .missing ↔ gap check_29712bb6cde3_32 e :=
  gap_iff check_29712bb6cde3_32 e
example : tests check_29712bb6cde3_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
