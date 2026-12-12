import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十一条（节选）　从本市申报并入选两院院士、海外高层次人才引进计划、国家高层次人才特殊支持计划、国家杰出青年科学基金、长江学者奖励计划等国家重点人才计划的人才，由市和县（市、区）人民政府给予奖励。
办理管理主体
-/
def check_dc288d5eb02b_31 : Rule := ⟨"从本市申报并入选两院院士、海外高层次人才引进计划、国家高层次人才特殊支持计划、国家杰出青年科学基金、长江学者奖励计划等国家重点人才计划的人才，", "市和县（市、区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_dc288d5eb02b_31 (e : Evidence) :
    review check_dc288d5eb02b_31 e = .missing ↔ gap check_dc288d5eb02b_31 e :=
  gap_iff check_dc288d5eb02b_31 e
example : tests check_dc288d5eb02b_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第二十条（节选）　承办单位提出的办理情况报告，由常务委员会主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_c2046ba81427_20 : Rule := ⟨"承办单位提出的办理情况报告，", "常务委员会主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_c2046ba81427_20 (e : Evidence) :
    review check_c2046ba81427_20 e = .missing ↔ gap check_c2046ba81427_20 e :=
  gap_iff check_c2046ba81427_20 e
example : tests check_c2046ba81427_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第八条（节选）　具体办法由市物业管理主管部门制定。
制定编制主体
-/
def check_2af68e9d832a_8 : Rule := ⟨"具体办法", "市物业管理主管部门", .prepare, "制定", false, false⟩
theorem rule_2af68e9d832a_8 (e : Evidence) :
    review check_2af68e9d832a_8 e = .missing ↔ gap check_2af68e9d832a_8 e :=
  gap_iff check_2af68e9d832a_8 e
example : tests check_2af68e9d832a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第十二条（节选）　业主大会议事规则和管理规约的示范文本由市物业管理主管部门制定。
制定编制主体
-/
def check_2af68e9d832a_12 : Rule := ⟨"业主大会议事规则和管理规约的示范文本", "市物业管理主管部门", .prepare, "制定", false, false⟩
theorem rule_2af68e9d832a_12 (e : Evidence) :
    review check_2af68e9d832a_12 e = .missing ↔ gap check_2af68e9d832a_12 e :=
  gap_iff check_2af68e9d832a_12 e
example : tests check_2af68e9d832a_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三十三条（节选）　在国家规定的保修期限内，物业由建设单位负责保修。
办理管理主体
-/
def check_2af68e9d832a_33 : Rule := ⟨"在国家规定的保修期限内，物业", "建设单位", .administer, "负责保修", false, false⟩
theorem rule_2af68e9d832a_33 (e : Evidence) :
    review check_2af68e9d832a_33 e = .missing ↔ gap check_2af68e9d832a_33 e :=
  gap_iff check_2af68e9d832a_33 e
example : tests check_2af68e9d832a_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五十条（节选）　老旧住宅小区的范围，由市、县级人民政府确定。
决定审批主体
-/
def check_2af68e9d832a_50 : Rule := ⟨"老旧住宅小区的范围，", "市、县级人民政府", .decide, "确定", false, false⟩
theorem rule_2af68e9d832a_50 (e : Evidence) :
    review check_2af68e9d832a_50 e = .missing ↔ gap check_2af68e9d832a_50 e :=
  gap_iff check_2af68e9d832a_50 e
example : tests check_2af68e9d832a_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十一条（节选）　立法规划、立法计划在执行过程中需要调整的，由主任会议决定。
决定审批主体
-/
def check_87603b381bc0_11 : Rule := ⟨"立法规划、立法计划在执行过程中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_87603b381bc0_11 (e : Evidence) :
    review check_87603b381bc0_11 e = .missing ↔ gap check_87603b381bc0_11 e :=
  gap_iff check_87603b381bc0_11 e
example : tests check_87603b381bc0_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十三条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_87603b381bc0_33 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_87603b381bc0_33 (e : Evidence) :
    review check_87603b381bc0_33 e = .missing ↔ gap check_87603b381bc0_33 e :=
  gap_iff check_87603b381bc0_33 e
example : tests check_87603b381bc0_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十七条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_87603b381bc0_37 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_87603b381bc0_37 (e : Evidence) :
    review check_87603b381bc0_37 e = .missing ↔ gap check_87603b381bc0_37 e :=
  gap_iff check_87603b381bc0_37 e
example : tests check_87603b381bc0_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第三条（节选）　风景区范围以江苏省人民政府批准的风景区总体规划确定的范围为准，由市人民政府向社会公布。
公告发布主体
-/
def check_a3db6795d574_3 : Rule := ⟨"风景区范围以江苏省人民政府批准的风景区总体规划确定的范围为准，", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_a3db6795d574_3 (e : Evidence) :
    review check_a3db6795d574_3 e = .missing ↔ gap check_a3db6795d574_3 e :=
  gap_iff check_a3db6795d574_3 e
example : tests check_a3db6795d574_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第二条（节选）　畜禽养殖专业户、畜禽散养户的认定标准由市人民政府公布。
公告发布主体
-/
def check_e4888f7058ec_2 : Rule := ⟨"畜禽养殖专业户、畜禽散养户的认定标准", "市人民政府", .publish, "公布", false, false⟩
theorem rule_e4888f7058ec_2 (e : Evidence) :
    review check_e4888f7058ec_2 e = .missing ↔ gap check_e4888f7058ec_2 e :=
  gap_iff check_e4888f7058ec_2 e
example : tests check_e4888f7058ec_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十九条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_e331550be6ae_29 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e331550be6ae_29 (e : Evidence) :
    review check_e331550be6ae_29 e = .missing ↔ gap check_e331550be6ae_29 e :=
  gap_iff check_e331550be6ae_29 e
example : tests check_e331550be6ae_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十二条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_e331550be6ae_32 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e331550be6ae_32 (e : Evidence) :
    review check_e331550be6ae_32 e = .missing ↔ gap check_e331550be6ae_32 e :=
  gap_iff check_e331550be6ae_32 e
example : tests check_e331550be6ae_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第三条（节选）　森林公园的范围以国务院林业主管部门批准的森林公园总体规划确定的范围为准，由市人民政府向社会公布。
公告发布主体
-/
def check_8ff9306daebf_3 : Rule := ⟨"森林公园的范围以国务院林业主管部门批准的森林公园总体规划确定的范围为准，", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_8ff9306daebf_3 (e : Evidence) :
    review check_8ff9306daebf_3 e = .missing ↔ gap check_8ff9306daebf_3 e :=
  gap_iff check_8ff9306daebf_3 e
example : tests check_8ff9306daebf_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
