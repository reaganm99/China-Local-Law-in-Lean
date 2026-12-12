import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十六条（节选）　法制委员会根据会议审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议决定提请下一次常务委员会全体会议表决。
决定审批主体
-/
def check_fdd75db03942_46 : Rule := ⟨"法制委员会根据会议审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，", "主任会议", .decide, "决定提请下一次常务委员会全体会议表决", false, false⟩
theorem rule_fdd75db03942_46 (e : Evidence) :
    review check_fdd75db03942_46 e = .missing ↔ gap check_fdd75db03942_46 e :=
  gap_iff check_fdd75db03942_46 e
example : tests check_fdd75db03942_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十一条（节选）　公布地方性法规的具体工作，由常务委员会法制工作委员会负责办理。
办理管理主体
-/
def check_fdd75db03942_51 : Rule := ⟨"公布地方性法规的具体工作，", "常务委员会法制工作委员会", .administer, "负责办理", false, false⟩
theorem rule_fdd75db03942_51 (e : Evidence) :
    review check_fdd75db03942_51 e = .missing ↔ gap check_fdd75db03942_51 e :=
  gap_iff check_fdd75db03942_51 e
example : tests check_fdd75db03942_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第二条（节选）　漓江洲岛是指漓江河道中自然形成的四面环水的土地，漓江滩涂是指漓江河道内洪水位与常水位之间的自然滩地，具体范围由市、县级人民政府确定。
决定审批主体
-/
def check_72284afa040c_2 : Rule := ⟨"漓江洲岛是指漓江河道中自然形成的四面环水的土地，漓江滩涂是指漓江河道内洪水位与常水位之间的自然滩地，具体范围", "市、县级人民政府", .decide, "确定", false, false⟩
theorem rule_72284afa040c_2 (e : Evidence) :
    review check_72284afa040c_2 e = .missing ↔ gap check_72284afa040c_2 e :=
  gap_iff check_72284afa040c_2 e
example : tests check_72284afa040c_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
