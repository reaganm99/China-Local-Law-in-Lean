import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五条（节选）　自治区人民代表大会会议每年至少举行一次，会议于第一季度举行，具体日期、地点由自治区人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_b0c84ee8f95e_5 : Rule := ⟨"自治区人民代表大会会议每年至少举行一次，会议于第一季度举行，具体日期、地点", "自治区人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_b0c84ee8f95e_5 (e : Evidence) :
    review check_b0c84ee8f95e_5 e = .missing ↔ gap check_b0c84ee8f95e_5 e :=
  gap_iff check_b0c84ee8f95e_5 e
example : tests check_b0c84ee8f95e_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十二条（节选）　自治区人民代表大会会议的有关准备事项、各项议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_b0c84ee8f95e_12 : Rule := ⟨"自治区人民代表大会会议的有关准备事项、各项议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_b0c84ee8f95e_12 (e : Evidence) :
    review check_b0c84ee8f95e_12 e = .missing ↔ gap check_b0c84ee8f95e_12 e :=
  gap_iff check_b0c84ee8f95e_12 e
example : tests check_b0c84ee8f95e_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十二条（节选）　旁听办法由自治区人民代表大会常务委员会另行规定。
制定编制主体
-/
def check_b0c84ee8f95e_22 : Rule := ⟨"旁听办法", "自治区人民代表大会常务委员会", .prepare, "规定", false, true⟩
theorem rule_b0c84ee8f95e_22 (e : Evidence) :
    review check_b0c84ee8f95e_22 e = .missing ↔ gap check_b0c84ee8f95e_22 e :=
  gap_iff check_b0c84ee8f95e_22 e
example : tests check_b0c84ee8f95e_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十四条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_b0c84ee8f95e_24 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_b0c84ee8f95e_24 (e : Evidence) :
    review check_b0c84ee8f95e_24 e = .missing ↔ gap check_b0c84ee8f95e_24 e :=
  gap_iff check_b0c84ee8f95e_24 e
example : tests check_b0c84ee8f95e_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十六条（节选）　工作报告由各代表团审议。
决定审批主体
-/
def check_b0c84ee8f95e_36 : Rule := ⟨"工作报告", "各代表团", .decide, "审议", false, false⟩
theorem rule_b0c84ee8f95e_36 (e : Evidence) :
    review check_b0c84ee8f95e_36 e = .missing ↔ gap check_b0c84ee8f95e_36 e :=
  gap_iff check_b0c84ee8f95e_36 e
example : tests check_b0c84ee8f95e_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六十九条（节选）　大会闭会期间，由自治区人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_b0c84ee8f95e_69 : Rule := ⟨"大会闭会期间，", "自治区人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_b0c84ee8f95e_69 (e : Evidence) :
    review check_b0c84ee8f95e_69 e = .missing ↔ gap check_b0c84ee8f95e_69 e :=
  gap_iff check_b0c84ee8f95e_69 e
example : tests check_b0c84ee8f95e_69 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第七十条（节选）　自治区人民代表大会通过的地方性法规，由主席团发布自治区人民代表大会公告予以公布。
公告发布主体
-/
def check_b0c84ee8f95e_70 : Rule := ⟨"自治区人民代表大会通过的地方性法规，", "主席团发布自治区人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_b0c84ee8f95e_70 (e : Evidence) :
    review check_b0c84ee8f95e_70 e = .missing ↔ gap check_b0c84ee8f95e_70 e :=
  gap_iff check_b0c84ee8f95e_70 e
example : tests check_b0c84ee8f95e_70 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十四条（节选）　具体考核和补偿办法由自治区人民政府制定。
制定编制主体
-/
def check_3d2ad24e5d8b_64 : Rule := ⟨"具体考核和补偿办法", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_3d2ad24e5d8b_64 (e : Evidence) :
    review check_3d2ad24e5d8b_64 e = .missing ↔ gap check_3d2ad24e5d8b_64 e :=
  gap_iff check_3d2ad24e5d8b_64 e
example : tests check_3d2ad24e5d8b_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十九条（节选）　自治区人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_0c4bde179be1_29 : Rule := ⟨"自治区人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_0c4bde179be1_29 (e : Evidence) :
    review check_0c4bde179be1_29 e = .missing ↔ gap check_0c4bde179be1_29 e :=
  gap_iff check_0c4bde179be1_29 e
