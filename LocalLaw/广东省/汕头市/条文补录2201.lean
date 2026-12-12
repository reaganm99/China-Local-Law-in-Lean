import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十一条（节选）　专利扶持资金的管理办法由市、区（县）人民政府另行规定。
制定编制主体
-/
def check_6ee21cddb671_21 : Rule := ⟨"专利扶持资金的管理办法", "市、区（县）人民政府", .prepare, "规定", false, true⟩
theorem rule_6ee21cddb671_21 (e : Evidence) :
    review check_6ee21cddb671_21 e = .missing ↔ gap check_6ee21cddb671_21 e :=
  gap_iff check_6ee21cddb671_21 e
example : tests check_6ee21cddb671_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第八条（节选）　常务委员会会议的议程，由主任会议提出草案，
制定编制主体
-/
def check_bc010170df86_8 : Rule := ⟨"常务委员会会议的议程，", "主任会议", .prepare, "提出草案", false, false⟩
theorem rule_bc010170df86_8 (e : Evidence) :
    review check_bc010170df86_8 e = .missing ↔ gap check_bc010170df86_8 e :=
  gap_iff check_bc010170df86_8 e
example : tests check_bc010170df86_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十五条（节选）　执法检查报告由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_bc010170df86_35 : Rule := ⟨"执法检查报告", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_bc010170df86_35 (e : Evidence) :
    review check_bc010170df86_35 e = .missing ↔ gap check_bc010170df86_35 e :=
  gap_iff check_bc010170df86_35 e
example : tests check_bc010170df86_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第五十三条（节选）　常务委员会通过的决议、决定，由常务委员会公布。
公告发布主体
-/
def check_bc010170df86_53 : Rule := ⟨"常务委员会通过的决议、决定，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_bc010170df86_53 (e : Evidence) :
    review check_bc010170df86_53 e = .missing ↔ gap check_bc010170df86_53 e :=
  gap_iff check_bc010170df86_53 e
example : tests check_bc010170df86_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十三条（节选）　结算水表及结算水表之前的供水设施由供水企业负责管理维护，
办理管理主体
-/
def check_1483ca679844_13 : Rule := ⟨"结算水表及结算水表之前的供水设施", "供水企业", .administer, "负责管理维护", false, false⟩
theorem rule_1483ca679844_13 (e : Evidence) :
    review check_1483ca679844_13 e = .missing ↔ gap check_1483ca679844_13 e :=
  gap_iff check_1483ca679844_13 e
example : tests check_1483ca679844_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十六条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_1483ca679844_16 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1483ca679844_16 (e : Evidence) :
    review check_1483ca679844_16 e = .missing ↔ gap check_1483ca679844_16 e :=
  gap_iff check_1483ca679844_16 e
example : tests check_1483ca679844_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第九条（节选）　潮剧保护传承经费的使用办法，由市、区（县）人民政府制定。
制定编制主体
-/
def check_9eb90714e863_9 : Rule := ⟨"潮剧保护传承经费的使用办法，", "市、区（县）人民政府", .prepare, "制定", false, false⟩
theorem rule_9eb90714e863_9 (e : Evidence) :
    review check_9eb90714e863_9 e = .missing ↔ gap check_9eb90714e863_9 e :=
  gap_iff check_9eb90714e863_9 e
example : tests check_9eb90714e863_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十五条（节选）　市人民政府提出的法规案，由市人民政府组织起草。
组织实施主体
-/
def check_93fd6904b1ab_15 : Rule := ⟨"市人民政府提出的法规案，", "市人民政府", .organize, "组织起草", false, false⟩
theorem rule_93fd6904b1ab_15 (e : Evidence) :
    review check_93fd6904b1ab_15 e = .missing ↔ gap check_93fd6904b1ab_15 e :=
  gap_iff check_93fd6904b1ab_15 e
example : tests check_93fd6904b1ab_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十条（节选）　属于审判、检察工作方面的，由市中级人民法院或市人民检察院组织协调；
组织实施主体
-/
def check_93fd6904b1ab_20 : Rule := ⟨"属于审判、检察工作方面的，", "市中级人民法院或市人民检察院", .organize, "组织协调", false, false⟩
theorem rule_93fd6904b1ab_20 (e : Evidence) :
    review check_93fd6904b1ab_20 e = .missing ↔ gap check_93fd6904b1ab_20 e :=
  gap_iff check_93fd6904b1ab_20 e
example : tests check_93fd6904b1ab_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十七条（节选）　对法规案的处理，由主任会议决定。
决定审批主体
-/
def check_93fd6904b1ab_27 : Rule := ⟨"对法规案的处理，", "主任会议", .decide, "决定", false, false⟩
theorem rule_93fd6904b1ab_27 (e : Evidence) :
    review check_93fd6904b1ab_27 e = .missing ↔ gap check_93fd6904b1ab_27 e :=
  gap_iff check_93fd6904b1ab_27 e
example : tests check_93fd6904b1ab_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十九条（节选）　法制委员会根据审议意见进行修改，提出法规草案表决稿，由主任会议决定提请全体会议表决。
决定审批主体
-/
def check_93fd6904b1ab_39 : Rule := ⟨"法制委员会根据审议意见进行修改，提出法规草案表决稿，", "主任会议", .decide, "决定提请全体会议表决", false, false⟩
theorem rule_93fd6904b1ab_39 (e : Evidence) :
    review check_93fd6904b1ab_39 e = .missing ↔ gap check_93fd6904b1ab_39 e :=
  gap_iff check_93fd6904b1ab_39 e
example : tests check_93fd6904b1ab_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第三十八条（节选）　联席会议的日常工作由市人民政府生态环境主管部门负责。
办理管理主体
-/
def check_1a86ba00de2b_38 : Rule := ⟨"联席会议的日常工作", "市人民政府生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_1a86ba00de2b_38 (e : Evidence) :
    review check_1a86ba00de2b_38 e = .missing ↔ gap check_1a86ba00de2b_38 e :=
  gap_iff check_1a86ba00de2b_38 e
example : tests check_1a86ba00de2b_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
