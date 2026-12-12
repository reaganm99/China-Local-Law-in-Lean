import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_b6a7b4277352_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_b6a7b4277352_6 (e : Evidence) :
    review check_b6a7b4277352_6 e = .missing ↔ gap check_b6a7b4277352_6 e :=
  gap_iff check_b6a7b4277352_6 e
example : tests check_b6a7b4277352_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十三条（节选）　旁听办法由市人民代表大会常务委员会制定。
制定编制主体
-/
def check_b6a7b4277352_23 : Rule := ⟨"旁听办法", "市人民代表大会常务委员会", .prepare, "制定", false, false⟩
theorem rule_b6a7b4277352_23 (e : Evidence) :
    review check_b6a7b4277352_23 e = .missing ↔ gap check_b6a7b4277352_23 e :=
  gap_iff check_b6a7b4277352_23 e
example : tests check_b6a7b4277352_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十五条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_b6a7b4277352_25 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_b6a7b4277352_25 (e : Evidence) :
    review check_b6a7b4277352_25 e = .missing ↔ gap check_b6a7b4277352_25 e :=
  gap_iff check_b6a7b4277352_25 e
example : tests check_b6a7b4277352_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十六条（节选）　捐赠建设的体育设施由受赠单位负责管理。
办理管理主体
-/
def check_b331c9de7f92_16 : Rule := ⟨"捐赠建设的体育设施", "受赠单位", .administer, "负责管理", false, false⟩
theorem rule_b331c9de7f92_16 (e : Evidence) :
    review check_b331c9de7f92_16 e = .missing ↔ gap check_b331c9de7f92_16 e :=
  gap_iff check_b331c9de7f92_16 e
example : tests check_b331c9de7f92_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第六十七条（节选）　常务委员会对法规作出的立法解释，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_832ca0ef4d41_67 : Rule := ⟨"常务委员会对法规作出的立法解释，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_832ca0ef4d41_67 (e : Evidence) :
    review check_832ca0ef4d41_67 e = .missing ↔ gap check_832ca0ef4d41_67 e :=
  gap_iff check_832ca0ef4d41_67 e
example : tests check_832ca0ef4d41_67 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十二条（节选）　跨行政区域的，由共同的上一级环境卫生主管部门确定。
决定审批主体
-/
def check_fd6de7a768f1_12 : Rule := ⟨"跨行政区域的，", "共同的上一级环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_fd6de7a768f1_12 (e : Evidence) :
    review check_fd6de7a768f1_12 e = .missing ↔ gap check_fd6de7a768f1_12 e :=
  gap_iff check_fd6de7a768f1_12 e
example : tests check_fd6de7a768f1_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十七条（节选）　实行大气污染防治违法行为举报奖励制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_d442be7e0010_17 : Rule := ⟨"实行大气污染防治违法行为举报奖励制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d442be7e0010_17 (e : Evidence) :
    review check_d442be7e0010_17 e = .missing ↔ gap check_d442be7e0010_17 e :=
  gap_iff check_d442be7e0010_17 e
example : tests check_d442be7e0010_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第十三条（节选）　文物建筑管理机构是该文物建筑的消防安全责任主体，未确定管理机构的文物建筑以及田野文物等无使用人的文物建筑，由各县（市、区）人民政府承担保护和管理责任。
办理管理主体
-/
def check_ba257292c685_13 : Rule := ⟨"文物建筑管理机构是该文物建筑的消防安全责任主体，未确定管理机构的文物建筑以及田野文物等无使用人的文物建筑，", "各县（市、区）人民政府", .administer, "承担保护和管理责任", false, false⟩
theorem rule_ba257292c685_13 (e : Evidence) :
    review check_ba257292c685_13 e = .missing ↔ gap check_ba257292c685_13 e :=
  gap_iff check_ba257292c685_13 e
example : tests check_ba257292c685_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十六条（节选）　拆迁费用由文物建筑所在地县（市、区）人民政府承担，
办理管理主体
-/
def check_ba257292c685_36 : Rule := ⟨"拆迁费用", "文物建筑所在地县（市、区）人民政府", .administer, "承担", false, false⟩
theorem rule_ba257292c685_36 (e : Evidence) :
    review check_ba257292c685_36 e = .missing ↔ gap check_ba257292c685_36 e :=
  gap_iff check_ba257292c685_36 e
example : tests check_ba257292c685_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十五条（节选）　历史遗留损毁土地和自然灾害损毁的土地，由市、区域内县级人民政府负责组织复垦。
办理管理主体
-/
def check_0653bb47e2a6_15 : Rule := ⟨"历史遗留损毁土地和自然灾害损毁的土地，", "市、区域内县级人民政府", .administer, "负责组织复垦", false, false⟩
theorem rule_0653bb47e2a6_15 (e : Evidence) :
    review check_0653bb47e2a6_15 e = .missing ↔ gap check_0653bb47e2a6_15 e :=
  gap_iff check_0653bb47e2a6_15 e
example : tests check_0653bb47e2a6_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十一条（节选）　县（市、区）饮用水水源保护区的划定，由有关县（市、区）人民政府提出划定方案，
制定编制主体
-/
def check_95c4083e6d74_11 : Rule := ⟨"县（市、区）饮用水水源保护区的划定，", "有关县（市、区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_95c4083e6d74_11 (e : Evidence) :
    review check_95c4083e6d74_11 e = .missing ↔ gap check_95c4083e6d74_11 e :=
  gap_iff check_95c4083e6d74_11 e
example : tests check_95c4083e6d74_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十三条（节选）　具体补偿办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_95c4083e6d74_13 : Rule := ⟨"具体补偿办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_95c4083e6d74_13 (e : Evidence) :
    review check_95c4083e6d74_13 e = .missing ↔ gap check_95c4083e6d74_13 e :=
  gap_iff check_95c4083e6d74_13 e
example : tests check_95c4083e6d74_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
