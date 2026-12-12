import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第三十九条（节选）　常务委员会会议第二次审议法规案时，由法制委员会提出审议结果的报告和法规草案修改稿，
制定编制主体
-/
def check_90be3d8a3bbb_39 : Rule := ⟨"常务委员会会议第二次审议法规案时，", "法制委员会", .prepare, "提出审议结果的报告和法规草案修改稿", false, false⟩
theorem rule_90be3d8a3bbb_39 (e : Evidence) :
    review check_90be3d8a3bbb_39 e = .missing ↔ gap check_90be3d8a3bbb_39 e :=
  gap_iff check_90be3d8a3bbb_39 e
example : tests check_90be3d8a3bbb_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十条（节选）　分组会议审议后，由法制委员会提出审议结果的报告和草案表决稿。
制定编制主体
-/
def check_90be3d8a3bbb_40 : Rule := ⟨"分组会议审议后，", "法制委员会", .prepare, "提出审议结果的报告和草案表决稿", false, false⟩
theorem rule_90be3d8a3bbb_40 (e : Evidence) :
    review check_90be3d8a3bbb_40 e = .missing ↔ gap check_90be3d8a3bbb_40 e :=
  gap_iff check_90be3d8a3bbb_40 e
example : tests check_90be3d8a3bbb_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十六条（节选）　地方性法规编纂、译审工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_90be3d8a3bbb_66 : Rule := ⟨"地方性法规编纂、译审工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_90be3d8a3bbb_66 (e : Evidence) :
    review check_90be3d8a3bbb_66 e = .missing ↔ gap check_90be3d8a3bbb_66 e :=
  gap_iff check_90be3d8a3bbb_66 e
example : tests check_90be3d8a3bbb_66 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七十三条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_90be3d8a3bbb_73 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_90be3d8a3bbb_73 (e : Evidence) :
    review check_90be3d8a3bbb_73 e = .missing ↔ gap check_90be3d8a3bbb_73 e :=
  gap_iff check_90be3d8a3bbb_73 e
example : tests check_90be3d8a3bbb_73 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十条（节选）　业主委员会经依法选举产生后，业主大会会议由业主委员会组织召开。
组织实施主体
-/
def check_1e496df3e292_20 : Rule := ⟨"业主委员会经依法选举产生后，业主大会会议", "业主委员会", .organize, "组织召开", false, false⟩
theorem rule_1e496df3e292_20 (e : Evidence) :
    review check_1e496df3e292_20 e = .missing ↔ gap check_1e496df3e292_20 e :=
  gap_iff check_1e496df3e292_20 e
example : tests check_1e496df3e292_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第四十三条（节选）　实行政府指导价的，由市、县（市）人民政府依法制定收费标准，
制定编制主体
-/
def check_1e496df3e292_43 : Rule := ⟨"实行政府指导价的，", "市、县（市）人民政府", .prepare, "制定收费标准", true, false⟩
theorem rule_1e496df3e292_43 (e : Evidence) :
    review check_1e496df3e292_43 e = .missing ↔ gap check_1e496df3e292_43 e :=
  gap_iff check_1e496df3e292_43 e
example : tests check_1e496df3e292_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第五十八条（节选）　具体范围由市、县（市）区人民政府确定并公布。
决定审批主体
-/
def check_1e496df3e292_58 : Rule := ⟨"具体范围", "市、县（市）区人民政府", .decide, "确定并公布", false, false⟩
theorem rule_1e496df3e292_58 (e : Evidence) :
    review check_1e496df3e292_58 e = .missing ↔ gap check_1e496df3e292_58 e :=
  gap_iff check_1e496df3e292_58 e
example : tests check_1e496df3e292_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
