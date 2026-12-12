import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第八条（节选）　对在城市市容和环境卫生工作中做出显著成绩的单位和个人，由市、县（市、区）人民政府给予奖励。
办理管理主体
-/
def check_f98936faa82b_8 : Rule := ⟨"对在城市市容和环境卫生工作中做出显著成绩的单位和个人，", "市、县（市、区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_f98936faa82b_8 (e : Evidence) :
    review check_f98936faa82b_8 e = .missing ↔ gap check_f98936faa82b_8 e :=
  gap_iff check_f98936faa82b_8 e
example : tests check_f98936faa82b_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第九条（节选）　待建地块，由产权单位负责；
办理管理主体
-/
def check_f98936faa82b_9 : Rule := ⟨"待建地块，", "产权单位", .administer, "负责", false, false⟩
theorem rule_f98936faa82b_9 (e : Evidence) :
    review check_f98936faa82b_9 e = .missing ↔ gap check_f98936faa82b_9 e :=
  gap_iff check_f98936faa82b_9 e
example : tests check_f98936faa82b_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
