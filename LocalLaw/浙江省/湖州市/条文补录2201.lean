import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第九条（节选）　经依法批准临时占用公共区域举办活动的，由活动举办单位负责。
办理管理主体
-/
def check_772446791586_9 : Rule := ⟨"经依法批准临时占用公共区域举办活动的，", "活动举办单位", .administer, "负责", false, false⟩
theorem rule_772446791586_9 (e : Evidence) :
    review check_772446791586_9 e = .missing ↔ gap check_772446791586_9 e :=
  gap_iff check_772446791586_9 e
example : tests check_772446791586_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第十二条（节选）　湖笔制作技艺传承人评定管理的具体办法由市文化广电旅游主管部门制定并公布。
制定编制主体
-/
def check_c360b4b296aa_12 : Rule := ⟨"湖笔制作技艺传承人评定管理的具体办法", "市文化广电旅游主管部门", .prepare, "制定并公布", false, false⟩
theorem rule_c360b4b296aa_12 (e : Evidence) :
    review check_c360b4b296aa_12 e = .missing ↔ gap check_c360b4b296aa_12 e :=
  gap_iff check_c360b4b296aa_12 e
example : tests check_c360b4b296aa_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
