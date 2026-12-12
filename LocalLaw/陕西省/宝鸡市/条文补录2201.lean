import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十七条（节选）　市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_b74a5cc24ea3_47 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_b74a5cc24ea3_47 (e : Evidence) :
    review check_b74a5cc24ea3_47 e = .missing ↔ gap check_b74a5cc24ea3_47 e :=
  gap_iff check_b74a5cc24ea3_47 e
example : tests check_b74a5cc24ea3_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第五十一条（节选）　立法规划和立法计划，由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_b74a5cc24ea3_51 : Rule := ⟨"立法规划和立法计划，", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_b74a5cc24ea3_51 (e : Evidence) :
    review check_b74a5cc24ea3_51 e = .missing ↔ gap check_b74a5cc24ea3_51 e :=
  gap_iff check_b74a5cc24ea3_51 e
example : tests check_b74a5cc24ea3_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第七十五条（节选）　市人民政府规章对同一事项新的一般规定与旧的特别规定不一致时，由市人民政府裁决。
决定审批主体
-/
def check_b74a5cc24ea3_75 : Rule := ⟨"市人民政府规章对同一事项新的一般规定与旧的特别规定不一致时，", "市人民政府", .decide, "裁决", false, false⟩
theorem rule_b74a5cc24ea3_75 (e : Evidence) :
    review check_b74a5cc24ea3_75 e = .missing ↔ gap check_b74a5cc24ea3_75 e :=
  gap_iff check_b74a5cc24ea3_75 e
example : tests check_b74a5cc24ea3_75 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第十四条（节选）　特许经营许可证由市城市管理执法主管部门颁发。
办理管理主体
-/
def check_61bfda2ad365_14 : Rule := ⟨"特许经营许可证", "市城市管理执法主管部门", .administer, "颁发", false, false⟩
theorem rule_61bfda2ad365_14 (e : Evidence) :
    review check_61bfda2ad365_14 e = .missing ↔ gap check_61bfda2ad365_14 e :=
  gap_iff check_61bfda2ad365_14 e
example : tests check_61bfda2ad365_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第十八条（节选）　特许经营许可证由市城市管理执法主管部门颁发。
办理管理主体
-/
def check_61bfda2ad365_18 : Rule := ⟨"特许经营许可证", "市城市管理执法主管部门", .administer, "颁发", false, false⟩
theorem rule_61bfda2ad365_18 (e : Evidence) :
    review check_61bfda2ad365_18 e = .missing ↔ gap check_61bfda2ad365_18 e :=
  gap_iff check_61bfda2ad365_18 e
example : tests check_61bfda2ad365_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第二十九条（节选）　无餐厨废弃物收集、运输、处置特许经营许可证，从事餐厨废弃物收集、运输、处置活动的，由城市管理执法主管部门责令停止违法行为，
责令改正主体
-/
def check_61bfda2ad365_29 : Rule := ⟨"无餐厨废弃物收集、运输、处置特许经营许可证，从事餐厨废弃物收集、运输、处置活动的，", "城市管理执法主管部门", .orderCorrection, "责令停止违法行为", false, false⟩
theorem rule_61bfda2ad365_29 (e : Evidence) :
    review check_61bfda2ad365_29 e = .missing ↔ gap check_61bfda2ad365_29 e :=
  gap_iff check_61bfda2ad365_29 e
example : tests check_61bfda2ad365_29 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十二条（节选）　饮用水水源保护区的划定，由市、县（区）人民政府提出划定方案，
制定编制主体
-/
def check_5fac70c1f092_12 : Rule := ⟨"饮用水水源保护区的划定，", "市、县（区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_5fac70c1f092_12 (e : Evidence) :
    review check_5fac70c1f092_12 e = .missing ↔ gap check_5fac70c1f092_12 e :=
  gap_iff check_5fac70c1f092_12 e
example : tests check_5fac70c1f092_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十三条（节选）　分散式饮用水水源地保护范围的地理界线划定后，由县（区）人民政府公布。
公告发布主体
-/
def check_5fac70c1f092_13 : Rule := ⟨"分散式饮用水水源地保护范围的地理界线划定后，", "县（区）人民政府", .publish, "公布", false, false⟩
theorem rule_5fac70c1f092_13 (e : Evidence) :
    review check_5fac70c1f092_13 e = .missing ↔ gap check_5fac70c1f092_13 e :=
  gap_iff check_5fac70c1f092_13 e
example : tests check_5fac70c1f092_13 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
