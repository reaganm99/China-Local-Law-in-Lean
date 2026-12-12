import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十九条（节选）　各专门委员会提出的法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_d1e809aaf680_39 : Rule := ⟨"各专门委员会提出的法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_d1e809aaf680_39 (e : Evidence) :
    review check_d1e809aaf680_39 e = .missing ↔ gap check_d1e809aaf680_39 e :=
  gap_iff check_d1e809aaf680_39 e
example : tests check_d1e809aaf680_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十一条（节选）　市人民代表大会全体会议决定交常务委员会审议的法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_d1e809aaf680_41 : Rule := ⟨"市人民代表大会全体会议决定交常务委员会审议的法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_d1e809aaf680_41 (e : Evidence) :
    review check_d1e809aaf680_41 e = .missing ↔ gap check_d1e809aaf680_41 e :=
  gap_iff check_d1e809aaf680_41 e
example : tests check_d1e809aaf680_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十九条（节选）　常务委员会通过的地方性法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_d1e809aaf680_59 : Rule := ⟨"常务委员会通过的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_d1e809aaf680_59 (e : Evidence) :
    review check_d1e809aaf680_59 e = .missing ↔ gap check_d1e809aaf680_59 e :=
  gap_iff check_d1e809aaf680_59 e
example : tests check_d1e809aaf680_59 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十四条（节选）　地方性法规由常务委员会负责解释。
办理管理主体
-/
def check_d1e809aaf680_64 : Rule := ⟨"地方性法规", "常务委员会", .administer, "负责解释", false, false⟩
theorem rule_d1e809aaf680_64 (e : Evidence) :
    review check_d1e809aaf680_64 e = .missing ↔ gap check_d1e809aaf680_64 e :=
  gap_iff check_d1e809aaf680_64 e
example : tests check_d1e809aaf680_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第八条（节选）　会议日程由主任会议决定。
决定审批主体
-/
def check_b1cd00625b3f_8 : Rule := ⟨"会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_b1cd00625b3f_8 (e : Evidence) :
    review check_b1cd00625b3f_8 e = .missing ↔ gap check_b1cd00625b3f_8 e :=
  gap_iff check_b1cd00625b3f_8 e
example : tests check_b1cd00625b3f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第九条（节选）　居民小区实行物业管理的，由物业服务单位负责，
办理管理主体
-/
def check_0667f4dd3dec_9 : Rule := ⟨"居民小区实行物业管理的，", "物业服务单位", .administer, "负责", false, false⟩
theorem rule_0667f4dd3dec_9 (e : Evidence) :
    review check_0667f4dd3dec_9 e = .missing ↔ gap check_0667f4dd3dec_9 e :=
  gap_iff check_0667f4dd3dec_9 e
example : tests check_0667f4dd3dec_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十三条（节选）　网格长、网格员的选任配备、调整退出的具体办法，由县（市、区）网格化管理服务主管部门制定。
制定编制主体
-/
def check_0b076f2f1946_13 : Rule := ⟨"网格长、网格员的选任配备、调整退出的具体办法，", "县（市、区）网格化管理服务主管部门", .prepare, "制定", false, false⟩
theorem rule_0b076f2f1946_13 (e : Evidence) :
    review check_0b076f2f1946_13 e = .missing ↔ gap check_0b076f2f1946_13 e :=
  gap_iff check_0b076f2f1946_13 e
example : tests check_0b076f2f1946_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
