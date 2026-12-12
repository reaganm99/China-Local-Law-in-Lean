import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第七条（节选）　对保护世界遗产以及在相关科学研究中做出显著成绩的单位和个人，由人民政府给予奖励。
办理管理主体
-/
def check_97f6520b1cbd_7 : Rule := ⟨"对保护世界遗产以及在相关科学研究中做出显著成绩的单位和个人，", "人民政府", .administer, "给予奖励", false, false⟩
theorem rule_97f6520b1cbd_7 (e : Evidence) :
    review check_97f6520b1cbd_7 e = .missing ↔ gap check_97f6520b1cbd_7 e :=
  gap_iff check_97f6520b1cbd_7 e
example : tests check_97f6520b1cbd_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第九条（节选）　市国土空间总体规划由市人民政府组织编制并按照法定程序报批，
组织实施主体
-/
def check_df4e2491fc71_9 : Rule := ⟨"市国土空间总体规划", "市人民政府", .organize, "组织编制并按照法定程序报批", false, false⟩
theorem rule_df4e2491fc71_9 (e : Evidence) :
    review check_df4e2491fc71_9 e = .missing ↔ gap check_df4e2491fc71_9 e :=
  gap_iff check_df4e2491fc71_9 e
example : tests check_df4e2491fc71_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十条（节选）　立法规划和年度立法计划，由市人民代表大会有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门在各自职责范围内分别组织实施。
组织实施主体
-/
def check_30daabc5cd8f_10 : Rule := ⟨"立法规划和年度立法计划，", "市人民代表大会有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门在各自职责范围内分别组织", .organize, "实施", false, false⟩
theorem rule_30daabc5cd8f_10 (e : Evidence) :
    review check_30daabc5cd8f_10 e = .missing ↔ gap check_30daabc5cd8f_10 e :=
  gap_iff check_30daabc5cd8f_10 e
example : tests check_30daabc5cd8f_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第六条（节选）　生态补偿具体办法由市人民政府另行制定。
制定编制主体
-/
def check_ee8a81935659_6 : Rule := ⟨"生态补偿具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_ee8a81935659_6 (e : Evidence) :
    review check_ee8a81935659_6 e = .missing ↔ gap check_ee8a81935659_6 e :=
  gap_iff check_ee8a81935659_6 e
example : tests check_ee8a81935659_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第七条（节选）　对保护世界遗产以及在相关科学研究中做出显著成绩的单位和个人，由人民政府给予奖励。
办理管理主体
-/
def check_6ddf28d3f5e0_7 : Rule := ⟨"对保护世界遗产以及在相关科学研究中做出显著成绩的单位和个人，", "人民政府", .administer, "给予奖励", false, false⟩
theorem rule_6ddf28d3f5e0_7 (e : Evidence) :
    review check_6ddf28d3f5e0_7 e = .missing ↔ gap check_6ddf28d3f5e0_7 e :=
  gap_iff check_6ddf28d3f5e0_7 e
example : tests check_6ddf28d3f5e0_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
