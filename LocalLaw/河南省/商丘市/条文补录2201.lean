import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第七条（节选）　名录保护管理的具体办法，由商丘市人民政府制定。
制定编制主体
-/
def check_a385226236e7_7 : Rule := ⟨"名录保护管理的具体办法，", "商丘市人民政府", .prepare, "制定", false, false⟩
theorem rule_a385226236e7_7 (e : Evidence) :
    review check_a385226236e7_7 e = .missing ↔ gap check_a385226236e7_7 e :=
  gap_iff check_a385226236e7_7 e
example : tests check_a385226236e7_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第三十四条（节选）　配套建设的中小学校、幼儿园移交前由建设单位负责管理维护，
办理管理主体
-/
def check_66a9bb86ca12_34 : Rule := ⟨"配套建设的中小学校、幼儿园移交前", "建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_66a9bb86ca12_34 (e : Evidence) :
    review check_66a9bb86ca12_34 e = .missing ↔ gap check_66a9bb86ca12_34 e :=
  gap_iff check_66a9bb86ca12_34 e
example : tests check_66a9bb86ca12_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第六条（节选）　人大代表联络站的名称、标识标牌的设置规范由市人大常委会代表工作机构制定。
制定编制主体
-/
def check_b7bcab7ca50f_6 : Rule := ⟨"人大代表联络站的名称、标识标牌的设置规范", "市人大常委会代表工作机构", .prepare, "制定", false, false⟩
theorem rule_b7bcab7ca50f_6 (e : Evidence) :
    review check_b7bcab7ca50f_6 e = .missing ↔ gap check_b7bcab7ca50f_6 e :=
  gap_iff check_b7bcab7ca50f_6 e
example : tests check_b7bcab7ca50f_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第十四条（节选）　城市公共消火栓由城市公共供水企业负责安装、维护、管理，
办理管理主体
-/
def check_ec39fe8976c3_14 : Rule := ⟨"城市公共消火栓", "城市公共供水企业", .administer, "负责安装、维护、管理", false, false⟩
theorem rule_ec39fe8976c3_14 (e : Evidence) :
    review check_ec39fe8976c3_14 e = .missing ↔ gap check_ec39fe8976c3_14 e :=
  gap_iff check_ec39fe8976c3_14 e
example : tests check_ec39fe8976c3_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第八条（节选）　实行物业管理的，由物业服务单位负责，
办理管理主体
-/
def check_a6c9aa1e22f1_8 : Rule := ⟨"实行物业管理的，", "物业服务单位", .administer, "负责", false, false⟩
theorem rule_a6c9aa1e22f1_8 (e : Evidence) :
    review check_a6c9aa1e22f1_8 e = .missing ↔ gap check_a6c9aa1e22f1_8 e :=
  gap_iff check_a6c9aa1e22f1_8 e
example : tests check_a6c9aa1e22f1_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第十四条（节选）　一般湿地的认定，由湿地所在地县（区）人民政府提出申请，
制定编制主体
-/
def check_7594c013bc0d_14 : Rule := ⟨"一般湿地的认定，", "湿地所在地县（区）人民政府", .prepare, "提出申请", false, false⟩
theorem rule_7594c013bc0d_14 (e : Evidence) :
    review check_7594c013bc0d_14 e = .missing ↔ gap check_7594c013bc0d_14 e :=
  gap_iff check_7594c013bc0d_14 e
example : tests check_7594c013bc0d_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
