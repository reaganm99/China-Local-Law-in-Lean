import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三十二条（节选）　配套建设的中小学校、幼儿园移交前由开发建设单位负责管理维护，
办理管理主体
-/
def check_27540e950a77_32 : Rule := ⟨"配套建设的中小学校、幼儿园移交前", "开发建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_27540e950a77_32 (e : Evidence) :
    review check_27540e950a77_32 e = .missing ↔ gap check_27540e950a77_32 e :=
  gap_iff check_27540e950a77_32 e
example : tests check_27540e950a77_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十二条（节选）　历史建筑普查、申报、认定和公布的具体办法，由市人民政府制定。
制定编制主体
-/
def check_453af2a7422d_12 : Rule := ⟨"历史建筑普查、申报、认定和公布的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_453af2a7422d_12 (e : Evidence) :
    review check_453af2a7422d_12 e = .missing ↔ gap check_453af2a7422d_12 e :=
  gap_iff check_453af2a7422d_12 e
example : tests check_453af2a7422d_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十三条（节选）　立法计划的项目需要个别调整的，由市人民代表大会常务委员会主任会议决定。
决定审批主体
-/
def check_8197d3d17f94_13 : Rule := ⟨"立法计划的项目需要个别调整的，", "市人民代表大会常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_8197d3d17f94_13 (e : Evidence) :
    review check_8197d3d17f94_13 e = .missing ↔ gap check_8197d3d17f94_13 e :=
  gap_iff check_8197d3d17f94_13 e
example : tests check_8197d3d17f94_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十条（节选）　兼职网格员由乡镇人民政府、街道办事处确定，
决定审批主体
-/
def check_049aef27d1f1_10 : Rule := ⟨"兼职网格员", "乡镇人民政府、街道办事处", .decide, "确定", false, false⟩
theorem rule_049aef27d1f1_10 (e : Evidence) :
    review check_049aef27d1f1_10 e = .missing ↔ gap check_049aef27d1f1_10 e :=
  gap_iff check_049aef27d1f1_10 e
example : tests check_049aef27d1f1_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十五条（节选）　在禁煤区内，城乡居民生活燃用散煤的，由乡（镇）人民政府、街道办事处责令改正。
责令改正主体
-/
def check_e4025a4eb01d_15 : Rule := ⟨"在禁煤区内，城乡居民生活燃用散煤的，", "乡（镇）人民政府、街道办事处", .orderCorrection, "责令改正", false, false⟩
theorem rule_e4025a4eb01d_15 (e : Evidence) :
    review check_e4025a4eb01d_15 e = .missing ↔ gap check_e4025a4eb01d_15 e :=
  gap_iff check_e4025a4eb01d_15 e
example : tests check_e4025a4eb01d_15 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
