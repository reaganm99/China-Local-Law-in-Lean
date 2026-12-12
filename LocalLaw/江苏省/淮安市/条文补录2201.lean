import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十七条（节选）　不同部门的日常监督检查，能够合并进行的，由属地政府组织有关部门实施联合检查。
组织实施主体
-/
def check_86e46b5115c1_37 : Rule := ⟨"不同部门的日常监督检查，能够合并进行的，", "属地政府", .organize, "组织有关部门实施联合检查", false, false⟩
theorem rule_86e46b5115c1_37 (e : Evidence) :
    review check_86e46b5115c1_37 e = .missing ↔ gap check_86e46b5115c1_37 e :=
  gap_iff check_86e46b5115c1_37 e
example : tests check_86e46b5115c1_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第二十三条（节选）　筹备召开首次业主大会会议所需费用由建设单位承担。
办理管理主体
-/
def check_103ab5ba880e_23 : Rule := ⟨"筹备召开首次业主大会会议所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_103ab5ba880e_23 (e : Evidence) :
    review check_103ab5ba880e_23 e = .missing ↔ gap check_103ab5ba880e_23 e :=
  gap_iff check_103ab5ba880e_23 e
example : tests check_103ab5ba880e_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十九条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_979ba8366144_29 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_979ba8366144_29 (e : Evidence) :
    review check_979ba8366144_29 e = .missing ↔ gap check_979ba8366144_29 e :=
  gap_iff check_979ba8366144_29 e
example : tests check_979ba8366144_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十五条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_979ba8366144_35 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_979ba8366144_35 (e : Evidence) :
    review check_979ba8366144_35 e = .missing ↔ gap check_979ba8366144_35 e :=
  gap_iff check_979ba8366144_35 e
example : tests check_979ba8366144_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第二十三条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_34dc7f8cd778_23 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_34dc7f8cd778_23 (e : Evidence) :
    review check_34dc7f8cd778_23 e = .missing ↔ gap check_34dc7f8cd778_23 e :=
  gap_iff check_34dc7f8cd778_23 e
example : tests check_34dc7f8cd778_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
