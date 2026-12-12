import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十三条（节选）　无法认定时，费用由土地使用权人或政府承担。
办理管理主体
-/
def check_4d5eaad957ba_23 : Rule := ⟨"无法认定时，费用", "土地使用权人或政府", .administer, "承担", false, false⟩
theorem rule_4d5eaad957ba_23 (e : Evidence) :
    review check_4d5eaad957ba_23 e = .missing ↔ gap check_4d5eaad957ba_23 e :=
  gap_iff check_4d5eaad957ba_23 e
example : tests check_4d5eaad957ba_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十二条（节选）　保修期满后的供热设施，由供热单位负责管理、维修和更换。
办理管理主体
-/
def check_8bd86154a2e1_12 : Rule := ⟨"保修期满后的供热设施，", "供热单位", .administer, "负责管理、维修和更换", false, false⟩
theorem rule_8bd86154a2e1_12 (e : Evidence) :
    review check_8bd86154a2e1_12 e = .missing ↔ gap check_8bd86154a2e1_12 e :=
  gap_iff check_8bd86154a2e1_12 e
example : tests check_8bd86154a2e1_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第八条（节选）　对在城市市容和环境卫生工作中成绩显著的单位和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_08bf0beaa2b4_8 : Rule := ⟨"对在城市市容和环境卫生工作中成绩显著的单位和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_08bf0beaa2b4_8 (e : Evidence) :
    review check_08bf0beaa2b4_8 e = .missing ↔ gap check_08bf0beaa2b4_8 e :=
  gap_iff check_08bf0beaa2b4_8 e
example : tests check_08bf0beaa2b4_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
