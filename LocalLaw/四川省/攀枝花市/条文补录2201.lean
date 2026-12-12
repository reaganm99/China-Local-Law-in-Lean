import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十二条（节选）　若有特殊情况需要调整立法规划和年度立法计划的，由常务委员会法制工作机构提出调整意见报主任会议决定。
制定编制主体
-/
def check_9f0735402250_12 : Rule := ⟨"若有特殊情况需要调整立法规划和年度立法计划的，", "常务委员会法制工作机构", .prepare, "提出调整意见报主任会议决定", false, false⟩
theorem rule_9f0735402250_12 (e : Evidence) :
    review check_9f0735402250_12 e = .missing ↔ gap check_9f0735402250_12 e :=
  gap_iff check_9f0735402250_12 e
example : tests check_9f0735402250_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十四条（节选）　市人民政府提出的地方性法规案，由市人民政府负责组织起草。
办理管理主体
-/
def check_9f0735402250_14 : Rule := ⟨"市人民政府提出的地方性法规案，", "市人民政府", .administer, "负责组织起草", false, false⟩
theorem rule_9f0735402250_14 (e : Evidence) :
    review check_9f0735402250_14 e = .missing ↔ gap check_9f0735402250_14 e :=
  gap_iff check_9f0735402250_14 e
example : tests check_9f0735402250_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
