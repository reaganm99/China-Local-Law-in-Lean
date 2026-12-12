import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第八条（节选）　通过的五年立法规划和年度立法计划，由常务委员会向社会公布，
公告发布主体
-/
def check_f014f29b09b3_8 : Rule := ⟨"通过的五年立法规划和年度立法计划，", "常务委员会", .publish, "向社会公布", false, false⟩
theorem rule_f014f29b09b3_8 (e : Evidence) :
    review check_f014f29b09b3_8 e = .missing ↔ gap check_f014f29b09b3_8 e :=
  gap_iff check_f014f29b09b3_8 e
example : tests check_f014f29b09b3_8 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十五条（节选）　法制工作机构会同有关专门委员会根据具体情况，研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_f014f29b09b3_45 : Rule := ⟨"法制工作机构会同有关专门委员会根据具体情况，研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_f014f29b09b3_45 (e : Evidence) :
    review check_f014f29b09b3_45 e = .missing ↔ gap check_f014f29b09b3_45 e :=
  gap_iff check_f014f29b09b3_45 e
example : tests check_f014f29b09b3_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六十二条（节选）　常务委员会对规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_f014f29b09b3_62 : Rule := ⟨"常务委员会对规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_f014f29b09b3_62 (e : Evidence) :
    review check_f014f29b09b3_62 e = .missing ↔ gap check_f014f29b09b3_62 e :=
  gap_iff check_f014f29b09b3_62 e
example : tests check_f014f29b09b3_62 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
