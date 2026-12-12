import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、市人民代表大会常务委员会工作机构（以下简称常务委员会工作机构）、市人民政府各部门提出立法规划、立法计划项目建议的，应当报送项目建议书，
报告报送要求
-/
def check_87603b381bc0_10 : Rule := ⟨"市人民代表大会专门委员会（以下简称专门委员会）、市人民代表大会常务委员会工作机构（以下简称常务委员会工作机构）、市人民政府各部门提出立法规划、立法计划项目建议的，", none, "", none, .report, "报送", "项目建议书"⟩
theorem rule_87603b381bc0_10 (e : Evidence) :
    review check_87603b381bc0_10 e = .missing ↔ gap check_87603b381bc0_10 e :=
  gap_iff check_87603b381bc0_10 e
example : tests check_87603b381bc0_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十七条（节选）　提出地方性法规修正案，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_87603b381bc0_17 : Rule := ⟨"提出地方性法规修正案，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_87603b381bc0_17 (e : Evidence) :
    review check_87603b381bc0_17 e = .missing ↔ gap check_87603b381bc0_17 e :=
  gap_iff check_87603b381bc0_17 e
example : tests check_87603b381bc0_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第四十二条（节选）　专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_87603b381bc0_42 : Rule := ⟨"专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_87603b381bc0_42 (e : Evidence) :
    review check_87603b381bc0_42 e = .missing ↔ gap check_87603b381bc0_42 e :=
  gap_iff check_87603b381bc0_42 e
example : tests check_87603b381bc0_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十五条（节选）　地方性法规施行满二年的，法规规定的市有关主管机关应当向常务委员会书面报告法规的实施情况。
报告报送要求
-/
def check_87603b381bc0_65 : Rule := ⟨"地方性法规施行满二年的，法规规定的市有关主管机关", none, "向常务委员会", some "书面", .report, "报告", "法规的实施情况"⟩
theorem rule_87603b381bc0_65 (e : Evidence) :
    review check_87603b381bc0_65 e = .missing ↔ gap check_87603b381bc0_65 e :=
  gap_iff check_87603b381bc0_65 e
example : tests check_87603b381bc0_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十八条（节选）　路基铺垫、低洼地回填、堆坡造景等需要利用渣土等建筑垃圾的，利用单位应当告知所在地的县级人民政府城市管理部门，
通知告知要求
-/
def check_3024b1473153_28 : Rule := ⟨"路基铺垫、低洼地回填、堆坡造景等需要利用渣土等建筑垃圾的，利用单位", none, "", none, .notify, "告知", "所在地的县级人民政府城市管理部门"⟩
theorem rule_3024b1473153_28 (e : Evidence) :
    review check_3024b1473153_28 e = .missing ↔ gap check_3024b1473153_28 e :=
  gap_iff check_3024b1473153_28 e
example : tests check_3024b1473153_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
