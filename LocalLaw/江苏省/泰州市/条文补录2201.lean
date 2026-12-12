import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第十条（节选）　业主共同决定事项，由业主委员会组织召开业主大会会议进行表决。
组织实施主体
-/
def check_c919c7221288_10 : Rule := ⟨"业主共同决定事项，", "业主委员会", .organize, "组织召开业主大会会议进行表决", false, false⟩
theorem rule_c919c7221288_10 (e : Evidence) :
    review check_c919c7221288_10 e = .missing ↔ gap check_c919c7221288_10 e :=
  gap_iff check_c919c7221288_10 e
example : tests check_c919c7221288_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十三条（节选）　立法规划、立法计划的调整，由主任会议决定。
决定审批主体
-/
def check_d069e9d7b926_13 : Rule := ⟨"立法规划、立法计划的调整，", "主任会议", .decide, "决定", false, false⟩
theorem rule_d069e9d7b926_13 (e : Evidence) :
    review check_d069e9d7b926_13 e = .missing ↔ gap check_d069e9d7b926_13 e :=
  gap_iff check_d069e9d7b926_13 e
example : tests check_d069e9d7b926_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十七条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_d069e9d7b926_37 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_d069e9d7b926_37 (e : Evidence) :
    review check_d069e9d7b926_37 e = .missing ↔ gap check_d069e9d7b926_37 e :=
  gap_iff check_d069e9d7b926_37 e
example : tests check_d069e9d7b926_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十一条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_d069e9d7b926_41 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_d069e9d7b926_41 (e : Evidence) :
    review check_d069e9d7b926_41 e = .missing ↔ gap check_d069e9d7b926_41 e :=
  gap_iff check_d069e9d7b926_41 e
example : tests check_d069e9d7b926_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十五条（节选）　修缮补助具体办法由市人民政府制定。
制定编制主体
-/
def check_906544868dc1_35 : Rule := ⟨"修缮补助具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_906544868dc1_35 (e : Evidence) :
    review check_906544868dc1_35 e = .missing ↔ gap check_906544868dc1_35 e :=
  gap_iff check_906544868dc1_35 e
example : tests check_906544868dc1_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十条（节选）　垛田一般保护区和重点保护区由市人民政府组织兴化市、海陵区、姜堰区人民政府确定划设标准和具体范围，
组织实施主体
-/
def check_3da8cfe813da_10 : Rule := ⟨"垛田一般保护区和重点保护区", "市人民政府", .organize, "组织兴化市、海陵区、姜堰区人民政府确定划设标准和具体范围", false, false⟩
theorem rule_3da8cfe813da_10 (e : Evidence) :
    review check_3da8cfe813da_10 e = .missing ↔ gap check_3da8cfe813da_10 e :=
  gap_iff check_3da8cfe813da_10 e
example : tests check_3da8cfe813da_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十六条（节选）　市有关行政主管部门在标准制定、实施过程中出现争议的，由市标准化行政主管部门组织协商；
组织实施主体
-/
def check_8b345bf64c37_36 : Rule := ⟨"市有关行政主管部门在标准制定、实施过程中出现争议的，", "市标准化行政主管部门", .organize, "组织协商", false, false⟩
theorem rule_8b345bf64c37_36 (e : Evidence) :
    review check_8b345bf64c37_36 e = .missing ↔ gap check_8b345bf64c37_36 e :=
  gap_iff check_8b345bf64c37_36 e
example : tests check_8b345bf64c37_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十一条（节选）　电力建设项目涉及土地、房屋征收的，按照属地管理原则，由电力建设项目所在地市、县级市（区）人民政府负责组织实施。
办理管理主体
-/
def check_60f694c8ea35_11 : Rule := ⟨"电力建设项目涉及土地、房屋征收的，按照属地管理原则，", "电力建设项目所在地市、县级市（区）人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_60f694c8ea35_11 (e : Evidence) :
    review check_60f694c8ea35_11 e = .missing ↔ gap check_60f694c8ea35_11 e :=
  gap_iff check_60f694c8ea35_11 e
example : tests check_60f694c8ea35_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
