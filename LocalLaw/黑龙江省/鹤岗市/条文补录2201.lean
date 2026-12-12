import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十六条（节选）　常务委员会会议第二次审议法规案时，由法制委员会提出审议结果的报告和法规草案修改稿，
制定编制主体
-/
def check_b2cfa1cf6481_46 : Rule := ⟨"常务委员会会议第二次审议法规案时，", "法制委员会", .prepare, "提出审议结果的报告和法规草案修改稿", false, false⟩
theorem rule_b2cfa1cf6481_46 (e : Evidence) :
    review check_b2cfa1cf6481_46 e = .missing ↔ gap check_b2cfa1cf6481_46 e :=
  gap_iff check_b2cfa1cf6481_46 e
example : tests check_b2cfa1cf6481_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七十一条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_b2cfa1cf6481_71 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_b2cfa1cf6481_71 (e : Evidence) :
    review check_b2cfa1cf6481_71 e = .missing ↔ gap check_b2cfa1cf6481_71 e :=
  gap_iff check_b2cfa1cf6481_71 e
example : tests check_b2cfa1cf6481_71 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第八十一条（节选）　地方性法规编纂、译审工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_b2cfa1cf6481_81 : Rule := ⟨"地方性法规编纂、译审工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_b2cfa1cf6481_81 (e : Evidence) :
    review check_b2cfa1cf6481_81 e = .missing ↔ gap check_b2cfa1cf6481_81 e :=
  gap_iff check_b2cfa1cf6481_81 e
example : tests check_b2cfa1cf6481_81 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十一条（节选）　县人民政府所在地镇的总体规划，由县人民政府组织编制，
组织实施主体
-/
def check_f83da281729f_11 : Rule := ⟨"县人民政府所在地镇的总体规划，", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_f83da281729f_11 (e : Evidence) :
    review check_f83da281729f_11 e = .missing ↔ gap check_f83da281729f_11 e :=
  gap_iff check_f83da281729f_11 e
example : tests check_f83da281729f_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第十三条（节选）　业主自行管理的，由业主自治组织负责；
办理管理主体
-/
def check_2c926536c027_13 : Rule := ⟨"业主自行管理的，", "业主自治组织", .administer, "负责", false, false⟩
theorem rule_2c926536c027_13 (e : Evidence) :
    review check_2c926536c027_13 e = .missing ↔ gap check_2c926536c027_13 e :=
  gap_iff check_2c926536c027_13 e
example : tests check_2c926536c027_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十六条（节选）　河道名录由市水行政主管部门负责编制和调整，
办理管理主体
-/
def check_b1c99735ff53_16 : Rule := ⟨"河道名录", "市水行政主管部门", .administer, "负责编制和调整", false, false⟩
theorem rule_b1c99735ff53_16 (e : Evidence) :
    review check_b1c99735ff53_16 e = .missing ↔ gap check_b1c99735ff53_16 e :=
  gap_iff check_b1c99735ff53_16 e
example : tests check_b1c99735ff53_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十六条（节选）　河道实行区域界上下游水体断面水质交接责任制，由生态环境行政主管部门制定水质监测方案，
制定编制主体
-/
def check_b1c99735ff53_26 : Rule := ⟨"河道实行区域界上下游水体断面水质交接责任制，", "生态环境行政主管部门", .prepare, "制定水质监测方案", false, false⟩
theorem rule_b1c99735ff53_26 (e : Evidence) :
    review check_b1c99735ff53_26 e = .missing ↔ gap check_b1c99735ff53_26 e :=
  gap_iff check_b1c99735ff53_26 e
example : tests check_b1c99735ff53_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
