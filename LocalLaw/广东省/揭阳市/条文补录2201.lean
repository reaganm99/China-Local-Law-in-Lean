import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十一条（节选）　中直、省直驻揭单位和市直单位的义务植树任务，由市绿化委员会负责下达；
办理管理主体
-/
def check_1c6400d2e016_11 : Rule := ⟨"中直、省直驻揭单位和市直单位的义务植树任务，", "市绿化委员会", .administer, "负责下达", false, false⟩
theorem rule_1c6400d2e016_11 (e : Evidence) :
    review check_1c6400d2e016_11 e = .missing ↔ gap check_1c6400d2e016_11 e :=
  gap_iff check_1c6400d2e016_11 e
example : tests check_1c6400d2e016_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第十九条（节选）　年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_7c8889f3aa24_19 : Rule := ⟨"年度立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_7c8889f3aa24_19 (e : Evidence) :
    review check_7c8889f3aa24_19 e = .missing ↔ gap check_7c8889f3aa24_19 e :=
  gap_iff check_7c8889f3aa24_19 e
example : tests check_7c8889f3aa24_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十七条（节选）　市人民代表大会常务委员会会议第二次审议地方性法规案时，由市人民代表大会法制委员会提出关于法规草案修改情况和主要问题的报告，
制定编制主体
-/
def check_7c8889f3aa24_47 : Rule := ⟨"市人民代表大会常务委员会会议第二次审议地方性法规案时，", "市人民代表大会法制委员会", .prepare, "提出关于法规草案修改情况和主要问题的报告", false, false⟩
theorem rule_7c8889f3aa24_47 (e : Evidence) :
    review check_7c8889f3aa24_47 e = .missing ↔ gap check_7c8889f3aa24_47 e :=
  gap_iff check_7c8889f3aa24_47 e
example : tests check_7c8889f3aa24_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_f77949ce1559_40 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f77949ce1559_40 (e : Evidence) :
    review check_f77949ce1559_40 e = .missing ↔ gap check_f77949ce1559_40 e :=
  gap_iff check_f77949ce1559_40 e
example : tests check_f77949ce1559_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文节选
第四条（节选）　联席会议的日常工作由市人民政府生态环境主管部门负责。
办理管理主体
-/
def check_7b6eb2075263_4 : Rule := ⟨"联席会议的日常工作", "市人民政府生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_7b6eb2075263_4 (e : Evidence) :
    review check_7b6eb2075263_4 e = .missing ↔ gap check_7b6eb2075263_4 e :=
  gap_iff check_7b6eb2075263_4 e
example : tests check_7b6eb2075263_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第二十一条（节选）　行政首长负责制具体实施办法由市人民政府制定。
制定编制主体
-/
def check_ff3fc6fe5f77_21 : Rule := ⟨"行政首长负责制具体实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_ff3fc6fe5f77_21 (e : Evidence) :
    review check_ff3fc6fe5f77_21 e = .missing ↔ gap check_ff3fc6fe5f77_21 e :=
  gap_iff check_ff3fc6fe5f77_21 e
example : tests check_ff3fc6fe5f77_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
