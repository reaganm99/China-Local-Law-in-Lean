import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十二条（节选）　立法项目库由市人民代表大会常务委员会法制工作机构负责项目征集、汇总、筛选入库和动态管理。
办理管理主体
-/
def check_2a8025cadf57_12 : Rule := ⟨"立法项目库", "市人民代表大会常务委员会法制工作机构", .administer, "负责项目征集、汇总、筛选入库和动态管理", false, false⟩
theorem rule_2a8025cadf57_12 (e : Evidence) :
    review check_2a8025cadf57_12 e = .missing ↔ gap check_2a8025cadf57_12 e :=
  gap_iff check_2a8025cadf57_12 e
example : tests check_2a8025cadf57_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十五条（节选）　排水与污水处理设施验收合格移交前，由建设单位负责维护管理。
办理管理主体
-/
def check_a17d194bf51c_35 : Rule := ⟨"排水与污水处理设施验收合格移交前，", "建设单位", .administer, "负责维护管理", false, false⟩
theorem rule_a17d194bf51c_35 (e : Evidence) :
    review check_a17d194bf51c_35 e = .missing ↔ gap check_a17d194bf51c_35 e :=
  gap_iff check_a17d194bf51c_35 e
example : tests check_a17d194bf51c_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第十三条（节选）　村庄规划由镇人民政府组织编制。
组织实施主体
-/
def check_598401ebae92_13 : Rule := ⟨"村庄规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_598401ebae92_13 (e : Evidence) :
    review check_598401ebae92_13 e = .missing ↔ gap check_598401ebae92_13 e :=
  gap_iff check_598401ebae92_13 e
example : tests check_598401ebae92_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
