import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三十二条（节选）　配套建设幼儿园移交前由开发建设单位负责管理维护，
办理管理主体
-/
def check_582952536ed1_32 : Rule := ⟨"配套建设幼儿园移交前", "开发建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_582952536ed1_32 (e : Evidence) :
    review check_582952536ed1_32 e = .missing ↔ gap check_582952536ed1_32 e :=
  gap_iff check_582952536ed1_32 e
example : tests check_582952536ed1_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五条（节选）　规划委员会的组成、议事规则由市、县人民政府制定。
制定编制主体
-/
def check_a828623c4362_5 : Rule := ⟨"规划委员会的组成、议事规则", "市、县人民政府", .prepare, "制定", false, false⟩
theorem rule_a828623c4362_5 (e : Evidence) :
    review check_a828623c4362_5 e = .missing ↔ gap check_a828623c4362_5 e :=
  gap_iff check_a828623c4362_5 e
example : tests check_a828623c4362_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第十一条（节选）　待建工地，由建设单位负责；
办理管理主体
-/
def check_b10c271d7b12_11 : Rule := ⟨"待建工地，", "建设单位", .administer, "负责", false, false⟩
theorem rule_b10c271d7b12_11 (e : Evidence) :
    review check_b10c271d7b12_11 e = .missing ↔ gap check_b10c271d7b12_11 e :=
  gap_iff check_b10c271d7b12_11 e
example : tests check_b10c271d7b12_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十五条（节选）　收费标准由市、县人民政府制定。
制定编制主体
-/
def check_b10c271d7b12_35 : Rule := ⟨"收费标准", "市、县人民政府", .prepare, "制定", false, false⟩
theorem rule_b10c271d7b12_35 (e : Evidence) :
    review check_b10c271d7b12_35 e = .missing ↔ gap check_b10c271d7b12_35 e :=
  gap_iff check_b10c271d7b12_35 e
example : tests check_b10c271d7b12_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二条（节选）　实施城市生活垃圾分类管理的具体区域，由市、县人民政府确定，
决定审批主体
-/
def check_7c1199979800_2 : Rule := ⟨"实施城市生活垃圾分类管理的具体区域，", "市、县人民政府", .decide, "确定", false, false⟩
theorem rule_7c1199979800_2 (e : Evidence) :
    review check_7c1199979800_2 e = .missing ↔ gap check_7c1199979800_2 e :=
  gap_iff check_7c1199979800_2 e
example : tests check_7c1199979800_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第四条（节选）　公路边沟、未纳入河湖长制管理的人工水系等，由管理单位承担黑臭水体防治责任。
办理管理主体
-/
def check_eef22d6a95b2_4 : Rule := ⟨"公路边沟、未纳入河湖长制管理的人工水系等，", "管理单位", .administer, "承担黑臭水体防治责任", false, false⟩
theorem rule_eef22d6a95b2_4 (e : Evidence) :
    review check_eef22d6a95b2_4 e = .missing ↔ gap check_eef22d6a95b2_4 e :=
  gap_iff check_eef22d6a95b2_4 e
example : tests check_eef22d6a95b2_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
