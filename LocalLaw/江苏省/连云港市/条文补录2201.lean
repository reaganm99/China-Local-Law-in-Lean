import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四十条（节选）　市人民代表大会全体会议决定交常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_f3d48d5c2350_40 : Rule := ⟨"市人民代表大会全体会议决定交常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_f3d48d5c2350_40 (e : Evidence) :
    review check_f3d48d5c2350_40 e = .missing ↔ gap check_f3d48d5c2350_40 e :=
  gap_iff check_f3d48d5c2350_40 e
example : tests check_f3d48d5c2350_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四十四条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_f3d48d5c2350_44 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_f3d48d5c2350_44 (e : Evidence) :
    review check_f3d48d5c2350_44 e = .missing ↔ gap check_f3d48d5c2350_44 e :=
  gap_iff check_f3d48d5c2350_44 e
example : tests check_f3d48d5c2350_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十九条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_e341f0e8bb79_39 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_e341f0e8bb79_39 (e : Evidence) :
    review check_e341f0e8bb79_39 e = .missing ↔ gap check_e341f0e8bb79_39 e :=
  gap_iff check_e341f0e8bb79_39 e
example : tests check_e341f0e8bb79_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第四十四条（节选）　省级以上开发园区的滨海湿地保护职责和具体范围由市人民政府确定。
决定审批主体
-/
def check_d34e704fd617_44 : Rule := ⟨"省级以上开发园区的滨海湿地保护职责和具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_d34e704fd617_44 (e : Evidence) :
    review check_d34e704fd617_44 e = .missing ↔ gap check_d34e704fd617_44 e :=
  gap_iff check_d34e704fd617_44 e
example : tests check_d34e704fd617_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
