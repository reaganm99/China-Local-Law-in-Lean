import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十七条（节选）　住宅建设项目配建的中小学校、幼儿园移交前由建设单位负责管理维护，
办理管理主体
-/
def check_0262f14c67f1_37 : Rule := ⟨"住宅建设项目配建的中小学校、幼儿园移交前", "建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_0262f14c67f1_37 (e : Evidence) :
    review check_0262f14c67f1_37 e = .missing ↔ gap check_0262f14c67f1_37 e :=
  gap_iff check_0262f14c67f1_37 e
example : tests check_0262f14c67f1_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十条（节选）　致孤儿童纳入孤儿保障体系，由民政部门发放孤儿基本生活费。
办理管理主体
-/
def check_510a1c28f8af_30 : Rule := ⟨"致孤儿童纳入孤儿保障体系，", "民政部门", .administer, "发放孤儿基本生活费", false, false⟩
theorem rule_510a1c28f8af_30 (e : Evidence) :
    review check_510a1c28f8af_30 e = .missing ↔ gap check_510a1c28f8af_30 e :=
  gap_iff check_510a1c28f8af_30 e
example : tests check_510a1c28f8af_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
