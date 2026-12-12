import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十二条（节选）　待建工地由产权单位负责；
办理管理主体
-/
def check_e96b4b3ef705_12 : Rule := ⟨"待建工地", "产权单位", .administer, "负责", false, false⟩
theorem rule_e96b4b3ef705_12 (e : Evidence) :
    review check_e96b4b3ef705_12 e = .missing ↔ gap check_e96b4b3ef705_12 e :=
  gap_iff check_e96b4b3ef705_12 e
example : tests check_e96b4b3ef705_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十三条（节选）　跨县（区）的由市市容环境卫生行政主管部门确定。
决定审批主体
-/
def check_e96b4b3ef705_13 : Rule := ⟨"跨县（区）的", "市市容环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_e96b4b3ef705_13 (e : Evidence) :
    review check_e96b4b3ef705_13 e = .missing ↔ gap check_e96b4b3ef705_13 e :=
  gap_iff check_e96b4b3ef705_13 e
example : tests check_e96b4b3ef705_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
