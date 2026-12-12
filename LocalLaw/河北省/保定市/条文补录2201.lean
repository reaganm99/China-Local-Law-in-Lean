import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十六条（节选）　配套建设的中小学校、幼儿园移交前由开发建设单位负责管理维护，
办理管理主体
-/
def check_8fee1b776d0f_36 : Rule := ⟨"配套建设的中小学校、幼儿园移交前", "开发建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_8fee1b776d0f_36 (e : Evidence) :
    review check_8fee1b776d0f_36 e = .missing ↔ gap check_8fee1b776d0f_36 e :=
  gap_iff check_8fee1b776d0f_36 e
example : tests check_8fee1b776d0f_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十九条（节选）　配套建设资金缴纳标准和管理使用办法由市、县级人民政府另行制定。
制定编制主体
-/
def check_8fee1b776d0f_39 : Rule := ⟨"配套建设资金缴纳标准和管理使用办法", "市、县级人民政府", .prepare, "制定", false, true⟩
theorem rule_8fee1b776d0f_39 (e : Evidence) :
    review check_8fee1b776d0f_39 e = .missing ↔ gap check_8fee1b776d0f_39 e :=
  gap_iff check_8fee1b776d0f_39 e
example : tests check_8fee1b776d0f_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十八条（节选）　优惠乘坐城市公共汽车的范围、条件、时段、标准等由市、县级人民政府制定。
制定编制主体
-/
def check_5d78b5f33c4b_28 : Rule := ⟨"优惠乘坐城市公共汽车的范围、条件、时段、标准等", "市、县级人民政府", .prepare, "制定", false, false⟩
theorem rule_5d78b5f33c4b_28 (e : Evidence) :
    review check_5d78b5f33c4b_28 e = .missing ↔ gap check_5d78b5f33c4b_28 e :=
  gap_iff check_5d78b5f33c4b_28 e
example : tests check_5d78b5f33c4b_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十一条（节选）　跨行政区域的，由共同的上一级市容和环境卫生行政主管部门确定。
决定审批主体
-/
def check_85481e54e05b_11 : Rule := ⟨"跨行政区域的，", "共同的上一级市容和环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_85481e54e05b_11 (e : Evidence) :
    review check_85481e54e05b_11 e = .missing ↔ gap check_85481e54e05b_11 e :=
  gap_iff check_85481e54e05b_11 e
example : tests check_85481e54e05b_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十五条（节选）　主要街道和重点区域的范围由市、县级人民政府确定并公布。
决定审批主体
-/
def check_85481e54e05b_15 : Rule := ⟨"主要街道和重点区域的范围", "市、县级人民政府", .decide, "确定并公布", false, false⟩
theorem rule_85481e54e05b_15 (e : Evidence) :
    review check_85481e54e05b_15 e = .missing ↔ gap check_85481e54e05b_15 e :=
  gap_iff check_85481e54e05b_15 e
example : tests check_85481e54e05b_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第六条（节选）　专家委员会为城市更新活动提供咨询、论证服务，其具体组成办法和工作规则由市、县级人民政府城市更新主管部门制定。
制定编制主体
-/
def check_37a0abc9ece6_6 : Rule := ⟨"专家委员会为城市更新活动提供咨询、论证服务，其具体组成办法和工作规则", "市、县级人民政府城市更新主管部门", .prepare, "制定", false, false⟩
theorem rule_37a0abc9ece6_6 (e : Evidence) :
    review check_37a0abc9ece6_6 e = .missing ↔ gap check_37a0abc9ece6_6 e :=
  gap_iff check_37a0abc9ece6_6 e
example : tests check_37a0abc9ece6_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十五条（节选）　河道的具体管理范围，由市、县级人民政府负责划定并向社会公布。
办理管理主体
-/
def check_75e68386fdae_15 : Rule := ⟨"河道的具体管理范围，", "市、县级人民政府", .administer, "负责划定并向社会公布", false, false⟩
theorem rule_75e68386fdae_15 (e : Evidence) :
    review check_75e68386fdae_15 e = .missing ↔ gap check_75e68386fdae_15 e :=
  gap_iff check_75e68386fdae_15 e
example : tests check_75e68386fdae_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十五条（节选）　护堤、护岸林木由河道管理单位组织营造和管理。
组织实施主体
-/
def check_75e68386fdae_25 : Rule := ⟨"护堤、护岸林木", "河道管理单位", .organize, "组织营造和管理", false, false⟩
theorem rule_75e68386fdae_25 (e : Evidence) :
    review check_75e68386fdae_25 e = .missing ↔ gap check_75e68386fdae_25 e :=
  gap_iff check_75e68386fdae_25 e
example : tests check_75e68386fdae_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第五条（节选）　具体边界由河北省人民政府确定并公布。
决定审批主体
-/
def check_4166e0b9b397_5 : Rule := ⟨"具体边界", "河北省人民政府", .decide, "确定并公布", false, false⟩
theorem rule_4166e0b9b397_5 (e : Evidence) :
    review check_4166e0b9b397_5 e = .missing ↔ gap check_4166e0b9b397_5 e :=
  gap_iff check_4166e0b9b397_5 e
example : tests check_4166e0b9b397_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十条（节选）　对保护和改善白洋淀上游生态环境有显著成绩的单位和个人，由市、县级人民政府给予奖励。
办理管理主体
-/
def check_78435a9a53f3_10 : Rule := ⟨"对保护和改善白洋淀上游生态环境有显著成绩的单位和个人，", "市、县级人民政府", .administer, "给予奖励", false, false⟩
theorem rule_78435a9a53f3_10 (e : Evidence) :
    review check_78435a9a53f3_10 e = .missing ↔ gap check_78435a9a53f3_10 e :=
  gap_iff check_78435a9a53f3_10 e
example : tests check_78435a9a53f3_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第五条（节选）　对禁牧工作中取得显著成绩的单位和个人，由市、县级人民政府给予奖励。
办理管理主体
-/
def check_c6b513582776_5 : Rule := ⟨"对禁牧工作中取得显著成绩的单位和个人，", "市、县级人民政府", .administer, "给予奖励", false, false⟩
theorem rule_c6b513582776_5 (e : Evidence) :
    review check_c6b513582776_5 e = .missing ↔ gap check_c6b513582776_5 e :=
  gap_iff check_c6b513582776_5 e
example : tests check_c6b513582776_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
