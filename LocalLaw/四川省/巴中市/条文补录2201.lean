import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_a86a5b2b49ea_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_a86a5b2b49ea_30 (e : Evidence) :
    review check_a86a5b2b49ea_30 e = .missing ↔ gap check_a86a5b2b49ea_30 e :=
  gap_iff check_a86a5b2b49ea_30 e
example : tests check_a86a5b2b49ea_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第十三条（节选）　未被核定公布为文物保护单位的不可移动红军文物，由县级人民政府文物行政主管部门组织调查审核，
组织实施主体
-/
def check_05d6aa0fa83f_13 : Rule := ⟨"未被核定公布为文物保护单位的不可移动红军文物，", "县级人民政府文物行政主管部门", .organize, "组织调查审核", false, false⟩
theorem rule_05d6aa0fa83f_13 (e : Evidence) :
    review check_05d6aa0fa83f_13 e = .missing ↔ gap check_05d6aa0fa83f_13 e :=
  gap_iff check_05d6aa0fa83f_13 e
example : tests check_05d6aa0fa83f_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
