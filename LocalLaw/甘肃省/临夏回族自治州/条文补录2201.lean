import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十六条（节选）　常务委员会会议审议通过的五年立法规划在实施过程中需要调整的，由主任会议决定，
决定审批主体
-/
def check_33bf3bc0a0e0_16 : Rule := ⟨"常务委员会会议审议通过的五年立法规划在实施过程中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_33bf3bc0a0e0_16 (e : Evidence) :
    review check_33bf3bc0a0e0_16 e = .missing ↔ gap check_33bf3bc0a0e0_16 e :=
  gap_iff check_33bf3bc0a0e0_16 e
example : tests check_33bf3bc0a0e0_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十七条（节选）　业主专有部分之外的，由相关专业经营单位承担。
办理管理主体
-/
def check_964f80f2700f_47 : Rule := ⟨"业主专有部分之外的，", "相关专业经营单位", .administer, "承担", false, false⟩
theorem rule_964f80f2700f_47 (e : Evidence) :
    review check_964f80f2700f_47 e = .missing ↔ gap check_964f80f2700f_47 e :=
  gap_iff check_964f80f2700f_47 e
example : tests check_964f80f2700f_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
