import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第十二条（节选）　跨县（市、区）的，由市环境卫生行政主管部门确定。
决定审批主体
-/
def check_82213b7c4ea9_12 : Rule := ⟨"跨县（市、区）的，", "市环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_82213b7c4ea9_12 (e : Evidence) :
    review check_82213b7c4ea9_12 e = .missing ↔ gap check_82213b7c4ea9_12 e :=
  gap_iff check_82213b7c4ea9_12 e
example : tests check_82213b7c4ea9_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十四条（节选）　实行空气质量生态补偿制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_6706978b09b5_14 : Rule := ⟨"实行空气质量生态补偿制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6706978b09b5_14 (e : Evidence) :
    review check_6706978b09b5_14 e = .missing ↔ gap check_6706978b09b5_14 e :=
  gap_iff check_6706978b09b5_14 e
example : tests check_6706978b09b5_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
