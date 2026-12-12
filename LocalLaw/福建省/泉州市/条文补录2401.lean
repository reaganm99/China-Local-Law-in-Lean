import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第十条（节选）　立法规划和年度立法计划应当报送省人民代表大会常务委员会。
报告报送要求
-/
def check_b81f696610d8_10 : Rule := ⟨"立法规划和年度立法计划", none, "", none, .report, "报送", "省人民代表大会常务委员会"⟩
theorem rule_b81f696610d8_10 (e : Evidence) :
    review check_b81f696610d8_10 e = .missing ↔ gap check_b81f696610d8_10 e :=
  gap_iff check_b81f696610d8_10 e
example : tests check_b81f696610d8_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第二十一条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_b81f696610d8_21 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_b81f696610d8_21 (e : Evidence) :
    review check_b81f696610d8_21 e = .missing ↔ gap check_b81f696610d8_21 e :=
  gap_iff check_b81f696610d8_21 e
example : tests check_b81f696610d8_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十五条（节选）　法制委员会与有关的专门委员会、常务委员会有关工作机构之间，对法规草案的重要问题意见不一致时，应当向主任会议报告。
报告报送要求
-/
def check_b81f696610d8_35 : Rule := ⟨"法制委员会与有关的专门委员会、常务委员会有关工作机构之间，对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_b81f696610d8_35 (e : Evidence) :
    review check_b81f696610d8_35 e = .missing ↔ gap check_b81f696610d8_35 e :=
  gap_iff check_b81f696610d8_35 e
example : tests check_b81f696610d8_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_b81f696610d8_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b81f696610d8_36 (e : Evidence) :
    review check_b81f696610d8_36 e = .missing ↔ gap check_b81f696610d8_36 e :=
  gap_iff check_b81f696610d8_36 e
example : tests check_b81f696610d8_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第六十二条（节选）　法制委员会与有关的专门委员会、常务委员会有关工作机构应当将审查情况向提出审查要求、审查建议的国家机关、社会团体、企业事业组织以及公民反馈。
通知告知要求
-/
def check_b81f696610d8_62 : Rule := ⟨"法制委员会与有关的专门委员会、常务委员会有关工作机构", none, "将审查情况向提出审查要求、审查建议的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_b81f696610d8_62 (e : Evidence) :
    review check_b81f696610d8_62 e = .missing ↔ gap check_b81f696610d8_62 e :=
  gap_iff check_b81f696610d8_62 e
example : tests check_b81f696610d8_62 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十五条（节选）　城市管理主管部门应当公布大件废弃家具收集、运输单位的名单和联系电话。
公示公开要求
-/
def check_b6387b71898a_35 : Rule := ⟨"城市管理主管部门", none, "", none, .publish, "公布", "大件废弃家具收集、运输单位的名单和联系电话"⟩
theorem rule_b6387b71898a_35 (e : Evidence) :
    review check_b6387b71898a_35 e = .missing ↔ gap check_b6387b71898a_35 e :=
  gap_iff check_b6387b71898a_35 e
example : tests check_b6387b71898a_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
