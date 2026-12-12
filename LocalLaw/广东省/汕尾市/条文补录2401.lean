import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十三条（节选）　提出年度立法建议项目的，应当提交立法建议项目书，
报告报送要求
-/
def check_689b32c685c6_13 : Rule := ⟨"提出年度立法建议项目的，", none, "", none, .report, "提交", "立法建议项目书"⟩
theorem rule_689b32c685c6_13 (e : Evidence) :
    review check_689b32c685c6_13 e = .missing ↔ gap check_689b32c685c6_13 e :=
  gap_iff check_689b32c685c6_13 e
example : tests check_689b32c685c6_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_689b32c685c6_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_689b32c685c6_41 (e : Evidence) :
    review check_689b32c685c6_41 e = .missing ↔ gap check_689b32c685c6_41 e :=
  gap_iff check_689b32c685c6_41 e
example : tests check_689b32c685c6_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十五条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_689b32c685c6_45 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_689b32c685c6_45 (e : Evidence) :
    review check_689b32c685c6_45 e = .missing ↔ gap check_689b32c685c6_45 e :=
  gap_iff check_689b32c685c6_45 e
example : tests check_689b32c685c6_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第六十条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_689b32c685c6_60 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_689b32c685c6_60 (e : Evidence) :
    review check_689b32c685c6_60 e = .missing ↔ gap check_689b32c685c6_60 e :=
  gap_iff check_689b32c685c6_60 e
example : tests check_689b32c685c6_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十一条（节选）　红色资源保护名录应当载明红色资源的名称、类型、产权归属、文化内涵、历史价值等内容，
登记备案要求
-/
def check_af3e5da15d36_11 : Rule := ⟨"红色资源保护名录", none, "", none, .register, "载明", "红色资源的名称、类型、产权归属、文化内涵、历史价值等内容"⟩
theorem rule_af3e5da15d36_11 (e : Evidence) :
    review check_af3e5da15d36_11 e = .missing ↔ gap check_af3e5da15d36_11 e :=
  gap_iff check_af3e5da15d36_11 e
example : tests check_af3e5da15d36_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
