import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二条（节选）　各河流、湖泊、水渠的具体名录及其保护的重点区域由市人民政府确定并公布。
决定审批主体
-/
def check_27ec65d568d8_2 : Rule := ⟨"各河流、湖泊、水渠的具体名录及其保护的重点区域", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_27ec65d568d8_2 (e : Evidence) :
    review check_27ec65d568d8_2 e = .missing ↔ gap check_27ec65d568d8_2 e :=
  gap_iff check_27ec65d568d8_2 e
example : tests check_27ec65d568d8_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第七条（节选）　市规划区所属乡、村庄的乡规划、村庄规划由乡镇人民政府组织编制，
组织实施主体
-/
def check_751fefcb07a5_7 : Rule := ⟨"市规划区所属乡、村庄的乡规划、村庄规划", "乡镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_751fefcb07a5_7 (e : Evidence) :
    review check_751fefcb07a5_7 e = .missing ↔ gap check_751fefcb07a5_7 e :=
  gap_iff check_751fefcb07a5_7 e
example : tests check_751fefcb07a5_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第九条（节选）　待建工地由产权单位负责；
办理管理主体
-/
def check_9835f3a0e0aa_9 : Rule := ⟨"待建工地", "产权单位", .administer, "负责", false, false⟩
theorem rule_9835f3a0e0aa_9 (e : Evidence) :
    review check_9835f3a0e0aa_9 e = .missing ↔ gap check_9835f3a0e0aa_9 e :=
  gap_iff check_9835f3a0e0aa_9 e
example : tests check_9835f3a0e0aa_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十六条（节选）　在城市道路范围内从事道路维修、给排水工程、园林植物修剪、供电线路维护等产生的废弃物，由作业单位负责清理干净。
办理管理主体
-/
def check_9835f3a0e0aa_36 : Rule := ⟨"在城市道路范围内从事道路维修、给排水工程、园林植物修剪、供电线路维护等产生的废弃物，", "作业单位", .administer, "负责清理干净", false, false⟩
theorem rule_9835f3a0e0aa_36 (e : Evidence) :
    review check_9835f3a0e0aa_36 e = .missing ↔ gap check_9835f3a0e0aa_36 e :=
  gap_iff check_9835f3a0e0aa_36 e
example : tests check_9835f3a0e0aa_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十二条（节选）　热用户整体建筑建设用地红线外的一级管网等供热设施由热经营企业负责建设。
办理管理主体
-/
def check_c1de39ad20a4_12 : Rule := ⟨"热用户整体建筑建设用地红线外的一级管网等供热设施", "热经营企业", .administer, "负责建设", false, false⟩
theorem rule_c1de39ad20a4_12 (e : Evidence) :
    review check_c1de39ad20a4_12 e = .missing ↔ gap check_c1de39ad20a4_12 e :=
  gap_iff check_c1de39ad20a4_12 e
example : tests check_c1de39ad20a4_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十九条（节选）　居民热用户室外供热设施和室内共用供热设施由热经营企业负责养护、维修和更新。
办理管理主体
-/
def check_c1de39ad20a4_29 : Rule := ⟨"居民热用户室外供热设施和室内共用供热设施", "热经营企业", .administer, "负责养护、维修和更新", false, false⟩
theorem rule_c1de39ad20a4_29 (e : Evidence) :
    review check_c1de39ad20a4_29 e = .missing ↔ gap check_c1de39ad20a4_29 e :=
  gap_iff check_c1de39ad20a4_29 e
example : tests check_c1de39ad20a4_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
