import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第六条（节选）　实行大气污染防治网格化监督管理制度、大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责和激励表彰制度，具体办法由市人民政府组织制定。
组织实施主体
-/
def check_2f28138581ab_6 : Rule := ⟨"实行大气污染防治网格化监督管理制度、大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责和激励表彰制度，具体办法", "市人民政府", .organize, "组织制定", false, false⟩
theorem rule_2f28138581ab_6 (e : Evidence) :
    review check_2f28138581ab_6 e = .missing ↔ gap check_2f28138581ab_6 e :=
  gap_iff check_2f28138581ab_6 e
example : tests check_2f28138581ab_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十六条（节选）　既有多层住宅加装电梯的实施办法由市人民政府依法制定。
制定编制主体
-/
def check_aaa98b92eee5_26 : Rule := ⟨"既有多层住宅加装电梯的实施办法", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_aaa98b92eee5_26 (e : Evidence) :
    review check_aaa98b92eee5_26 e = .missing ↔ gap check_aaa98b92eee5_26 e :=
  gap_iff check_aaa98b92eee5_26 e
example : tests check_aaa98b92eee5_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十七条（节选）　绵竹年画保护专项资金管理办法、保护目录评审规则、工匠认定办法由德阳市人民政府组织制定。
组织实施主体
-/
def check_2ce8be850ce8_27 : Rule := ⟨"绵竹年画保护专项资金管理办法、保护目录评审规则、工匠认定办法", "德阳市人民政府", .organize, "组织制定", false, false⟩
theorem rule_2ce8be850ce8_27 (e : Evidence) :
    review check_2ce8be850ce8_27 e = .missing ↔ gap check_2ce8be850ce8_27 e :=
  gap_iff check_2ce8be850ce8_27 e
example : tests check_2ce8be850ce8_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
