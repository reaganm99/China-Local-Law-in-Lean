import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第七条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_41f2a22450c3_7 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_41f2a22450c3_7 (e : Evidence) :
    review check_41f2a22450c3_7 e = .missing ↔ gap check_41f2a22450c3_7 e :=
  gap_iff check_41f2a22450c3_7 e
example : tests check_41f2a22450c3_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十九条（节选）　饮用水水源保护区的划定，由市、区人民政府提出划定方案，
制定编制主体
-/
def check_219fd1f3191a_19 : Rule := ⟨"饮用水水源保护区的划定，", "市、区人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_219fd1f3191a_19 (e : Evidence) :
    review check_219fd1f3191a_19 e = .missing ↔ gap check_219fd1f3191a_19 e :=
  gap_iff check_219fd1f3191a_19 e
example : tests check_219fd1f3191a_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第十二条（节选）　河道的具体管理范围由市、区人民政府负责划定。
办理管理主体
-/
def check_913cf19ad073_12 : Rule := ⟨"河道的具体管理范围", "市、区人民政府", .administer, "负责划定", false, false⟩
theorem rule_913cf19ad073_12 (e : Evidence) :
    review check_913cf19ad073_12 e = .missing ↔ gap check_913cf19ad073_12 e :=
  gap_iff check_913cf19ad073_12 e
example : tests check_913cf19ad073_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
