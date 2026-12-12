import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_18a350655311_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_18a350655311_4 (e : Evidence) :
    review check_18a350655311_4 e = .missing ↔ gap check_18a350655311_4 e :=
  gap_iff check_18a350655311_4 e
example : tests check_18a350655311_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第二十七条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_18a350655311_27 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_18a350655311_27 (e : Evidence) :
    review check_18a350655311_27 e = .missing ↔ gap check_18a350655311_27 e :=
  gap_iff check_18a350655311_27 e
example : tests check_18a350655311_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二十三条（节选）　建设工程用地范围内保留的绿地在建设期间由建设单位负责。
办理管理主体
-/
def check_118ab32d3244_23 : Rule := ⟨"建设工程用地范围内保留的绿地在建设期间", "建设单位", .administer, "负责", false, false⟩
theorem rule_118ab32d3244_23 (e : Evidence) :
    review check_118ab32d3244_23 e = .missing ↔ gap check_118ab32d3244_23 e :=
  gap_iff check_118ab32d3244_23 e
example : tests check_118ab32d3244_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二条（节选）　农村生活垃圾分类管理办法由市人民政府另行制定。
制定编制主体
-/
def check_31ab88d00845_2 : Rule := ⟨"农村生活垃圾分类管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_31ab88d00845_2 (e : Evidence) :
    review check_31ab88d00845_2 e = .missing ↔ gap check_31ab88d00845_2 e :=
  gap_iff check_31ab88d00845_2 e
example : tests check_31ab88d00845_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
