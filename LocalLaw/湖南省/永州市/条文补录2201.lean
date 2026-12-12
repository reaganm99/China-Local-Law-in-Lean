import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第八条（节选）　立法规划和年度立法计划在实施过程中需要调整的，由主任会议决定。
决定审批主体
-/
def check_bb2df585d2b3_8 : Rule := ⟨"立法规划和年度立法计划在实施过程中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_bb2df585d2b3_8 (e : Evidence) :
    review check_bb2df585d2b3_8 e = .missing ↔ gap check_bb2df585d2b3_8 e :=
  gap_iff check_bb2df585d2b3_8 e
example : tests check_bb2df585d2b3_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十六条（节选）　具体补助办法由市、县（区）人民政府制定。
制定编制主体
-/
def check_a45f5beba1f6_26 : Rule := ⟨"具体补助办法", "市、县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_a45f5beba1f6_26 (e : Evidence) :
    review check_a45f5beba1f6_26 e = .missing ↔ gap check_a45f5beba1f6_26 e :=
  gap_iff check_a45f5beba1f6_26 e
example : tests check_a45f5beba1f6_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第四条（节选）　古树名木由古树名木行政主管部门组织鉴定，
组织实施主体
-/
def check_73df2149e8f0_4 : Rule := ⟨"古树名木", "古树名木行政主管部门", .organize, "组织鉴定", false, false⟩
theorem rule_73df2149e8f0_4 (e : Evidence) :
    review check_73df2149e8f0_4 e = .missing ↔ gap check_73df2149e8f0_4 e :=
  gap_iff check_73df2149e8f0_4 e
example : tests check_73df2149e8f0_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第二十七条（节选）　古树名木及其保护设施的价值评估办法及赔偿标准由永州市人民政府制定。
制定编制主体
-/
def check_73df2149e8f0_27 : Rule := ⟨"古树名木及其保护设施的价值评估办法及赔偿标准", "永州市人民政府", .prepare, "制定", false, false⟩
theorem rule_73df2149e8f0_27 (e : Evidence) :
    review check_73df2149e8f0_27 e = .missing ↔ gap check_73df2149e8f0_27 e :=
  gap_iff check_73df2149e8f0_27 e
example : tests check_73df2149e8f0_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第一条（节选）　本规定所称摩崖石刻包括已列入各级文物保护单位的摩崖石刻以及其他由县级文物行政主管部门登记公布的未核定为文物保护单位的摩崖石刻。
办理管理主体
-/
def check_3ba2dc92127c_1 : Rule := ⟨"本规定所称摩崖石刻包括已列入各级文物保护单位的摩崖石刻以及其他", "县级文物行政主管部门", .administer, "登记公布的未核定为文物保护单位的摩崖石刻", false, false⟩
theorem rule_3ba2dc92127c_1 (e : Evidence) :
    review check_3ba2dc92127c_1 e = .missing ↔ gap check_3ba2dc92127c_1 e :=
  gap_iff check_3ba2dc92127c_1 e
example : tests check_3ba2dc92127c_1 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第三十二条（节选）　过渡期限由市人民政府规定。
制定编制主体
-/
def check_e5618af11904_32 : Rule := ⟨"过渡期限", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_e5618af11904_32 (e : Evidence) :
    review check_e5618af11904_32 e = .missing ↔ gap check_e5618af11904_32 e :=
  gap_iff check_e5618af11904_32 e
example : tests check_e5618af11904_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第十一条（节选）　建立协调联动机制，由乡镇人民政府、街道办事处组织，
组织实施主体
-/
def check_1fbc785466e6_11 : Rule := ⟨"建立协调联动机制，", "乡镇人民政府、街道办事处", .organize, "组织", false, false⟩
theorem rule_1fbc785466e6_11 (e : Evidence) :
    review check_1fbc785466e6_11 e = .missing ↔ gap check_1fbc785466e6_11 e :=
  gap_iff check_1fbc785466e6_11 e
example : tests check_1fbc785466e6_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
