import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第三十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会审议，
决定审批主体
-/
def check_d623301e6458_37 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，", "有关专门委员会", .decide, "审议", false, false⟩
theorem rule_d623301e6458_37 (e : Evidence) :
    review check_d623301e6458_37 e = .missing ↔ gap check_d623301e6458_37 e :=
  gap_iff check_d623301e6458_37 e
example : tests check_d623301e6458_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四十五条（节选）　市人民代表大会全体会议决定授权常务委员会根据代表的审议意见对地方性法规案中的重大问题进一步审议的，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_d623301e6458_45 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会根据代表的审议意见对地方性法规案中的重大问题进一步审议的，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_d623301e6458_45 (e : Evidence) :
    review check_d623301e6458_45 e = .missing ↔ gap check_d623301e6458_45 e :=
  gap_iff check_d623301e6458_45 e
example : tests check_d623301e6458_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第八十二条（节选）　地方性法规解释草案由常务委员会法制工作机构拟订，
制定编制主体
-/
def check_d623301e6458_82 : Rule := ⟨"地方性法规解释草案", "常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_d623301e6458_82 (e : Evidence) :
    review check_d623301e6458_82 e = .missing ↔ gap check_d623301e6458_82 e :=
  gap_iff check_d623301e6458_82 e
example : tests check_d623301e6458_82 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九十四条（节选）　地方性法规编纂、译审工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_d623301e6458_94 : Rule := ⟨"地方性法规编纂、译审工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_d623301e6458_94 (e : Evidence) :
    review check_d623301e6458_94 e = .missing ↔ gap check_d623301e6458_94 e :=
  gap_iff check_d623301e6458_94 e
example : tests check_d623301e6458_94 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十九条（节选）　未实行物业管理并且没有业主管理的，由镇人民政府、街道办事处负责；
办理管理主体
-/
def check_3394170469fc_19 : Rule := ⟨"未实行物业管理并且没有业主管理的，", "镇人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_3394170469fc_19 (e : Evidence) :
    review check_3394170469fc_19 e = .missing ↔ gap check_3394170469fc_19 e :=
  gap_iff check_3394170469fc_19 e
example : tests check_3394170469fc_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第十四条（节选）　业主自行管理的，由业主委员会负责；
办理管理主体
-/
def check_0404b09ee550_14 : Rule := ⟨"业主自行管理的，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_0404b09ee550_14 (e : Evidence) :
    review check_0404b09ee550_14 e = .missing ↔ gap check_0404b09ee550_14 e :=
  gap_iff check_0404b09ee550_14 e
example : tests check_0404b09ee550_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第八条（节选）　产生煤矸石的单位发生变更的，由变更后的单位负责；
办理管理主体
-/
def check_2a112754cd8e_8 : Rule := ⟨"产生煤矸石的单位发生变更的，", "变更后的单位", .administer, "负责", false, false⟩
theorem rule_2a112754cd8e_8 (e : Evidence) :
    review check_2a112754cd8e_8 e = .missing ↔ gap check_2a112754cd8e_8 e :=
  gap_iff check_2a112754cd8e_8 e
example : tests check_2a112754cd8e_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
