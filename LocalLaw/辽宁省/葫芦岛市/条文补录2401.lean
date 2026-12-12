import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第十四条（节选）　编制的立法规划和年度立法计划通过后应当报送省人民代表大会常务委员会法制工作机构。
报告报送要求
-/
def check_5d22049e413e_14 : Rule := ⟨"编制的立法规划和年度立法计划通过后", none, "", none, .report, "报送", "省人民代表大会常务委员会法制工作机构"⟩
theorem rule_5d22049e413e_14 (e : Evidence) :
    review check_5d22049e413e_14 e = .missing ↔ gap check_5d22049e413e_14 e :=
  gap_iff check_5d22049e413e_14 e
example : tests check_5d22049e413e_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_5d22049e413e_49 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_5d22049e413e_49 (e : Evidence) :
    review check_5d22049e413e_49 e = .missing ↔ gap check_5d22049e413e_49 e :=
  gap_iff check_5d22049e413e_49 e
example : tests check_5d22049e413e_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十二条（节选）　公布地方性法规的公告应当载明该法规的制定机关、批准机关和通过、批准、施行日期。
登记备案要求
-/
def check_5d22049e413e_62 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该法规的制定机关、批准机关和通过、批准、施行日期"⟩
theorem rule_5d22049e413e_62 (e : Evidence) :
    review check_5d22049e413e_62 e = .missing ↔ gap check_5d22049e413e_62 e :=
  gap_iff check_5d22049e413e_62 e
example : tests check_5d22049e413e_62 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七十七条（节选）　本市地方性法规、地方性法规解释应当依法报送备案。
报告报送要求
-/
def check_5d22049e413e_77 : Rule := ⟨"本市地方性法规、地方性法规解释", some "依法", "", none, .report, "报送", "备案"⟩
theorem rule_5d22049e413e_77 (e : Evidence) :
    review check_5d22049e413e_77 e = .missing ↔ gap check_5d22049e413e_77 e :=
  gap_iff check_5d22049e413e_77 e
example : tests check_5d22049e413e_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
