import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1d643f0b43b8_34 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1d643f0b43b8_34 (e : Evidence) :
    review check_1d643f0b43b8_34 e = .missing ↔ gap check_1d643f0b43b8_34 e :=
  gap_iff check_1d643f0b43b8_34 e
example : tests check_1d643f0b43b8_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_1d643f0b43b8_43 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_1d643f0b43b8_43 (e : Evidence) :
    review check_1d643f0b43b8_43 e = .missing ↔ gap check_1d643f0b43b8_43 e :=
  gap_iff check_1d643f0b43b8_43 e
example : tests check_1d643f0b43b8_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第十一条（节选）　资源名录应当载明资源名称、类型、地理位置、保护等级、保护责任人、文化内涵、价值等内容。
登记备案要求
-/
def check_4f57cfc90048_11 : Rule := ⟨"资源名录", none, "", none, .register, "载明", "资源名称、类型、地理位置、保护等级、保护责任人、文化内涵、价值等内容"⟩
theorem rule_4f57cfc90048_11 (e : Evidence) :
    review check_4f57cfc90048_11 e = .missing ↔ gap check_4f57cfc90048_11 e :=
  gap_iff check_4f57cfc90048_11 e
example : tests check_4f57cfc90048_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第十五条（节选）　首次业主大会会议召开后，筹备组应当将筹备经费的使用情况向全体业主公布，
公示公开要求
-/
def check_c234ef54cf3c_15 : Rule := ⟨"首次业主大会会议召开后，筹备组", none, "将筹备经费的使用情况", some "向全体业主", .publish, "公布", ""⟩
theorem rule_c234ef54cf3c_15 (e : Evidence) :
    review check_c234ef54cf3c_15 e = .missing ↔ gap check_c234ef54cf3c_15 e :=
  gap_iff check_c234ef54cf3c_15 e
example : tests check_c234ef54cf3c_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
