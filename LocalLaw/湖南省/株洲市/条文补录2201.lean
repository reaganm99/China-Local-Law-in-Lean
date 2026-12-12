import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第三十二条（节选）　立法规划和年度立法计划项目的增减、调整，由主任会议决定。
决定审批主体
-/
def check_ed2baa808c77_32 : Rule := ⟨"立法规划和年度立法计划项目的增减、调整，", "主任会议", .decide, "决定", false, false⟩
theorem rule_ed2baa808c77_32 (e : Evidence) :
    review check_ed2baa808c77_32 e = .missing ↔ gap check_ed2baa808c77_32 e :=
  gap_iff check_ed2baa808c77_32 e
example : tests check_ed2baa808c77_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第四十七条（节选）　常务委员会对市人民政府制定的规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_ed2baa808c77_47 : Rule := ⟨"常务委员会对市人民政府制定的规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_ed2baa808c77_47 (e : Evidence) :
    review check_ed2baa808c77_47 e = .missing ↔ gap check_ed2baa808c77_47 e :=
  gap_iff check_ed2baa808c77_47 e
example : tests check_ed2baa808c77_47 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
