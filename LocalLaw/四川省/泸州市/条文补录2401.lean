import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十八条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_27c17fb32b75_18 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_27c17fb32b75_18 (e : Evidence) :
    review check_27c17fb32b75_18 e = .missing ↔ gap check_27c17fb32b75_18 e :=
  gap_iff check_27c17fb32b75_18 e
example : tests check_27c17fb32b75_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第五十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_27c17fb32b75_52 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_27c17fb32b75_52 (e : Evidence) :
    review check_27c17fb32b75_52 e = .missing ↔ gap check_27c17fb32b75_52 e :=
  gap_iff check_27c17fb32b75_52 e
example : tests check_27c17fb32b75_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十六条（节选）　工程质量监督报告中应当载明海绵城市建设专项监督意见。
登记备案要求
-/
def check_23566d75acb0_26 : Rule := ⟨"工程质量监督报告中", none, "", none, .register, "载明", "海绵城市建设专项监督意见"⟩
theorem rule_23566d75acb0_26 (e : Evidence) :
    review check_23566d75acb0_26 e = .missing ↔ gap check_23566d75acb0_26 e :=
  gap_iff check_23566d75acb0_26 e
example : tests check_23566d75acb0_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十条（节选）　红色资源名录应当载明红色资源的名称、类型、级别、产权归属、文化内涵、历史价值、保护责任人等内容，
登记备案要求
-/
def check_4236045c0ac9_10 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "红色资源的名称、类型、级别、产权归属、文化内涵、历史价值、保护责任人等内容"⟩
theorem rule_4236045c0ac9_10 (e : Evidence) :
    review check_4236045c0ac9_10 e = .missing ↔ gap check_4236045c0ac9_10 e :=
  gap_iff check_4236045c0ac9_10 e
example : tests check_4236045c0ac9_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十五条（节选）　列入名录的可移动红色资源应当登记建档、妥善管理。
登记备案要求
-/
def check_4236045c0ac9_15 : Rule := ⟨"列入名录的可移动红色资源", none, "", none, .register, "登记", "建档、妥善管理"⟩
theorem rule_4236045c0ac9_15 (e : Evidence) :
    review check_4236045c0ac9_15 e = .missing ↔ gap check_4236045c0ac9_15 e :=
  gap_iff check_4236045c0ac9_15 e
example : tests check_4236045c0ac9_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
