import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十八条（节选）　监察和法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_5618bb46c001_28 : Rule := ⟨"监察和法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_5618bb46c001_28 (e : Evidence) :
    review check_5618bb46c001_28 e = .missing ↔ gap check_5618bb46c001_28 e :=
  gap_iff check_5618bb46c001_28 e
example : tests check_5618bb46c001_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十九条（节选）　监察和法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_5618bb46c001_29 : Rule := ⟨"监察和法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_5618bb46c001_29 (e : Evidence) :
    review check_5618bb46c001_29 e = .missing ↔ gap check_5618bb46c001_29 e :=
  gap_iff check_5618bb46c001_29 e
example : tests check_5618bb46c001_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十条（节选）　经三次常务委员会会议审议交付表决的法规案，由监察和法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_5618bb46c001_30 : Rule := ⟨"经三次常务委员会会议审议交付表决的法规案，", "监察和法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_5618bb46c001_30 (e : Evidence) :
    review check_5618bb46c001_30 e = .missing ↔ gap check_5618bb46c001_30 e :=
  gap_iff check_5618bb46c001_30 e
example : tests check_5618bb46c001_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十六条（节选）　立法规划和年度立法计划需要调整的，由常务委员会主任会议决定并向常务委员会报告。
决定审批主体
-/
def check_5618bb46c001_56 : Rule := ⟨"立法规划和年度立法计划需要调整的，", "常务委员会主任会议", .decide, "决定并向常务委员会报告", false, false⟩
theorem rule_5618bb46c001_56 (e : Evidence) :
    review check_5618bb46c001_56 e = .missing ↔ gap check_5618bb46c001_56 e :=
  gap_iff check_5618bb46c001_56 e
example : tests check_5618bb46c001_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十七条（节选）　法规草案由常务委员会主任会议确定起草主体。
决定审批主体
-/
def check_5618bb46c001_57 : Rule := ⟨"法规草案", "常务委员会主任会议", .decide, "确定起草主体", false, false⟩
theorem rule_5618bb46c001_57 (e : Evidence) :
    review check_5618bb46c001_57 e = .missing ↔ gap check_5618bb46c001_57 e :=
  gap_iff check_5618bb46c001_57 e
example : tests check_5618bb46c001_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六条（节选）　会议召开的日期、地点，由自治州人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_6c7a4130b23d_6 : Rule := ⟨"会议召开的日期、地点，", "自治州人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_6c7a4130b23d_6 (e : Evidence) :
    review check_6c7a4130b23d_6 e = .missing ↔ gap check_6c7a4130b23d_6 e :=
  gap_iff check_6c7a4130b23d_6 e
example : tests check_6c7a4130b23d_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第八十条（节选）　自治州人民代表大会通过的地方性法规，由自治州人民代表大会公告予以公布。
公告发布主体
-/
def check_6c7a4130b23d_80 : Rule := ⟨"自治州人民代表大会通过的地方性法规，", "自治州人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_6c7a4130b23d_80 (e : Evidence) :
    review check_6c7a4130b23d_80 e = .missing ↔ gap check_6c7a4130b23d_80 e :=
  gap_iff check_6c7a4130b23d_80 e
example : tests check_6c7a4130b23d_80 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第九条（节选）　县人民政府所在地镇的总体规划纲要由自治州人民政府城乡规划主管部门组织审查。
组织实施主体
-/
def check_da8b8b846083_9 : Rule := ⟨"县人民政府所在地镇的总体规划纲要", "自治州人民政府城乡规划主管部门", .organize, "组织审查", false, false⟩
theorem rule_da8b8b846083_9 (e : Evidence) :
    review check_da8b8b846083_9 e = .missing ↔ gap check_da8b8b846083_9 e :=
  gap_iff check_da8b8b846083_9 e
example : tests check_da8b8b846083_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十三条（节选）　自治州人民政府及其有关部门审批、核准、备案的建设项目，其选址意见书由项目所在地县（市）人民政府城乡规划主管部门提出审查意见，
制定编制主体
-/
def check_da8b8b846083_23 : Rule := ⟨"自治州人民政府及其有关部门审批、核准、备案的建设项目，其选址意见书", "项目所在地县（市）人民政府城乡规划主管部门", .prepare, "提出审查意见", false, false⟩
theorem rule_da8b8b846083_23 (e : Evidence) :
    review check_da8b8b846083_23 e = .missing ↔ gap check_da8b8b846083_23 e :=
  gap_iff check_da8b8b846083_23 e
example : tests check_da8b8b846083_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第五十条（节选）　建设单位未在项目建设现场和不按照许可内容设置建设工程规划许可公示牌的，由县（市）城乡规划主管部门责令限期改正；
责令改正主体
-/
def check_da8b8b846083_50 : Rule := ⟨"建设单位未在项目建设现场和不按照许可内容设置建设工程规划许可公示牌的，", "县（市）城乡规划主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_da8b8b846083_50 (e : Evidence) :
    review check_da8b8b846083_50 e = .missing ↔ gap check_da8b8b846083_50 e :=
  gap_iff check_da8b8b846083_50 e
example : tests check_da8b8b846083_50 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
