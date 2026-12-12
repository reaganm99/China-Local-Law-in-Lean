import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第八条（节选）　村庄规划编制、农用地转用等经费由市、县（市、区）人民政府纳入本级财政统筹安排，
组织实施主体
-/
def check_3b9c2e28eaf3_8 : Rule := ⟨"村庄规划编制、农用地转用等经费", "市、县（市、区）人民政府纳入本级财政", .organize, "统筹安排", false, false⟩
theorem rule_3b9c2e28eaf3_8 (e : Evidence) :
    review check_3b9c2e28eaf3_8 e = .missing ↔ gap check_3b9c2e28eaf3_8 e :=
  gap_iff check_3b9c2e28eaf3_8 e
example : tests check_3b9c2e28eaf3_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十二条（节选）　农村分散式饮用水水源保护范围的划定，由镇(乡)人民政府、街道办事处组织有关部门和专家论证提出方案，
组织实施主体
-/
def check_8221f45b0d5c_12 : Rule := ⟨"农村分散式饮用水水源保护范围的划定，", "镇(乡)人民政府、街道办事处", .organize, "组织有关部门和专家论证提出方案", false, false⟩
theorem rule_8221f45b0d5c_12 (e : Evidence) :
    review check_8221f45b0d5c_12 e = .missing ↔ gap check_8221f45b0d5c_12 e :=
  gap_iff check_8221f45b0d5c_12 e
example : tests check_8221f45b0d5c_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十三条（节选）　立法规划和立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_a8ca1805338b_13 : Rule := ⟨"立法规划和立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_a8ca1805338b_13 (e : Evidence) :
    review check_a8ca1805338b_13 e = .missing ↔ gap check_a8ca1805338b_13 e :=
  gap_iff check_a8ca1805338b_13 e
example : tests check_a8ca1805338b_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第五条（节选）　铁路、高压走廊防护绿地由运营企业负责建设和管理。
办理管理主体
-/
def check_381d4f5ef043_5 : Rule := ⟨"铁路、高压走廊防护绿地", "运营企业", .administer, "负责建设和管理", false, false⟩
theorem rule_381d4f5ef043_5 (e : Evidence) :
    review check_381d4f5ef043_5 e = .missing ↔ gap check_381d4f5ef043_5 e :=
  gap_iff check_381d4f5ef043_5 e
example : tests check_381d4f5ef043_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
