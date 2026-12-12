import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第二条（节选）　中心城区的具体范围由市人民政府确定，
决定审批主体
-/
def check_f8e95ad0b481_2 : Rule := ⟨"中心城区的具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_f8e95ad0b481_2 (e : Evidence) :
    review check_f8e95ad0b481_2 e = .missing ↔ gap check_f8e95ad0b481_2 e :=
  gap_iff check_f8e95ad0b481_2 e
example : tests check_f8e95ad0b481_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第十一条（节选）　道路停车泊位施划方案由市人民政府依法制定，
制定编制主体
-/
def check_f8e95ad0b481_11 : Rule := ⟨"道路停车泊位施划方案", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_f8e95ad0b481_11 (e : Evidence) :
    review check_f8e95ad0b481_11 e = .missing ↔ gap check_f8e95ad0b481_11 e :=
  gap_iff check_f8e95ad0b481_11 e
example : tests check_f8e95ad0b481_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二条（节选）　市人民代表大会常务委员会（以下简称常务委员会）审查市人民政府规章及其他由常务委员会负责备案审查的规范性文件，
办理管理主体
-/
def check_51f6c3c38542_2 : Rule := ⟨"市人民代表大会常务委员会（以下简称常务委员会）审查市人民政府规章及其他", "常务委员会", .administer, "负责备案审查的规范性文件", false, false⟩
theorem rule_51f6c3c38542_2 (e : Evidence) :
    review check_51f6c3c38542_2 e = .missing ↔ gap check_51f6c3c38542_2 e :=
  gap_iff check_51f6c3c38542_2 e
example : tests check_51f6c3c38542_2 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十条（节选）　常务委员会会议第二次审议地方性法规案时，由法制委员会提出审议结果的报告和地方性法规草案修改稿，
制定编制主体
-/
def check_51f6c3c38542_40 : Rule := ⟨"常务委员会会议第二次审议地方性法规案时，", "法制委员会", .prepare, "提出审议结果的报告和地方性法规草案修改稿", false, false⟩
theorem rule_51f6c3c38542_40 (e : Evidence) :
    review check_51f6c3c38542_40 e = .missing ↔ gap check_51f6c3c38542_40 e :=
  gap_iff check_51f6c3c38542_40 e
example : tests check_51f6c3c38542_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十一条（节选）　分组会议审议后，由法制委员会提出审议结果的报告和地方性法规草案表决稿。
制定编制主体
-/
def check_51f6c3c38542_41 : Rule := ⟨"分组会议审议后，", "法制委员会", .prepare, "提出审议结果的报告和地方性法规草案表决稿", false, false⟩
theorem rule_51f6c3c38542_41 (e : Evidence) :
    review check_51f6c3c38542_41 e = .missing ↔ gap check_51f6c3c38542_41 e :=
  gap_iff check_51f6c3c38542_41 e
example : tests check_51f6c3c38542_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十八条（节选）　常务委员会法制工作机构研究拟订地方性法规解释，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_51f6c3c38542_68 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_51f6c3c38542_68 (e : Evidence) :
    review check_51f6c3c38542_68 e = .missing ↔ gap check_51f6c3c38542_68 e :=
  gap_iff check_51f6c3c38542_68 e
example : tests check_51f6c3c38542_68 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
