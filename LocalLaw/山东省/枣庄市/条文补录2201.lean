import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第九条（节选）　乡道规划、村道规划由区（市）交通运输主管部门协助镇人民政府、街道办事处组织编制，
组织实施主体
-/
def check_896bd4a8338d_9 : Rule := ⟨"乡道规划、村道规划", "区（市）交通运输主管部门协助镇人民政府、街道办事处", .organize, "组织编制", false, false⟩
theorem rule_896bd4a8338d_9 (e : Evidence) :
    review check_896bd4a8338d_9 e = .missing ↔ gap check_896bd4a8338d_9 e :=
  gap_iff check_896bd4a8338d_9 e
example : tests check_896bd4a8338d_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三十七条（节选）　农村公路养护作业临时用地、砂石料场以及因养护需要挖砂、采石、取土、取水的，由区（市）人民政府、镇人民政府、街道办事处统筹解决，
组织实施主体
-/
def check_896bd4a8338d_37 : Rule := ⟨"农村公路养护作业临时用地、砂石料场以及因养护需要挖砂、采石、取土、取水的，", "区（市）人民政府、镇人民政府、街道办事处", .organize, "统筹解决", false, false⟩
theorem rule_896bd4a8338d_37 (e : Evidence) :
    review check_896bd4a8338d_37 e = .missing ↔ gap check_896bd4a8338d_37 e :=
  gap_iff check_896bd4a8338d_37 e
example : tests check_896bd4a8338d_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五十条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_1a1ff0c24bb8_50 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_1a1ff0c24bb8_50 (e : Evidence) :
    review check_1a1ff0c24bb8_50 e = .missing ↔ gap check_1a1ff0c24bb8_50 e :=
  gap_iff check_1a1ff0c24bb8_50 e
example : tests check_1a1ff0c24bb8_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第七条（节选）　环城绿道的建设、管理和维护费用由区（市）人民政府承担，
办理管理主体
-/
def check_dfeeb3f234f6_7 : Rule := ⟨"环城绿道的建设、管理和维护费用", "区（市）人民政府", .administer, "承担", false, false⟩
theorem rule_dfeeb3f234f6_7 (e : Evidence) :
    review check_dfeeb3f234f6_7 e = .missing ↔ gap check_dfeeb3f234f6_7 e :=
  gap_iff check_dfeeb3f234f6_7 e
example : tests check_dfeeb3f234f6_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第八条（节选）　具体补偿办法由市人民政府另行制定。
制定编制主体
-/
def check_c4070f56d359_8 : Rule := ⟨"具体补偿办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c4070f56d359_8 (e : Evidence) :
    review check_c4070f56d359_8 e = .missing ↔ gap check_c4070f56d359_8 e :=
  gap_iff check_c4070f56d359_8 e
example : tests check_c4070f56d359_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
