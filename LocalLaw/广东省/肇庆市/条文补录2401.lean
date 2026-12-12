import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十八条（节选）　有关部门、公用企业事业单位应当按照规定的时限办理、答复。
通知告知要求
-/
def check_6712f5221ae7_38 : Rule := ⟨"有关部门、公用企业事业单位", none, "按照规定的时限办理、", none, .notify, "答复", ""⟩
theorem rule_6712f5221ae7_38 (e : Evidence) :
    review check_6712f5221ae7_38 e = .missing ↔ gap check_6712f5221ae7_38 e :=
  gap_iff check_6712f5221ae7_38 e
example : tests check_6712f5221ae7_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第十二条（节选）　提出立法建议项目应当提交立项建议书。
报告报送要求
-/
def check_b2c79f8cedf7_12 : Rule := ⟨"提出立法建议项目", none, "", none, .report, "提交", "立项建议书"⟩
theorem rule_b2c79f8cedf7_12 (e : Evidence) :
    review check_b2c79f8cedf7_12 e = .missing ↔ gap check_b2c79f8cedf7_12 e :=
  gap_iff check_b2c79f8cedf7_12 e
example : tests check_b2c79f8cedf7_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_b2c79f8cedf7_51 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b2c79f8cedf7_51 (e : Evidence) :
    review check_b2c79f8cedf7_51 e = .missing ↔ gap check_b2c79f8cedf7_51 e :=
  gap_iff check_b2c79f8cedf7_51 e
example : tests check_b2c79f8cedf7_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十二条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_b2c79f8cedf7_52 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b2c79f8cedf7_52 (e : Evidence) :
    review check_b2c79f8cedf7_52 e = .missing ↔ gap check_b2c79f8cedf7_52 e :=
  gap_iff check_b2c79f8cedf7_52 e
example : tests check_b2c79f8cedf7_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七十三条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_b2c79f8cedf7_73 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b2c79f8cedf7_73 (e : Evidence) :
    review check_b2c79f8cedf7_73 e = .missing ↔ gap check_b2c79f8cedf7_73 e :=
  gap_iff check_b2c79f8cedf7_73 e
example : tests check_b2c79f8cedf7_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七十四条（节选）　修改、废止有关的地方性法规的建议，应当向主任会议报告。
报告报送要求
-/
def check_b2c79f8cedf7_74 : Rule := ⟨"修改、废止有关的地方性法规的建议，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_b2c79f8cedf7_74 (e : Evidence) :
    review check_b2c79f8cedf7_74 e = .missing ↔ gap check_b2c79f8cedf7_74 e :=
  gap_iff check_b2c79f8cedf7_74 e
example : tests check_b2c79f8cedf7_74 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第十五条（节选）　实行市场化服务的，市、县（市、区）人民政府环境卫生主管部门应当公布市场化服务标准，
公示公开要求
-/
def check_6b16d6615c3e_15 : Rule := ⟨"实行市场化服务的，市、县（市、区）人民政府环境卫生主管部门", none, "", none, .publish, "公布", "市场化服务标准"⟩
theorem rule_6b16d6615c3e_15 (e : Evidence) :
    review check_6b16d6615c3e_15 e = .missing ↔ gap check_6b16d6615c3e_15 e :=
  gap_iff check_6b16d6615c3e_15 e
example : tests check_6b16d6615c3e_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
