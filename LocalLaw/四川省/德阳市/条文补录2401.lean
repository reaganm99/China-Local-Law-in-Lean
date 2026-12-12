import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第三十五条（节选）　地方性法规案在提请主任会议决定列入常务委员会会议议程一个月前，提案人应当向有关的专门委员会报送法规草案文本及相关资料。
报告报送要求
-/
def check_bf0f55f0c6b3_35 : Rule := ⟨"地方性法规案在提请主任会议决定列入常务委员会会议议程一个月前，提案人", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_bf0f55f0c6b3_35 (e : Evidence) :
    review check_bf0f55f0c6b3_35 e = .missing ↔ gap check_bf0f55f0c6b3_35 e :=
  gap_iff check_bf0f55f0c6b3_35 e
example : tests check_bf0f55f0c6b3_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_bf0f55f0c6b3_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_bf0f55f0c6b3_46 (e : Evidence) :
    review check_bf0f55f0c6b3_46 e = .missing ↔ gap check_bf0f55f0c6b3_46 e :=
  gap_iff check_bf0f55f0c6b3_46 e
example : tests check_bf0f55f0c6b3_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第五十九条（节选）　有关的专门委员会、常务委员会工作机构应当将审查情况向提出审查建议的国家机关、社会组织、企业事业单位以及公民及时反馈，
通知告知要求
-/
def check_bf0f55f0c6b3_59 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", none, "将审查情况向提出审查建议的国家机关、社会组织、企业事业单位以及公民", some "及时", .notify, "反馈", ""⟩
theorem rule_bf0f55f0c6b3_59 (e : Evidence) :
    review check_bf0f55f0c6b3_59 e = .missing ↔ gap check_bf0f55f0c6b3_59 e :=
  gap_iff check_bf0f55f0c6b3_59 e
example : tests check_bf0f55f0c6b3_59 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十五条（节选）　因大气环境质量规划、重污染天气应急等对污染排放有更严格要求的，应当在排污许可证中载明，
登记备案要求
-/
def check_2f28138581ab_15 : Rule := ⟨"因大气环境质量规划、重污染天气应急等对污染排放有更严格要求的，", none, "在排污许可证中", none, .register, "载明", ""⟩
theorem rule_2f28138581ab_15 (e : Evidence) :
    review check_2f28138581ab_15 e = .missing ↔ gap check_2f28138581ab_15 e :=
  gap_iff check_2f28138581ab_15 e
example : tests check_2f28138581ab_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第十五条（节选）　委托物业服务人进行管理的，物业服务人选聘、续聘、解聘方案应当提交业主共同决定。
报告报送要求
-/
def check_aaa98b92eee5_15 : Rule := ⟨"委托物业服务人进行管理的，物业服务人选聘、续聘、解聘方案", none, "", none, .report, "提交", "业主共同决定"⟩
theorem rule_aaa98b92eee5_15 (e : Evidence) :
    review check_aaa98b92eee5_15 e = .missing ↔ gap check_aaa98b92eee5_15 e :=
  gap_iff check_aaa98b92eee5_15 e
example : tests check_aaa98b92eee5_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
