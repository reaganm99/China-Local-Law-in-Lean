import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十五条（节选）　市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_75f8636c416e_45 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_75f8636c416e_45 (e : Evidence) :
    review check_75f8636c416e_45 e = .missing ↔ gap check_75f8636c416e_45 e :=
  gap_iff check_75f8636c416e_45 e
example : tests check_75f8636c416e_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十九条（节选）　立法规划和立法计划，由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_75f8636c416e_49 : Rule := ⟨"立法规划和立法计划，", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_75f8636c416e_49 (e : Evidence) :
    review check_75f8636c416e_49 e = .missing ↔ gap check_75f8636c416e_49 e :=
  gap_iff check_75f8636c416e_49 e
example : tests check_75f8636c416e_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五十条（节选）　立法计划和立法规划在执行过程中需要调整的，由常务委员会主任会议决定。
决定审批主体
-/
def check_75f8636c416e_50 : Rule := ⟨"立法计划和立法规划在执行过程中需要调整的，", "常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_75f8636c416e_50 (e : Evidence) :
    review check_75f8636c416e_50 e = .missing ↔ gap check_75f8636c416e_50 e :=
  gap_iff check_75f8636c416e_50 e
example : tests check_75f8636c416e_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十一条（节选）　河道岸线保护与利用规划由市、县（区）水行政主管部门根据河道管理权限组织编制，
制定编制主体
-/
def check_a8855950f0cf_11 : Rule := ⟨"河道岸线保护与利用规划", "市、县（区）水行政主管部门根据河道管理权限组织", .prepare, "编制", false, false⟩
theorem rule_a8855950f0cf_11 (e : Evidence) :
    review check_a8855950f0cf_11 e = .missing ↔ gap check_a8855950f0cf_11 e :=
  gap_iff check_a8855950f0cf_11 e
example : tests check_a8855950f0cf_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第二十四条（节选）　逾期不清除的，由防汛指挥机构组织强行清除，
组织实施主体
-/
def check_a8855950f0cf_24 : Rule := ⟨"逾期不清除的，", "防汛指挥机构", .organize, "组织强行清除", false, false⟩
theorem rule_a8855950f0cf_24 (e : Evidence) :
    review check_a8855950f0cf_24 e = .missing ↔ gap check_a8855950f0cf_24 e :=
  gap_iff check_a8855950f0cf_24 e
example : tests check_a8855950f0cf_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第八条（节选）　本市分区域、分步骤推行生活垃圾分类，具体区域和实施时间由市人民政府确定，
决定审批主体
-/
def check_b3e9e3a88205_8 : Rule := ⟨"本市分区域、分步骤推行生活垃圾分类，具体区域和实施时间", "市人民政府", .decide, "确定", false, false⟩
theorem rule_b3e9e3a88205_8 (e : Evidence) :
    review check_b3e9e3a88205_8 e = .missing ↔ gap check_b3e9e3a88205_8 e :=
  gap_iff check_b3e9e3a88205_8 e
example : tests check_b3e9e3a88205_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十四条（节选）　照金革命旧址的修缮、重建，依法由取得文物保护工程资质证书的单位承担。
办理管理主体
-/
def check_0b59817a509b_24 : Rule := ⟨"照金革命旧址的修缮、重建，依法", "取得文物保护工程资质证书的单位", .administer, "承担", false, false⟩
theorem rule_0b59817a509b_24 (e : Evidence) :
    review check_0b59817a509b_24 e = .missing ↔ gap check_0b59817a509b_24 e :=
  gap_iff check_0b59817a509b_24 e
example : tests check_0b59817a509b_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十五条（节选）　产权不明的照金革命旧址的维护修缮及抢救性保护经费由区（县）人民政府承担，
办理管理主体
-/
def check_0b59817a509b_25 : Rule := ⟨"产权不明的照金革命旧址的维护修缮及抢救性保护经费", "区（县）人民政府", .administer, "承担", false, false⟩
theorem rule_0b59817a509b_25 (e : Evidence) :
    review check_0b59817a509b_25 e = .missing ↔ gap check_0b59817a509b_25 e :=
  gap_iff check_0b59817a509b_25 e
example : tests check_0b59817a509b_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
