import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_7867c84ff0fc_20 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_7867c84ff0fc_20 (e : Evidence) :
    review check_7867c84ff0fc_20 e = .missing ↔ gap check_7867c84ff0fc_20 e :=
  gap_iff check_7867c84ff0fc_20 e
example : tests check_7867c84ff0fc_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十三条（节选）　市人民代表大会会议补选时，补选程序和方式由大会全体会议决定。
决定审批主体
-/
def check_7867c84ff0fc_43 : Rule := ⟨"市人民代表大会会议补选时，补选程序和方式", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_7867c84ff0fc_43 (e : Evidence) :
    review check_7867c84ff0fc_43 e = .missing ↔ gap check_7867c84ff0fc_43 e :=
  gap_iff check_7867c84ff0fc_43 e
example : tests check_7867c84ff0fc_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十一条（节选）　市人民政府有关部门提出立法项目建议的，由市司法行政部门组织审查，
组织实施主体
-/
def check_cfaec50ad22c_41 : Rule := ⟨"市人民政府有关部门提出立法项目建议的，", "市司法行政部门", .organize, "组织审查", false, false⟩
theorem rule_cfaec50ad22c_41 (e : Evidence) :
    review check_cfaec50ad22c_41 e = .missing ↔ gap check_cfaec50ad22c_41 e :=
  gap_iff check_cfaec50ad22c_41 e
example : tests check_cfaec50ad22c_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十条（节选）　街道议事代表的产生实行民主推荐，其结构、选任、退出以及议事规则等由区人大常委会制定。
制定编制主体
-/
def check_896356ca6346_10 : Rule := ⟨"街道议事代表的产生实行民主推荐，其结构、选任、退出以及议事规则等", "区人大常委会", .prepare, "制定", false, false⟩
theorem rule_896356ca6346_10 (e : Evidence) :
    review check_896356ca6346_10 e = .missing ↔ gap check_896356ca6346_10 e :=
  gap_iff check_896356ca6346_10 e
example : tests check_896356ca6346_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第六条（节选）　城市总体规划由市人民政府组织编制，
组织实施主体
-/
def check_19c1c03c1a7a_6 : Rule := ⟨"城市总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_19c1c03c1a7a_6 (e : Evidence) :
    review check_19c1c03c1a7a_6 e = .missing ↔ gap check_19c1c03c1a7a_6 e :=
  gap_iff check_19c1c03c1a7a_6 e
example : tests check_19c1c03c1a7a_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十七条（节选）　尚未移交的，由建设单位负责。
办理管理主体
-/
def check_bf6d1108ee5d_17 : Rule := ⟨"尚未移交的，", "建设单位", .administer, "负责", false, false⟩
theorem rule_bf6d1108ee5d_17 (e : Evidence) :
    review check_bf6d1108ee5d_17 e = .missing ↔ gap check_bf6d1108ee5d_17 e :=
  gap_iff check_bf6d1108ee5d_17 e
example : tests check_bf6d1108ee5d_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第二十四条（节选）　移植、砍伐树木不满十株的，由区城市绿化主管部门批准；
决定审批主体
-/
def check_bf6d1108ee5d_24 : Rule := ⟨"移植、砍伐树木不满十株的，", "区城市绿化主管部门", .decide, "批准", false, false⟩
theorem rule_bf6d1108ee5d_24 (e : Evidence) :
    review check_bf6d1108ee5d_24 e = .missing ↔ gap check_bf6d1108ee5d_24 e :=
  gap_iff check_bf6d1108ee5d_24 e
example : tests check_bf6d1108ee5d_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
