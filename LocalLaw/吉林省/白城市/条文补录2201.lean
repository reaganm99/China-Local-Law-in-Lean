import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第三条（节选）　城市公园实行名录管理，名录由市住房和城乡建设部门制定，
制定编制主体
-/
def check_44e3bef40776_3 : Rule := ⟨"城市公园实行名录管理，名录", "市住房和城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_44e3bef40776_3 (e : Evidence) :
    review check_44e3bef40776_3 e = .missing ↔ gap check_44e3bef40776_3 e :=
  gap_iff check_44e3bef40776_3 e
example : tests check_44e3bef40776_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第十四条（节选）　确需挖掘的，由市政设施行政主管部门报市、县（市、区）人民政府批准，
决定审批主体
-/
def check_6e6f0c4a01d3_14 : Rule := ⟨"确需挖掘的，", "市政设施行政主管部门报市、县（市、区）人民政府", .decide, "批准", false, false⟩
theorem rule_6e6f0c4a01d3_14 (e : Evidence) :
    review check_6e6f0c4a01d3_14 e = .missing ↔ gap check_6e6f0c4a01d3_14 e :=
  gap_iff check_6e6f0c4a01d3_14 e
example : tests check_6e6f0c4a01d3_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十五条（节选）　未确定使用权的国家所有的草原，由市、县（市、区）人民政府登记造册，
办理管理主体
-/
def check_d2b66277f2e8_15 : Rule := ⟨"未确定使用权的国家所有的草原，", "市、县（市、区）人民政府", .administer, "登记造册", false, false⟩
theorem rule_d2b66277f2e8_15 (e : Evidence) :
    review check_d2b66277f2e8_15 e = .missing ↔ gap check_d2b66277f2e8_15 e :=
  gap_iff check_d2b66277f2e8_15 e
example : tests check_d2b66277f2e8_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
