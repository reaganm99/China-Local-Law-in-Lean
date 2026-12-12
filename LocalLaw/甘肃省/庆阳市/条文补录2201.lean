import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十四条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_ccda66aa0b63_54 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_ccda66aa0b63_54 (e : Evidence) :
    review check_ccda66aa0b63_54 e = .missing ↔ gap check_ccda66aa0b63_54 e :=
  gap_iff check_ccda66aa0b63_54 e
example : tests check_ccda66aa0b63_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十五条（节选）　政府指导价的适用范围和收费标准由发展和改革部门制定。
制定编制主体
-/
def check_e39cb1f0f207_55 : Rule := ⟨"政府指导价的适用范围和收费标准", "发展和改革部门", .prepare, "制定", false, false⟩
theorem rule_e39cb1f0f207_55 (e : Evidence) :
    review check_e39cb1f0f207_55 e = .missing ↔ gap check_e39cb1f0f207_55 e :=
  gap_iff check_e39cb1f0f207_55 e
example : tests check_e39cb1f0f207_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十九条（节选）　物业服务收费管理办法由市人民政府制定。
制定编制主体
-/
def check_e39cb1f0f207_59 : Rule := ⟨"物业服务收费管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e39cb1f0f207_59 (e : Evidence) :
    review check_e39cb1f0f207_59 e = .missing ↔ gap check_e39cb1f0f207_59 e :=
  gap_iff check_e39cb1f0f207_59 e
example : tests check_e39cb1f0f207_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十五条（节选）　住宅专项维修资金管理办法由市人民政府制定。
制定编制主体
-/
def check_e39cb1f0f207_75 : Rule := ⟨"住宅专项维修资金管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e39cb1f0f207_75 (e : Evidence) :
    review check_e39cb1f0f207_75 e = .missing ↔ gap check_e39cb1f0f207_75 e :=
  gap_iff check_e39cb1f0f207_75 e
example : tests check_e39cb1f0f207_75 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第十条（节选）　国有企事业单位管理的林地、草地，由国有企事业单位负责禁牧管护。
办理管理主体
-/
def check_bfba18517205_10 : Rule := ⟨"国有企事业单位管理的林地、草地，", "国有企事业单位", .administer, "负责禁牧管护", false, false⟩
theorem rule_bfba18517205_10 (e : Evidence) :
    review check_bfba18517205_10 e = .missing ↔ gap check_bfba18517205_10 e :=
  gap_iff check_bfba18517205_10 e
example : tests check_bfba18517205_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
