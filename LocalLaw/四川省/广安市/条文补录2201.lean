import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第五十九条（节选）　报请批准地方性法规的议案、文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_a86f31bf00d7_59 : Rule := ⟨"报请批准地方性法规的议案、文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_a86f31bf00d7_59 (e : Evidence) :
    review check_a86f31bf00d7_59 e = .missing ↔ gap check_a86f31bf00d7_59 e :=
  gap_iff check_a86f31bf00d7_59 e
example : tests check_a86f31bf00d7_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十八条（节选）　常务委员会建立立法专家库，由常务委员会法制工作机构负责选聘有关专家，
办理管理主体
-/
def check_a86f31bf00d7_68 : Rule := ⟨"常务委员会建立立法专家库，", "常务委员会法制工作机构", .administer, "负责选聘有关专家", false, false⟩
theorem rule_a86f31bf00d7_68 (e : Evidence) :
    review check_a86f31bf00d7_68 e = .missing ↔ gap check_a86f31bf00d7_68 e :=
  gap_iff check_a86f31bf00d7_68 e
example : tests check_a86f31bf00d7_68 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十二条（节选）　具体办法由市人民政府制定并组织实施。
制定编制主体
-/
def check_74345f4028a3_32 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定并组织实施", false, false⟩
theorem rule_74345f4028a3_32 (e : Evidence) :
    review check_74345f4028a3_32 e = .missing ↔ gap check_74345f4028a3_32 e :=
  gap_iff check_74345f4028a3_32 e
example : tests check_74345f4028a3_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十八条（节选）　运行维护责任人不明确的，由市、县级人民政府确定。
决定审批主体
-/
def check_5e4999fb96d6_18 : Rule := ⟨"运行维护责任人不明确的，", "市、县级人民政府", .decide, "确定", false, false⟩
theorem rule_5e4999fb96d6_18 (e : Evidence) :
    review check_5e4999fb96d6_18 e = .missing ↔ gap check_5e4999fb96d6_18 e :=
  gap_iff check_5e4999fb96d6_18 e
example : tests check_5e4999fb96d6_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
