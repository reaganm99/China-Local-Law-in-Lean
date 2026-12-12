import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四十四条（节选）　市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_ddab9aed31ca_44 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_ddab9aed31ca_44 (e : Evidence) :
    review check_ddab9aed31ca_44 e = .missing ↔ gap check_ddab9aed31ca_44 e :=
  gap_iff check_ddab9aed31ca_44 e
example : tests check_ddab9aed31ca_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十九条（节选）　环境卫生责任人不明确的，由县（市、区）、镇人民政府确定。
决定审批主体
-/
def check_58291c31fa99_19 : Rule := ⟨"环境卫生责任人不明确的，", "县（市、区）、镇人民政府", .decide, "确定", false, false⟩
theorem rule_58291c31fa99_19 (e : Evidence) :
    review check_58291c31fa99_19 e = .missing ↔ gap check_58291c31fa99_19 e :=
  gap_iff check_58291c31fa99_19 e
example : tests check_58291c31fa99_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十四条（节选）　居民产生的未接入污水处理系统的粪便，由市、县（市、区）环境卫生主管部门和镇人民政府统一组织收集、清运。
组织实施主体
-/
def check_58291c31fa99_34 : Rule := ⟨"居民产生的未接入污水处理系统的粪便，", "市、县（市、区）环境卫生主管部门和镇人民政府", .organize, "统一组织收集、清运", false, false⟩
theorem rule_58291c31fa99_34 (e : Evidence) :
    review check_58291c31fa99_34 e = .missing ↔ gap check_58291c31fa99_34 e :=
  gap_iff check_58291c31fa99_34 e
example : tests check_58291c31fa99_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第十条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_4454751c6179_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_4454751c6179_10 (e : Evidence) :
    review check_4454751c6179_10 e = .missing ↔ gap check_4454751c6179_10 e :=
  gap_iff check_4454751c6179_10 e
example : tests check_4454751c6179_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十五条（节选）　业主自行管理物业的，由业主委员会负责；
办理管理主体
-/
def check_470d261d03ac_15 : Rule := ⟨"业主自行管理物业的，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_470d261d03ac_15 (e : Evidence) :
    review check_470d261d03ac_15 e = .missing ↔ gap check_470d261d03ac_15 e :=
  gap_iff check_470d261d03ac_15 e
example : tests check_470d261d03ac_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十七条（节选）　城市生活垃圾由环境卫生主管部门负责组织收集、运输。
办理管理主体
-/
def check_470d261d03ac_17 : Rule := ⟨"城市生活垃圾", "环境卫生主管部门", .administer, "负责组织收集、运输", false, false⟩
theorem rule_470d261d03ac_17 (e : Evidence) :
    review check_470d261d03ac_17 e = .missing ↔ gap check_470d261d03ac_17 e :=
  gap_iff check_470d261d03ac_17 e
example : tests check_470d261d03ac_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第二十二条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_470d261d03ac_22 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_470d261d03ac_22 (e : Evidence) :
    review check_470d261d03ac_22 e = .missing ↔ gap check_470d261d03ac_22 e :=
  gap_iff check_470d261d03ac_22 e
example : tests check_470d261d03ac_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
