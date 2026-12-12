import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第六十九条（节选）　报请批准法规的议案、文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_d463517bf8b4_69 : Rule := ⟨"报请批准法规的议案、文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_d463517bf8b4_69 (e : Evidence) :
    review check_d463517bf8b4_69 e = .missing ↔ gap check_d463517bf8b4_69 e :=
  gap_iff check_d463517bf8b4_69 e
example : tests check_d463517bf8b4_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十条（节选）　建立城市景观风貌保护专家咨询制度和公众参与制度，具体规则由市人民政府制定。
制定编制主体
-/
def check_cff42ec3936d_10 : Rule := ⟨"建立城市景观风貌保护专家咨询制度和公众参与制度，具体规则", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cff42ec3936d_10 (e : Evidence) :
    review check_cff42ec3936d_10 e = .missing ↔ gap check_cff42ec3936d_10 e :=
  gap_iff check_cff42ec3936d_10 e
example : tests check_cff42ec3936d_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第七条（节选）　建设项目交通影响评价的具体办法由市人民政府制定。
制定编制主体
-/
def check_6e3f3fc1d996_7 : Rule := ⟨"建设项目交通影响评价的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6e3f3fc1d996_7 (e : Evidence) :
    review check_6e3f3fc1d996_7 e = .missing ↔ gap check_6e3f3fc1d996_7 e :=
  gap_iff check_6e3f3fc1d996_7 e
example : tests check_6e3f3fc1d996_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十二条（节选）　跨县（市、区）的，由市环境卫生主管部门确定。
决定审批主体
-/
def check_421bb1e539e8_12 : Rule := ⟨"跨县（市、区）的，", "市环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_421bb1e539e8_12 (e : Evidence) :
    review check_421bb1e539e8_12 e = .missing ↔ gap check_421bb1e539e8_12 e :=
  gap_iff check_421bb1e539e8_12 e
example : tests check_421bb1e539e8_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
