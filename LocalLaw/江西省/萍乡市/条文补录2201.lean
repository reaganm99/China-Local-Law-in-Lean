import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第五条（节选）　奖励的具体办法由市、县（区）人民政府制定。
制定编制主体
-/
def check_4d6c492a59f3_5 : Rule := ⟨"奖励的具体办法", "市、县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_4d6c492a59f3_5 (e : Evidence) :
    review check_4d6c492a59f3_5 e = .missing ↔ gap check_4d6c492a59f3_5 e :=
  gap_iff check_4d6c492a59f3_5 e
example : tests check_4d6c492a59f3_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第六条（节选）　本市市容和环境卫生工作实行责任区制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_8af785fc3947_6 : Rule := ⟨"本市市容和环境卫生工作实行责任区制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_8af785fc3947_6 (e : Evidence) :
    review check_8af785fc3947_6 e = .missing ↔ gap check_8af785fc3947_6 e :=
  gap_iff check_8af785fc3947_6 e
example : tests check_8af785fc3947_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
