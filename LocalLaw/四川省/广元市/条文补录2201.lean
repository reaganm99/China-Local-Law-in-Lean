import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十五条（节选）　搁置审议的地方性法规案需要重新启动的，由主任会议决定。
决定审批主体
-/
def check_b6c931c2d55c_45 : Rule := ⟨"搁置审议的地方性法规案需要重新启动的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_b6c931c2d55c_45 (e : Evidence) :
    review check_b6c931c2d55c_45 e = .missing ↔ gap check_b6c931c2d55c_45 e :=
  gap_iff check_b6c931c2d55c_45 e
example : tests check_b6c931c2d55c_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第五条（节选）　红色革命遗址遗迹保护分市、县区级，具体办法由市人民政府制定。
制定编制主体
-/
def check_51abef99a56e_5 : Rule := ⟨"红色革命遗址遗迹保护分市、县区级，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_51abef99a56e_5 (e : Evidence) :
    review check_51abef99a56e_5 e = .missing ↔ gap check_51abef99a56e_5 e :=
  gap_iff check_51abef99a56e_5 e
example : tests check_51abef99a56e_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
