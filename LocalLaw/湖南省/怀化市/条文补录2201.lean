import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十四条（节选）　立法规划和年度立法计划在实施过程中需要部分调整的，由主任会议决定。
决定审批主体
-/
def check_11f709295a9f_34 : Rule := ⟨"立法规划和年度立法计划在实施过程中需要部分调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_11f709295a9f_34 (e : Evidence) :
    review check_11f709295a9f_34 e = .missing ↔ gap check_11f709295a9f_34 e :=
  gap_iff check_11f709295a9f_34 e
example : tests check_11f709295a9f_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十五条（节选）　地方性法规草案一般由市人民政府负责起草。
办理管理主体
-/
def check_11f709295a9f_35 : Rule := ⟨"地方性法规草案一般", "市人民政府", .administer, "负责起草", false, false⟩
theorem rule_11f709295a9f_35 (e : Evidence) :
    review check_11f709295a9f_35 e = .missing ↔ gap check_11f709295a9f_35 e :=
  gap_iff check_11f709295a9f_35 e
example : tests check_11f709295a9f_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十七条（节选）　对规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_11f709295a9f_47 : Rule := ⟨"对规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_11f709295a9f_47 (e : Evidence) :
    review check_11f709295a9f_47 e = .missing ↔ gap check_11f709295a9f_47 e :=
  gap_iff check_11f709295a9f_47 e
example : tests check_11f709295a9f_47 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第十九条（节选）　无法确定批准机关的，由乡（镇）人民政府批准收回。
决定审批主体
-/
def check_b4ed4de3f226_19 : Rule := ⟨"无法确定批准机关的，", "乡（镇）人民政府", .decide, "批准收回", false, false⟩
theorem rule_b4ed4de3f226_19 (e : Evidence) :
    review check_b4ed4de3f226_19 e = .missing ↔ gap check_b4ed4de3f226_19 e :=
  gap_iff check_b4ed4de3f226_19 e
example : tests check_b4ed4de3f226_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
