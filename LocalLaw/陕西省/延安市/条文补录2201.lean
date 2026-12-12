import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第三条（节选）　重点管理区的具体范围，由县（市、区）人民政府确定并向社会公布。
决定审批主体
-/
def check_72b2bba249e7_3 : Rule := ⟨"重点管理区的具体范围，", "县（市、区）人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_72b2bba249e7_3 (e : Evidence) :
    review check_72b2bba249e7_3 e = .missing ↔ gap check_72b2bba249e7_3 e :=
  gap_iff check_72b2bba249e7_3 e
example : tests check_72b2bba249e7_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十条（节选）　立法规划和立法计划由常务委员会法制工作委员会负责拟定，
办理管理主体
-/
def check_eda75d09a9c1_10 : Rule := ⟨"立法规划和立法计划", "常务委员会法制工作委员会", .administer, "负责拟定", false, false⟩
theorem rule_eda75d09a9c1_10 (e : Evidence) :
    review check_eda75d09a9c1_10 e = .missing ↔ gap check_eda75d09a9c1_10 e :=
  gap_iff check_eda75d09a9c1_10 e
example : tests check_eda75d09a9c1_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十五条（节选）　报请批准法规的书面报告、法规文本及其说明和有关资料的准备、报送工作，由常务委员会法制工作委员会负责办理。
办理管理主体
-/
def check_eda75d09a9c1_45 : Rule := ⟨"报请批准法规的书面报告、法规文本及其说明和有关资料的准备、报送工作，", "常务委员会法制工作委员会", .administer, "负责办理", false, false⟩
theorem rule_eda75d09a9c1_45 (e : Evidence) :
    review check_eda75d09a9c1_45 e = .missing ↔ gap check_eda75d09a9c1_45 e :=
  gap_iff check_eda75d09a9c1_45 e
example : tests check_eda75d09a9c1_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五十条（节选）　市人民代表大会常务委员会法制工作委员会拟订法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_eda75d09a9c1_50 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_eda75d09a9c1_50 (e : Evidence) :
    review check_eda75d09a9c1_50 e = .missing ↔ gap check_eda75d09a9c1_50 e :=
  gap_iff check_eda75d09a9c1_50 e
example : tests check_eda75d09a9c1_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六十七条（节选）　市人民政府规章的具体程序由市人民政府制定并向全社会公布。
制定编制主体
-/
def check_eda75d09a9c1_67 : Rule := ⟨"市人民政府规章的具体程序", "市人民政府", .prepare, "制定并向全社会公布", false, false⟩
theorem rule_eda75d09a9c1_67 (e : Evidence) :
    review check_eda75d09a9c1_67 e = .missing ↔ gap check_eda75d09a9c1_67 e :=
  gap_iff check_eda75d09a9c1_67 e
example : tests check_eda75d09a9c1_67 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第二十四条（节选）　因人为活动引发宝塔山地质灾害的，由责任单位承担治理责任。
办理管理主体
-/
def check_f598022aefb8_24 : Rule := ⟨"因人为活动引发宝塔山地质灾害的，", "责任单位", .administer, "承担治理责任", false, false⟩
theorem rule_f598022aefb8_24 (e : Evidence) :
    review check_f598022aefb8_24 e = .missing ↔ gap check_f598022aefb8_24 e :=
  gap_iff check_f598022aefb8_24 e
example : tests check_f598022aefb8_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第四条（节选）　市革命旧址保护委员会工作职责，由市人民政府规定。
制定编制主体
-/
def check_424ec1f04578_4 : Rule := ⟨"市革命旧址保护委员会工作职责，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_424ec1f04578_4 (e : Evidence) :
    review check_424ec1f04578_4 e = .missing ↔ gap check_424ec1f04578_4 e :=
  gap_iff check_424ec1f04578_4 e
example : tests check_424ec1f04578_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