example : tests check_0c4bde179be1_29 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十一条（节选）　自治区人民代表大会常务委员会主任会议向常务委员会提出的法规案，由常务委员会会议审议。
决定审批主体
-/
def check_0c4bde179be1_31 : Rule := ⟨"自治区人民代表大会常务委员会主任会议向常务委员会提出的法规案，", "常务委员会会议", .decide, "审议", false, false⟩
theorem rule_0c4bde179be1_31 (e : Evidence) :
    review check_0c4bde179be1_31 e = .missing ↔ gap check_0c4bde179be1_31 e :=
  gap_iff check_0c4bde179be1_31 e
example : tests check_0c4bde179be1_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十条（节选）　常务委员会通过的地方性法规由自治区人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_0c4bde179be1_50 : Rule := ⟨"常务委员会通过的地方性法规", "自治区人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_0c4bde179be1_50 (e : Evidence) :
    review check_0c4bde179be1_50 e = .missing ↔ gap check_0c4bde179be1_50 e :=
  gap_iff check_0c4bde179be1_50 e
example : tests check_0c4bde179be1_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十条（节选）　报请批准的自治条例、单行条例，由自治区人民代表大会常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0c4bde179be1_60 : Rule := ⟨"报请批准的自治条例、单行条例，", "自治区人民代表大会常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0c4bde179be1_60 (e : Evidence) :
    review check_0c4bde179be1_60 e = .missing ↔ gap check_0c4bde179be1_60 e :=
  gap_iff check_0c4bde179be1_60 e
example : tests check_0c4bde179be1_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第三十一条（节选）　处置费用按照粮食权属关系，由本级人民政府承担。
办理管理主体
-/
def check_81ffe1dcd294_31 : Rule := ⟨"处置费用按照粮食权属关系，", "本级人民政府", .administer, "承担", false, false⟩
theorem rule_81ffe1dcd294_31 (e : Evidence) :
    review check_81ffe1dcd294_31 e = .missing ↔ gap check_81ffe1dcd294_31 e :=
  gap_iff check_81ffe1dcd294_31 e
example : tests check_81ffe1dcd294_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十四条（节选）　经批准确定的城镇饮用水水源地和备用饮用水水源地，由自治区人民政府水行政主管部门编制饮用水水源地名录并向社会公布；
制定编制主体
-/
def check_7196138b4e4e_14 : Rule := ⟨"经批准确定的城镇饮用水水源地和备用饮用水水源地，", "自治区人民政府水行政主管部门", .prepare, "编制饮用水水源地名录并向社会公布", false, false⟩
theorem rule_7196138b4e4e_14 (e : Evidence) :
    review check_7196138b4e4e_14 e = .missing ↔ gap check_7196138b4e4e_14 e :=
  gap_iff check_7196138b4e4e_14 e
example : tests check_7196138b4e4e_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十六条（节选）　二级保护区以及准保护区的管理方式，由划定保护区的人民政府依法确定。
决定审批主体
-/
def check_7196138b4e4e_16 : Rule := ⟨"二级保护区以及准保护区的管理方式，", "划定保护区的人民政府", .decide, "确定", true, false⟩
theorem rule_7196138b4e4e_16 (e : Evidence) :
    review check_7196138b4e4e_16 e = .missing ↔ gap check_7196138b4e4e_16 e :=
  gap_iff check_7196138b4e4e_16 e
example : tests check_7196138b4e4e_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第二十一条（节选）　农村一千人以下五百人以上集中式供水的饮用水水源，由县级人民政府确定保护范围，
决定审批主体
-/
def check_7196138b4e4e_21 : Rule := ⟨"农村一千人以下五百人以上集中式供水的饮用水水源，", "县级人民政府", .decide, "确定保护范围", false, false⟩
theorem rule_7196138b4e4e_21 (e : Evidence) :
    review check_7196138b4e4e_21 e = .missing ↔ gap check_7196138b4e4e_21 e :=
  gap_iff check_7196138b4e4e_21 e
example : tests check_7196138b4e4e_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
