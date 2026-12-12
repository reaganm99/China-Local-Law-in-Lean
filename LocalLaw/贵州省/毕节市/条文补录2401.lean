import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第二十三条（节选）　考核结果应当向社会公布。
公示公开要求
-/
def check_a2992bc77491_23 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_a2992bc77491_23 (e : Evidence) :
    review check_a2992bc77491_23 e = .missing ↔ gap check_a2992bc77491_23 e :=
  gap_iff check_a2992bc77491_23 e
example : tests check_a2992bc77491_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第九条（节选）　分布式供热经营活动实行备案制，供热单位应当向供热行政主管部门进行备案。
登记备案要求
-/
def check_16409ff17925_9 : Rule := ⟨"分布式供热经营活动实行备案制，供热单位", none, "向供热行政主管部门", some "进行", .register, "备案", ""⟩
theorem rule_16409ff17925_9 (e : Evidence) :
    review check_16409ff17925_9 e = .missing ↔ gap check_16409ff17925_9 e :=
  gap_iff check_16409ff17925_9 e
example : tests check_16409ff17925_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_637dda4ef60e_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_637dda4ef60e_42 (e : Evidence) :
    review check_637dda4ef60e_42 e = .missing ↔ gap check_637dda4ef60e_42 e :=
  gap_iff check_637dda4ef60e_42 e
example : tests check_637dda4ef60e_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十七条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_637dda4ef60e_57 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_637dda4ef60e_57 (e : Evidence) :
    review check_637dda4ef60e_57 e = .missing ↔ gap check_637dda4ef60e_57 e :=
  gap_iff check_637dda4ef60e_57 e
example : tests check_637dda4ef60e_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
