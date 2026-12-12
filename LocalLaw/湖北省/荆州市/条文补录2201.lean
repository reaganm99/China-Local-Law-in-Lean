import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十五条（节选）　保护名录的编制内容、标准、申报和批准程序等由市人民政府确定。
决定审批主体
-/
def check_be6abbd573cf_15 : Rule := ⟨"保护名录的编制内容、标准、申报和批准程序等", "市人民政府", .decide, "确定", false, false⟩
theorem rule_be6abbd573cf_15 (e : Evidence) :
    review check_be6abbd573cf_15 e = .missing ↔ gap check_be6abbd573cf_15 e :=
  gap_iff check_be6abbd573cf_15 e
example : tests check_be6abbd573cf_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第五十一条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_76a43f957cc2_51 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_76a43f957cc2_51 (e : Evidence) :
    review check_76a43f957cc2_51 e = .missing ↔ gap check_76a43f957cc2_51 e :=
  gap_iff check_76a43f957cc2_51 e
example : tests check_76a43f957cc2_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
