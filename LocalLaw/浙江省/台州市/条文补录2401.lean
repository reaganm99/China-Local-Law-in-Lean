import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十二条（节选）　鼓励政府投资项目招标人对信用状况良好的企业减免投标保证金、履约保证金，减免的具体标准应当在招标文件中载明。
登记备案要求
-/
def check_e1917e0f8ae2_22 : Rule := ⟨"鼓励政府投资项目招标人对信用状况良好的企业减免投标保证金、履约保证金，减免的具体标准", none, "在招标文件中", none, .register, "载明", ""⟩
theorem rule_e1917e0f8ae2_22 (e : Evidence) :
    review check_e1917e0f8ae2_22 e = .missing ↔ gap check_e1917e0f8ae2_22 e :=
  gap_iff check_e1917e0f8ae2_22 e
example : tests check_e1917e0f8ae2_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_53d701852949_35 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_53d701852949_35 (e : Evidence) :
    review check_53d701852949_35 e = .missing ↔ gap check_53d701852949_35 e :=
  gap_iff check_53d701852949_35 e
example : tests check_53d701852949_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_53d701852949_44 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_53d701852949_44 (e : Evidence) :
    review check_53d701852949_44 e = .missing ↔ gap check_53d701852949_44 e :=
  gap_iff check_53d701852949_44 e
example : tests check_53d701852949_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第十条（节选）　县（市、区）浙东唐诗之路文化带建设实施方案应当报市发展改革主管部门备案。
登记备案要求
-/
def check_ac19a48ff19b_10 : Rule := ⟨"县（市、区）浙东唐诗之路文化带建设实施方案", none, "报市发展改革主管部门", none, .register, "备案", ""⟩
theorem rule_ac19a48ff19b_10 (e : Evidence) :
    review check_ac19a48ff19b_10 e = .missing ↔ gap check_ac19a48ff19b_10 e :=
  gap_iff check_ac19a48ff19b_10 e
example : tests check_ac19a48ff19b_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第十二条（节选）　资源名录应当记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵、价值等内容。
登记备案要求
-/
def check_ac19a48ff19b_12 : Rule := ⟨"资源名录", none, "", none, .register, "记载", "资源名称、类型、地理位置、保护责任人、保护级别、文化内涵、价值等内容"⟩
theorem rule_ac19a48ff19b_12 (e : Evidence) :
    review check_ac19a48ff19b_12 e = .missing ↔ gap check_ac19a48ff19b_12 e :=
  gap_iff check_ac19a48ff19b_12 e
example : tests check_ac19a48ff19b_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十四条（节选）　实行酬金制收费方式的物业服务人还应当公示物业管理各项资金收支情况。
公示公开要求
-/
def check_2a6797460486_34 : Rule := ⟨"实行酬金制收费方式的物业服务人还", none, "", none, .publish, "公示", "物业管理各项资金收支情况"⟩
theorem rule_2a6797460486_34 (e : Evidence) :
    review check_2a6797460486_34 e = .missing ↔ gap check_2a6797460486_34 e :=
  gap_iff check_2a6797460486_34 e
example : tests check_2a6797460486_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第九条（节选）　依法划定的饮用水水源保护范围，应当向社会公布。
公示公开要求
-/
def check_b34c6488b7fd_9 : Rule := ⟨"依法划定的饮用水水源保护范围，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_b34c6488b7fd_9 (e : Evidence) :
    review check_b34c6488b7fd_9 e = .missing ↔ gap check_b34c6488b7fd_9 e :=
  gap_iff check_b34c6488b7fd_9 e
example : tests check_b34c6488b7fd_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第九条（节选）　依法划定的城墙保护范围和建设控制地带,应当向社会公布。
公示公开要求
-/
def check_898bf84f1a66_9 : Rule := ⟨"依法划定的城墙保护范围和建设控制地带,", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_898bf84f1a66_9 (e : Evidence) :
    review check_898bf84f1a66_9 e = .missing ↔ gap check_898bf84f1a66_9 e :=
  gap_iff check_898bf84f1a66_9 e
example : tests check_898bf84f1a66_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
