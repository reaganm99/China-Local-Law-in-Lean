import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十五条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_0e16491dc8bb_35 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_0e16491dc8bb_35 (e : Evidence) :
    review check_0e16491dc8bb_35 e = .missing ↔ gap check_0e16491dc8bb_35 e :=
  gap_iff check_0e16491dc8bb_35 e
example : tests check_0e16491dc8bb_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十六条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_0e16491dc8bb_36 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_0e16491dc8bb_36 (e : Evidence) :
    review check_0e16491dc8bb_36 e = .missing ↔ gap check_0e16491dc8bb_36 e :=
  gap_iff check_0e16491dc8bb_36 e
example : tests check_0e16491dc8bb_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十七条（节选）　经三次常务委员会会议审议交付表决的地方性法规案，由法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_0e16491dc8bb_37 : Rule := ⟨"经三次常务委员会会议审议交付表决的地方性法规案，", "法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_0e16491dc8bb_37 (e : Evidence) :
    review check_0e16491dc8bb_37 e = .missing ↔ gap check_0e16491dc8bb_37 e :=
  gap_iff check_0e16491dc8bb_37 e
example : tests check_0e16491dc8bb_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第四十八条（节选）　常务委员会有关工作机构研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_0e16491dc8bb_48 : Rule := ⟨"常务委员会有关工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_0e16491dc8bb_48 (e : Evidence) :
    review check_0e16491dc8bb_48 e = .missing ↔ gap check_0e16491dc8bb_48 e :=
  gap_iff check_0e16491dc8bb_48 e
example : tests check_0e16491dc8bb_48 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十条（节选）　未定级不可移动文物，由区（县）文旅行政部门登记，
办理管理主体
-/
def check_982e49a788dd_10 : Rule := ⟨"未定级不可移动文物，", "区（县）文旅行政部门", .administer, "登记", false, false⟩
theorem rule_982e49a788dd_10 (e : Evidence) :
    review check_982e49a788dd_10 e = .missing ↔ gap check_982e49a788dd_10 e :=
  gap_iff check_982e49a788dd_10 e
example : tests check_982e49a788dd_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第三十一条（节选）　保修期满后，居民热用户户外供热设施和户内共用供热设施、供热计量装置由供热单位负责维护、管理；
办理管理主体
-/
def check_6b3f4aedbbce_31 : Rule := ⟨"保修期满后，居民热用户户外供热设施和户内共用供热设施、供热计量装置", "供热单位", .administer, "负责维护、管理", false, false⟩
theorem rule_6b3f4aedbbce_31 (e : Evidence) :
    review check_6b3f4aedbbce_31 e = .missing ↔ gap check_6b3f4aedbbce_31 e :=
  gap_iff check_6b3f4aedbbce_31 e
example : tests check_6b3f4aedbbce_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第八条（节选）　专家委员会工作办法由市住房和城乡建设部门制定。
制定编制主体
-/
def check_cf8fad24ff9a_8 : Rule := ⟨"专家委员会工作办法", "市住房和城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_cf8fad24ff9a_8 (e : Evidence) :
    review check_cf8fad24ff9a_8 e = .missing ↔ gap check_cf8fad24ff9a_8 e :=
  gap_iff check_cf8fad24ff9a_8 e
example : tests check_cf8fad24ff9a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_5fe796f193c5_15 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5fe796f193c5_15 (e : Evidence) :
    review check_5fe796f193c5_15 e = .missing ↔ gap check_5fe796f193c5_15 e :=
  gap_iff check_5fe796f193c5_15 e
example : tests check_5fe796f193c5_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
