import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第四十九条（节选）　物业服务合同应当载明物业服务项目和服务标准、收费项目和收费标准、双方权利义务、专项维修资金的管理与使用、物业管理用房、合同期限以及违约责任等。
登记备案要求
-/
def check_59faf37ad97a_49 : Rule := ⟨"物业服务合同", none, "", none, .register, "载明", "物业服务项目和服务标准、收费项目和收费标准、双方权利义务、专项维修资金的管理与使用、物业管理用房、合同期限以及违约责任等"⟩
theorem rule_59faf37ad97a_49 (e : Evidence) :
    review check_59faf37ad97a_49 e = .missing ↔ gap check_59faf37ad97a_49 e :=
  gap_iff check_59faf37ad97a_49 e
example : tests check_59faf37ad97a_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第五十六条（节选）　相对集中行使行政处罚权的范围应当向社会公开。
公示公开要求
-/
def check_b173d151d448_56 : Rule := ⟨"相对集中行使行政处罚权的范围", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_b173d151d448_56 (e : Evidence) :
    review check_b173d151d448_56 e = .missing ↔ gap check_b173d151d448_56 e :=
  gap_iff check_b173d151d448_56 e
example : tests check_b173d151d448_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十五条（节选）　修正的法规案，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_fd807b6b9127_15 : Rule := ⟨"修正的法规案，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_fd807b6b9127_15 (e : Evidence) :
    review check_fd807b6b9127_15 e = .missing ↔ gap check_fd807b6b9127_15 e :=
  gap_iff check_fd807b6b9127_15 e
example : tests check_fd807b6b9127_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十条（节选）　论证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_fd807b6b9127_40 : Rule := ⟨"论证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_fd807b6b9127_40 (e : Evidence) :
    review check_fd807b6b9127_40 e = .missing ↔ gap check_fd807b6b9127_40 e :=
  gap_iff check_fd807b6b9127_40 e
example : tests check_fd807b6b9127_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十五条（节选）　评估情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_fd807b6b9127_65 : Rule := ⟨"评估情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_fd807b6b9127_65 (e : Evidence) :
    review check_fd807b6b9127_65 e = .missing ↔ gap check_fd807b6b9127_65 e :=
  gap_iff check_fd807b6b9127_65 e
example : tests check_fd807b6b9127_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
