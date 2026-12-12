import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第八条（节选）　市发改委和财政局编制计划和预算时，应当通知市人民代表大会财政经济委员会参加计划和预算编制的主要会议，
通知告知要求
-/
def check_55f0e797b17b_8 : Rule := ⟨"市发改委和财政局编制计划和预算时，", none, "", none, .notify, "通知", "市人民代表大会财政经济委员会参加计划和预算编制的主要会议"⟩
theorem rule_55f0e797b17b_8 (e : Evidence) :
    review check_55f0e797b17b_8 e = .missing ↔ gap check_55f0e797b17b_8 e :=
  gap_iff check_55f0e797b17b_8 e
example : tests check_55f0e797b17b_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十四条（节选）　市人民政府应当将研究处理情况向常委会提出书面报告。
报告报送要求
-/
def check_55f0e797b17b_34 : Rule := ⟨"市人民政府", none, "将研究处理情况向常委会提出", some "书面", .report, "报告", ""⟩
theorem rule_55f0e797b17b_34 (e : Evidence) :
    review check_55f0e797b17b_34 e = .missing ↔ gap check_55f0e797b17b_34 e :=
  gap_iff check_55f0e797b17b_34 e
example : tests check_55f0e797b17b_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第二十条（节选）　人力资源和社会保障部门应当发布本地区居家养老服务人员薪酬指导标准。
公示公开要求
-/
def check_8bd8b17d80c3_20 : Rule := ⟨"人力资源和社会保障部门", none, "", none, .publish, "发布", "本地区居家养老服务人员薪酬指导标准"⟩
theorem rule_8bd8b17d80c3_20 (e : Evidence) :
    review check_8bd8b17d80c3_20 e = .missing ↔ gap check_8bd8b17d80c3_20 e :=
  gap_iff check_8bd8b17d80c3_20 e
example : tests check_8bd8b17d80c3_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十七条（节选）　负责组织验收的单位，应当通知气象主管机构参加，
通知告知要求
-/
def check_4dbf274a3075_17 : Rule := ⟨"负责组织验收的单位，", none, "", none, .notify, "通知", "气象主管机构参加"⟩
theorem rule_4dbf274a3075_17 (e : Evidence) :
    review check_4dbf274a3075_17 e = .missing ↔ gap check_4dbf274a3075_17 e :=
  gap_iff check_4dbf274a3075_17 e
example : tests check_4dbf274a3075_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
