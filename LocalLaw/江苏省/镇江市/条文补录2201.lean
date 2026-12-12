import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第十四条（节选）　物业服务企业退出的，新物业服务企业进入前，由建设单位承担相应管理责任。
办理管理主体
-/
def check_d7f796a17a9e_14 : Rule := ⟨"物业服务企业退出的，新物业服务企业进入前，", "建设单位", .administer, "承担相应管理责任", false, false⟩
theorem rule_d7f796a17a9e_14 (e : Evidence) :
    review check_d7f796a17a9e_14 e = .missing ↔ gap check_d7f796a17a9e_14 e :=
  gap_iff check_d7f796a17a9e_14 e
example : tests check_d7f796a17a9e_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第二十一条（节选）　村道的公路用地和建筑控制区的具体范围由辖市（区）人民政府确定并向社会公告。
决定审批主体
-/
def check_55469f52a95f_21 : Rule := ⟨"村道的公路用地和建筑控制区的具体范围", "辖市（区）人民政府", .decide, "确定并向社会公告", false, false⟩
theorem rule_55469f52a95f_21 (e : Evidence) :
    review check_55469f52a95f_21 e = .missing ↔ gap check_55469f52a95f_21 e :=
  gap_iff check_55469f52a95f_21 e
example : tests check_55469f52a95f_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第九条（节选）　立法规划、立法计划在执行过程中需要调整的，由主任会议决定。
决定审批主体
-/
def check_a006f5967c82_9 : Rule := ⟨"立法规划、立法计划在执行过程中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_a006f5967c82_9 (e : Evidence) :
    review check_a006f5967c82_9 e = .missing ↔ gap check_a006f5967c82_9 e :=
  gap_iff check_a006f5967c82_9 e
example : tests check_a006f5967c82_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_a006f5967c82_30 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_a006f5967c82_30 (e : Evidence) :
    review check_a006f5967c82_30 e = .missing ↔ gap check_a006f5967c82_30 e :=
  gap_iff check_a006f5967c82_30 e
example : tests check_a006f5967c82_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十四条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_a006f5967c82_34 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_a006f5967c82_34 (e : Evidence) :
    review check_a006f5967c82_34 e = .missing ↔ gap check_a006f5967c82_34 e :=
  gap_iff check_a006f5967c82_34 e
example : tests check_a006f5967c82_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第八条（节选）　网格事项实行准入、退出的动态调整机制，调整的具体办法由市网格化治理机构制定。
制定编制主体
-/
def check_93acef6c4369_8 : Rule := ⟨"网格事项实行准入、退出的动态调整机制，调整的具体办法", "市网格化治理机构", .prepare, "制定", false, false⟩
theorem rule_93acef6c4369_8 (e : Evidence) :
    review check_93acef6c4369_8 e = .missing ↔ gap check_93acef6c4369_8 e :=
  gap_iff check_93acef6c4369_8 e
example : tests check_93acef6c4369_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第二十一条（节选）　城乡网格化社会治理工作经费由县级市（区）人民政府、镇人民政府、街道办事处统筹保障，
组织实施主体
-/
def check_93acef6c4369_21 : Rule := ⟨"城乡网格化社会治理工作经费", "县级市（区）人民政府、镇人民政府、街道办事处", .organize, "统筹保障", false, false⟩
theorem rule_93acef6c4369_21 (e : Evidence) :
    review check_93acef6c4369_21 e = .missing ↔ gap check_93acef6c4369_21 e :=
  gap_iff check_93acef6c4369_21 e
example : tests check_93acef6c4369_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第二十二条（节选）　网格员薪酬保障、补助发放的具体办法由县级市（区）人民政府制定。
制定编制主体
-/
def check_93acef6c4369_22 : Rule := ⟨"网格员薪酬保障、补助发放的具体办法", "县级市（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_93acef6c4369_22 (e : Evidence) :
    review check_93acef6c4369_22 e = .missing ↔ gap check_93acef6c4369_22 e :=
  gap_iff check_93acef6c4369_22 e
example : tests check_93acef6c4369_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十九条（节选）　具体实施办法由市人民政府制定并公布。
制定编制主体
-/
def check_f497d4000a5c_29 : Rule := ⟨"具体实施办法", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_f497d4000a5c_29 (e : Evidence) :
    review check_f497d4000a5c_29 e = .missing ↔ gap check_f497d4000a5c_29 e :=
  gap_iff check_f497d4000a5c_29 e
example : tests check_f497d4000a5c_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第二十条（节选）　进入三山南山风景区的门票，由三山南山风景区管理机构负责出售。
办理管理主体
-/
def check_16454eef4f5d_20 : Rule := ⟨"进入三山南山风景区的门票，", "三山南山风景区管理机构", .administer, "负责出售", false, false⟩
theorem rule_16454eef4f5d_20 (e : Evidence) :
    review check_16454eef4f5d_20 e = .missing ↔ gap check_16454eef4f5d_20 e :=
  gap_iff check_16454eef4f5d_20 e
example : tests check_16454eef4f5d_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
