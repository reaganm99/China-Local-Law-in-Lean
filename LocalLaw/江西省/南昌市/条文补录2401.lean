import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十九条（节选）　常务委员会作出的决议，报告机关应当将执行决议的情况向常务委员会报告。
报告报送要求
-/
def check_07f4f70e32f7_29 : Rule := ⟨"常务委员会作出的决议，报告机关", none, "将执行决议的情况向常务委员会", none, .report, "报告", ""⟩
theorem rule_07f4f70e32f7_29 (e : Evidence) :
    review check_07f4f70e32f7_29 e = .missing ↔ gap check_07f4f70e32f7_29 e :=
  gap_iff check_07f4f70e32f7_29 e
example : tests check_07f4f70e32f7_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第四条（节选）　管委会成员组成以及变动情况应当向社会公告。
公示公开要求
-/
def check_f9e05c0efb2a_4 : Rule := ⟨"管委会成员组成以及变动情况", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_f9e05c0efb2a_4 (e : Evidence) :
    review check_f9e05c0efb2a_4 e = .missing ↔ gap check_f9e05c0efb2a_4 e :=
  gap_iff check_f9e05c0efb2a_4 e
example : tests check_f9e05c0efb2a_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第十九条（节选）　职工住房公积金明细账，应当记载职工个人住房公积金的缴存、提取等情况。
登记备案要求
-/
def check_f9e05c0efb2a_19 : Rule := ⟨"职工住房公积金明细账，", none, "", none, .register, "记载", "职工个人住房公积金的缴存、提取等情况"⟩
theorem rule_f9e05c0efb2a_19 (e : Evidence) :
    review check_f9e05c0efb2a_19 e = .missing ↔ gap check_f9e05c0efb2a_19 e :=
  gap_iff check_f9e05c0efb2a_19 e
example : tests check_f9e05c0efb2a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十八条（节选）　市人民政府应当将研究处理情况向市人民代表大会常务委员会提出书面报告。
报告报送要求
-/
def check_16199372f0d1_18 : Rule := ⟨"市人民政府", none, "将研究处理情况向市人民代表大会常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_16199372f0d1_18 (e : Evidence) :
    review check_16199372f0d1_18 e = .missing ↔ gap check_16199372f0d1_18 e :=
  gap_iff check_16199372f0d1_18 e
example : tests check_16199372f0d1_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十六条（节选）　使用财政性科学技术资金的项目承担单位，应当向财政部门报送经费决算报表。
报告报送要求
-/
def check_6314b74d9d4b_26 : Rule := ⟨"使用财政性科学技术资金的项目承担单位，", none, "向财政部门", none, .report, "报送", "经费决算报表"⟩
theorem rule_6314b74d9d4b_26 (e : Evidence) :
    review check_6314b74d9d4b_26 e = .missing ↔ gap check_6314b74d9d4b_26 e :=
  gap_iff check_6314b74d9d4b_26 e
example : tests check_6314b74d9d4b_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十一条（节选）　生态环境、水行政等有关部门应当公布举报渠道，
公示公开要求
-/
def check_acf80030145a_11 : Rule := ⟨"生态环境、水行政等有关部门", none, "", none, .publish, "公布", "举报渠道"⟩
theorem rule_acf80030145a_11 (e : Evidence) :
    review check_acf80030145a_11 e = .missing ↔ gap check_acf80030145a_11 e :=
  gap_iff check_acf80030145a_11 e
example : tests check_acf80030145a_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
