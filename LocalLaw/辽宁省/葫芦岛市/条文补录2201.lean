import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第九条（节选）　停建、缓建、尚未施工的工地，由建设单位负责；
办理管理主体
-/
def check_91534527b6ac_9 : Rule := ⟨"停建、缓建、尚未施工的工地，", "建设单位", .administer, "负责", false, false⟩
theorem rule_91534527b6ac_9 (e : Evidence) :
    review check_91534527b6ac_9 e = .missing ↔ gap check_91534527b6ac_9 e :=
  gap_iff check_91534527b6ac_9 e
example : tests check_91534527b6ac_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十条（节选）　环境卫生作业规范由市人民政府环境卫生主管部门制定。
制定编制主体
-/
def check_91534527b6ac_30 : Rule := ⟨"环境卫生作业规范", "市人民政府环境卫生主管部门", .prepare, "制定", false, false⟩
theorem rule_91534527b6ac_30 (e : Evidence) :
    review check_91534527b6ac_30 e = .missing ↔ gap check_91534527b6ac_30 e :=
  gap_iff check_91534527b6ac_30 e
example : tests check_91534527b6ac_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
