import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十一条（节选）　传统村落所在地的市、县（市、区）人民政府应当加强对当地的历史沿革、思想学说、风物特产、民间文学、传统技艺、民风民俗、传统医药等非物质文化遗产和历史文化资源的搜集、整理、研究和保护工作，
加强工作
-/
def check_6bd8705c5241_31 : Rule := ⟨"传统村落所在地的市、县（市、区）人民政府", .strengthen, "对当地的历史沿革、思想学说、风物特产、民间文学、传统技艺、民风民俗、传统医药等非物质文化遗产和历史文化资源的搜集、整理、研究和保护工作"⟩
theorem rule_6bd8705c5241_31 (e : Evidence) :
    review check_6bd8705c5241_31 e = .missing ↔ gap check_6bd8705c5241_31 e :=
  gap_iff check_6bd8705c5241_31 e
example : tests check_6bd8705c5241_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对全民健身工作的组织领导，
加强工作
-/
def check_c77e3f17aa62_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对全民健身工作的组织领导"⟩
theorem rule_c77e3f17aa62_4 (e : Evidence) :
    review check_c77e3f17aa62_4 e = .missing ↔ gap check_c77e3f17aa62_4 e :=
  gap_iff check_c77e3f17aa62_4 e
example : tests check_c77e3f17aa62_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当开展国民体质监测和全民健身活动状况调查，
开展活动
-/
def check_c77e3f17aa62_27 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "国民体质监测和全民健身活动状况调查"⟩
theorem rule_c77e3f17aa62_27 (e : Evidence) :
    review check_c77e3f17aa62_27 e = .missing ↔ gap check_c77e3f17aa62_27 e :=
  gap_iff check_c77e3f17aa62_27 e
example : tests check_c77e3f17aa62_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十四条（节选）　行政审批、自然资源和规划、住房和城乡建设等部门应当加强对海绵专篇内容的审查。
加强工作
-/
def check_8e637a517c4f_14 : Rule := ⟨"行政审批、自然资源和规划、住房和城乡建设等部门", .strengthen, "对海绵专篇内容的审查"⟩
theorem rule_8e637a517c4f_14 (e : Evidence) :
    review check_8e637a517c4f_14 e = .missing ↔ gap check_8e637a517c4f_14 e :=
  gap_iff check_8e637a517c4f_14 e
example : tests check_8e637a517c4f_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强对非道路移动机械的管理，
加强工作
-/
def check_baec4ad0fda2_24 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对非道路移动机械的管理"⟩
theorem rule_baec4ad0fda2_24 (e : Evidence) :
    review check_baec4ad0fda2_24 e = .missing ↔ gap check_baec4ad0fda2_24 e :=
  gap_iff check_baec4ad0fda2_24 e
example : tests check_baec4ad0fda2_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十一条（节选）　林业行政主管部门应当加强对营利性治沙活动的监督检查，
加强工作
-/
def check_00025105e10a_11 : Rule := ⟨"林业行政主管部门", .strengthen, "对营利性治沙活动的监督检查"⟩
theorem rule_00025105e10a_11 (e : Evidence) :
    review check_00025105e10a_11 e = .missing ↔ gap check_00025105e10a_11 e :=
  gap_iff check_00025105e10a_11 e
example : tests check_00025105e10a_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强湿地保护协调工作，
加强工作
-/
def check_fa2fa2b150d9_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "湿地保护协调工作"⟩
theorem rule_fa2fa2b150d9_4 (e : Evidence) :
    review check_fa2fa2b150d9_4 e = .missing ↔ gap check_fa2fa2b150d9_4 e :=
  gap_iff check_fa2fa2b150d9_4 e
example : tests check_fa2fa2b150d9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第六条（节选）　市、县（市、区）人民政府及其林业、教育等有关部门、学校和其他相关社会组织应当加强湿地保护宣传教育和科学知识普及工作，
加强工作
-/
def check_fa2fa2b150d9_6 : Rule := ⟨"市、县（市、区）人民政府及其林业、教育等有关部门、学校和其他相关社会组织", .strengthen, "湿地保护宣传教育和科学知识普及工作"⟩
theorem rule_fa2fa2b150d9_6 (e : Evidence) :
    review check_fa2fa2b150d9_6 e = .missing ↔ gap check_fa2fa2b150d9_6 e :=
  gap_iff check_fa2fa2b150d9_6 e
example : tests check_fa2fa2b150d9_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十八条（节选）　市、县（市、区）林业行政主管部门应当加强对一般湿地的动态监测，
加强工作
-/
def check_fa2fa2b150d9_28 : Rule := ⟨"市、县（市、区）林业行政主管部门", .strengthen, "对一般湿地的动态监测"⟩
theorem rule_fa2fa2b150d9_28 (e : Evidence) :
    review check_fa2fa2b150d9_28 e = .missing ↔ gap check_fa2fa2b150d9_28 e :=
  gap_iff check_fa2fa2b150d9_28 e
example : tests check_fa2fa2b150d9_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十八条（节选）　市、魏长城所在地的县（市）人民政府及其文物主管部门应当组织开展历史文化研究和学术交流，
组织开展活动
-/
def check_96824477e22c_18 : Rule := ⟨"市、魏长城所在地的县（市）人民政府及其文物主管部门", .organizeConduct, "历史文化研究和学术交流"⟩
theorem rule_96824477e22c_18 (e : Evidence) :
    review check_96824477e22c_18 e = .missing ↔ gap check_96824477e22c_18 e :=
  gap_iff check_96824477e22c_18 e
example : tests check_96824477e22c_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
