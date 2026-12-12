import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四十六条（节选）　常务委员会法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_64a97f9c26ef_46 : Rule := ⟨"常务委员会法制工作委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_64a97f9c26ef_46 (e : Evidence) :
    review check_64a97f9c26ef_46 e = .missing ↔ gap check_64a97f9c26ef_46 e :=
  gap_iff check_64a97f9c26ef_46 e
example : tests check_64a97f9c26ef_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第二十七条（节选）　移动、改建管廊附属设施所需费用由建设单位承担。
办理管理主体
-/
def check_b49acdd4bc7e_27 : Rule := ⟨"移动、改建管廊附属设施所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_b49acdd4bc7e_27 (e : Evidence) :
    review check_b49acdd4bc7e_27 e = .missing ↔ gap check_b49acdd4bc7e_27 e :=
  gap_iff check_b49acdd4bc7e_27 e
example : tests check_b49acdd4bc7e_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二条（节选）　实行城市化管理区域的具体范围，由县（区）人民政府确定并向社会公布，
决定审批主体
-/
def check_acc75c4018f7_2 : Rule := ⟨"实行城市化管理区域的具体范围，", "县（区）人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_acc75c4018f7_2 (e : Evidence) :
    review check_acc75c4018f7_2 e = .missing ↔ gap check_acc75c4018f7_2 e :=
  gap_iff check_acc75c4018f7_2 e
example : tests check_acc75c4018f7_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十一条（节选）　城市管理主管部门和有关行政管理部门履行城市管理的具体内容和执法事项，由市、县（区）人民政府依法确定。
决定审批主体
-/
def check_acc75c4018f7_11 : Rule := ⟨"城市管理主管部门和有关行政管理部门履行城市管理的具体内容和执法事项，", "市、县（区）人民政府", .decide, "确定", true, false⟩
theorem rule_acc75c4018f7_11 (e : Evidence) :
    review check_acc75c4018f7_11 e = .missing ↔ gap check_acc75c4018f7_11 e :=
  gap_iff check_acc75c4018f7_11 e
example : tests check_acc75c4018f7_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
