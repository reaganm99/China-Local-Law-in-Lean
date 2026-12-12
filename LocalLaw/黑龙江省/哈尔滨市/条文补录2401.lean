import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_bfd4409ecff7_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_bfd4409ecff7_46 (e : Evidence) :
    review check_bfd4409ecff7_46 e = .missing ↔ gap check_bfd4409ecff7_46 e :=
  gap_iff check_bfd4409ecff7_46 e
example : tests check_bfd4409ecff7_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十四条（节选）　报送批准的地方性法规，省人民代表大会常务委员会就重大问题提出修改意见的，常务委员会法制工作机构应当向主任会议报告，
报告报送要求
-/
def check_bfd4409ecff7_54 : Rule := ⟨"报送批准的地方性法规，省人民代表大会常务委员会就重大问题提出修改意见的，常务委员会法制工作机构", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_bfd4409ecff7_54 (e : Evidence) :
    review check_bfd4409ecff7_54 e = .missing ↔ gap check_bfd4409ecff7_54 e :=
  gap_iff check_bfd4409ecff7_54 e
example : tests check_bfd4409ecff7_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十五条（节选）　公布地方性法规的公告应当载明该地方性法规的制定、批准机关和通过、批准、施行日期。
登记备案要求
-/
def check_bfd4409ecff7_55 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定、批准机关和通过、批准、施行日期"⟩
theorem rule_bfd4409ecff7_55 (e : Evidence) :
    review check_bfd4409ecff7_55 e = .missing ↔ gap check_bfd4409ecff7_55 e :=
  gap_iff check_bfd4409ecff7_55 e
example : tests check_bfd4409ecff7_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第十条（节选）　建设单位组织建设项目竣工验收，应当通知市交通运输行政主管部门参加。
通知告知要求
-/
def check_b5fb1aad4ce3_10 : Rule := ⟨"建设单位组织建设项目竣工验收，", none, "", none, .notify, "通知", "市交通运输行政主管部门参加"⟩
theorem rule_b5fb1aad4ce3_10 (e : Evidence) :
    review check_b5fb1aad4ce3_10 e = .missing ↔ gap check_b5fb1aad4ce3_10 e :=
  gap_iff check_b5fb1aad4ce3_10 e
example : tests check_b5fb1aad4ce3_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十五条（节选）　分支机构还应当公示设立该机构的房地产经纪机构名称、经营地址和客服电话。
公示公开要求
-/
def check_149080b38a14_15 : Rule := ⟨"分支机构还", none, "", none, .publish, "公示", "设立该机构的房地产经纪机构名称、经营地址和客服电话"⟩
theorem rule_149080b38a14_15 (e : Evidence) :
    review check_149080b38a14_15 e = .missing ↔ gap check_149080b38a14_15 e :=
  gap_iff check_149080b38a14_15 e
example : tests check_149080b38a14_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第十五条（节选）　学校应当将校车安全管理责任书报所在地的区县（市）教育部门备案。
登记备案要求
-/
def check_ed2472ebe6fb_15 : Rule := ⟨"学校", none, "将校车安全管理责任书报所在地的区县（市）教育部门", none, .register, "备案", ""⟩
theorem rule_ed2472ebe6fb_15 (e : Evidence) :
    review check_ed2472ebe6fb_15 e = .missing ↔ gap check_ed2472ebe6fb_15 e :=
  gap_iff check_ed2472ebe6fb_15 e
example : tests check_ed2472ebe6fb_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第二十四条（节选）　公共信用信息应当按照公共信用信息目录进行共享和公开。
公示公开要求
-/
def check_94544702489d_24 : Rule := ⟨"公共信用信息", none, "按照公共信用信息目录进行共享和", none, .publish, "公开", ""⟩
theorem rule_94544702489d_24 (e : Evidence) :
    review check_94544702489d_24 e = .missing ↔ gap check_94544702489d_24 e :=
  gap_iff check_94544702489d_24 e
example : tests check_94544702489d_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
