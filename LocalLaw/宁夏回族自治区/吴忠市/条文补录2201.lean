import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十六条（节选）　立法规划和立法计划项目在实施中需要调整的，由主任会议决定。
决定审批主体
-/
def check_de56739a2c3a_36 : Rule := ⟨"立法规划和立法计划项目在实施中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_de56739a2c3a_36 (e : Evidence) :
    review check_de56739a2c3a_36 e = .missing ↔ gap check_de56739a2c3a_36 e :=
  gap_iff check_de56739a2c3a_36 e
example : tests check_de56739a2c3a_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十条（节选）　生活垃圾收费管理办法由市、县级人民政府制定。
制定编制主体
-/
def check_0ed34c737008_40 : Rule := ⟨"生活垃圾收费管理办法", "市、县级人民政府", .prepare, "制定", false, false⟩
theorem rule_0ed34c737008_40 (e : Evidence) :
    review check_0ed34c737008_40 e = .missing ↔ gap check_0ed34c737008_40 e :=
  gap_iff check_0ed34c737008_40 e
example : tests check_0ed34c737008_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
